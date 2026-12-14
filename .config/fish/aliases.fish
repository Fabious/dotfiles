# Quick edits
alias ea 'v ~/.config/fish/aliases.fish'
alias ef 'v ~/.config/fish/config.fish'
alias ek 'v ~/.config/kitty/kitty.conf'
alias ev 'v ~/.config/nvim/init.lua'
alias eg 'v ~/.gitconfig'
alias ez 'v ~/.config/zellij/config.kdl'

# Quick open
alias gvc 'v (git show HEAD --pretty="format:" --name-only)'

# Shortcuts
alias v nvim
alias g git
alias c clear
alias l ls
alias ld lazydocker
alias lg lazygit
if type -q lsd
  alias ls 'lsd --group-directories-first'
  alias lt 'lsd --tree'
end

# Git
alias a 'git amend --allow-empty --no-verify'
alias gaa 'git add .'
alias gap 'git add -p'
alias gti git
alias gcb 'git branch | grep -v "^\*" | fzf --height=20% --reverse --info=inline | xargs git checkout'
alias gcm 'git commit --message'
alias gco 'git checkout'
alias gs 'git status -s'
alias gst 'git status'
alias gb 'git branch'
alias gbD 'git branch -D'
alias gd 'git diff'
alias gfa 'git fetch --all'
alias gl 'git pull'
alias gp 'git push'
alias gpf 'git push --force-with-lease'
alias grc 'git rebase --continue'
alias gstat 'git show HEAD --stat'
alias gw 'git switch'
alias nah 'git reset --hard && git clean -df'

# Review (diffview.nvim)
alias dv 'nvim -c "DiffviewOpen"'
alias dvb 'nvim -c "DiffviewOpen origin/HEAD...HEAD"'
alias dvc 'nvim -c "DiffviewFileHistory --range=origin/HEAD..HEAD"'
alias dvl 'nvim -c "DiffviewOpen HEAD~1"'
function dvf -d 'History of one file in diffview'
    nvim $argv[1] -c "DiffviewFileHistory %"
end

# PNPM
alias pn pnpm

# Docker
alias dc 'docker compose'

# Dotfiles
alias dotfiles '/usr/bin/git --git-dir=$HOME/.dotfiles --work-tree=$HOME'

# Yazi
function y
	set tmp (mktemp -t "yazi-cwd.XXXXXX")
	yazi $argv --cwd-file="$tmp"
	if set cwd (command cat -- "$tmp"); and [ -n "$cwd" ]; and [ "$cwd" != "$PWD" ]
		builtin cd -- "$cwd"
	end
	rm -f -- "$tmp"
end

function f
    git ls-tree -r --name-only HEAD
end

function gwi -d 'git switch fzf'
  git switch (git branch -vv --color=always | grep -v '/HEAD\s' |
    fzf --height 40% --ansi --multi --tac | sed 's/^..//' | awk '{print $1}' |
    sed 's#^remotes/[^/]*/##')
end

function vs -d 'Opens all git staged files in Vim'
    v (git diff --cached --name-only)
end

function vc -d 'Opens all files from last commit in Vim'
    v (git show --oneline --name-only --format='')
end

function veslint -d 'Opens all files in Vim with ESLint issues'
    v ( eslint $argv | grep -Ee '^/' )
end

function vts -d 'Opens all files with TypeScript issues in Vim'
    v ( tsc | grep -vEe '^\s' | cut -d'(' -f1 | sort -u )
end
