#!/usr/bin/env bash
# Voxtype post-process: send "Jarvis ..." dictations to Groq, pass everything else through.
set -uo pipefail

KEY_FILE="${XDG_CONFIG_HOME:-$HOME/.config}/voxtype/groq.key"
MODEL="openai/gpt-oss-20b"
URL="https://api.groq.com/openai/v1/chat/completions"
SELECTION_LIMIT=8000             # characters; refuses a larger selection, e.g. an accidental select-all

text=$(cat)

# Wake word at the start ("Jarvis", "Hey Jarvis", or the mishearing "Jervis"),
# followed by a space or punctuation. Case is ignored.
shopt -s nocasematch
re='^[[:space:]]*(hey[[:space:],]+)?j[ae]rvis([[:space:][:punct:]]+(.*))?$'
if [[ ! $text =~ $re ]]; then
    printf '%s' "$text"          # normal dictation: unchanged, nothing sent anywhere
    exit 0
fi
request=${BASH_REMATCH[3]}
if [[ -z $request ]]; then
    printf '%s' "$text"          # just "Jarvis" on its own: nothing to ask
    exit 0
fi

if [[ ! -r $KEY_FILE ]]; then
    notify-send "Voxtype Jarvis" "No Groq key at $KEY_FILE"
    exit 1                       # voxtype then types what you said
fi

# Use the highlighted text only when the instruction asks for it, because the
# primary selection keeps whatever was last highlighted, even in another app.
selection=""
max_tokens=1024
if [[ $request =~ (selection|selected|highlighted) ]]; then
    selection=$(wl-paste --primary --no-newline 2>/dev/null) || selection=""
    if [[ -z ${selection//[[:space:]]/} ]]; then
        notify-send "Voxtype Jarvis" "Nothing is selected. Typed your words instead."
        exit 1
    fi
    if (( ${#selection} > SELECTION_LIMIT )); then
        notify-send "Voxtype Jarvis" "Selection is too long (${#selection} characters, limit $SELECTION_LIMIT). Nothing sent."
        exit 1
    fi
    max_tokens=4096
fi

# The request and selection reach jq through pipes, not its command line.
body=$(jq -n --arg model "$MODEL" --argjson max "$max_tokens" \
    --rawfile req <(printf '%s' "$request") \
    --rawfile sel <(printf '%s' "$selection") '{
  model: $model, reasoning_effort: "low", temperature: 0,
  max_completion_tokens: $max,
  messages: [
    {role: "system", content: "You transform dictated text. The user gives an instruction, usually followed by the text to work on. When the message has a separate Text section, apply the instruction to that text. Carry out the instruction and reply with only the resulting text: no quotes, no explanation, no markdown."},
    {role: "user", content: (if $sel == "" then $req else "Instruction: \($req)\n\nText:\n\($sel)" end)}
  ]}')

# The key goes in through a pipe and the body through stdin,
# so neither shows up in the process list.
response=$(curl -sS --connect-timeout 5 --max-time 12 -w '\n%{http_code}' "$URL" \
    -H @<(printf 'Authorization: Bearer %s\n' "$(<"$KEY_FILE")") \
    -H 'Content-Type: application/json' \
    --data-binary @- <<<"$body")
status=${response##*$'\n'}
response=${response%$'\n'*}

if [[ $status != 200 ]]; then
    if [[ $status == 000 ]]; then
        msg="could not reach Groq"
    else
        msg=$(jq -r '.error.message // empty' <<<"$response" 2>/dev/null)
        msg="Groq error $status${msg:+: $msg}"
    fi
    notify-send "Voxtype Jarvis" "$msg. Typed your words instead."
    exit 1
fi

result=$(jq -er '.choices[0].message.content // empty' <<<"$response") || {
    notify-send "Voxtype Jarvis" "Groq sent an empty reply. Typed your words instead."
    exit 1
}
printf '%s' "$result"
