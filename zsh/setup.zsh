# Source after any prompt theme.
PROMPT='%B%F{black}Madan%f%b %F{red}%~%f %# '
export EZA_COLORS="di=35:*.pdf=38;5;208:*.py=30:*.docx=32:*.zip=33"
if command -v eza >/dev/null; then
  alias ls='eza --color=auto --group-directories-first'
  alias ll='eza -lah --color=auto --group-directories-first'
fi
