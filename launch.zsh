#!/bin/zsh

if [ "$#" -ne 1 ] || [ ! -d "$1" ]; then
    printf '%s\n' 'Gemini Now: the target folder does not exist.' >&2
    exit 1
fi

if ! whence -w agy >/dev/null 2>&1; then
    export PATH="$PATH:$HOME/.local/bin:/Applications/Gemini.app/Contents/Helpers:$HOME/Applications/Gemini.app/Contents/Helpers:$HOME/.antigravity/antigravity/bin:$HOME/.antigravity-ide/antigravity-ide/bin:$HOME/.npm-global/bin:$HOME/.cargo/bin:$HOME/Library/pnpm:/opt/homebrew/bin:/usr/local/bin"
fi

_gemini_now_kind="$(whence -w agy 2>/dev/null || true)"
case "$_gemini_now_kind" in
    *": command"|*": function"|*": alias"|*": builtin")
        ;;
    *)
        printf '%s\n' 'Gemini Now: Antigravity CLI (agy) was not found. Install it, then reopen this app.' >&2
        exit 127
        ;;
esac

cd -- "$1" || exit 1

if [[ "$_gemini_now_kind" == *": command" ]]; then
    _gemini_now_bin="$(whence -p agy)"
    unset _gemini_now_kind
    exec "$_gemini_now_bin"
fi

unset _gemini_now_kind
agy
