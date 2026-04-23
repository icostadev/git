#!/usr/bin/env zsh

# Aliases
git config --global alias.alias '! git config --get-regexp ^alias\. | sed -e s/^alias\.// -e s/\ /\ =\ /'
git config --global alias.amend 'commit -a --amend'
git config --global alias.authors 'shortlog -s -n --all --no-merges'
git config --global alias.br 'branch'
git config --global alias.cam 'ci -am'
git config --global alias.cb 'co -b'
git config --global alias.cd '! git co $(git default)'
git config --global alias.cdpull '! git cd && git pull origin $(git default)'
git config --global alias.ci 'commit'
git config --global alias.cm 'ci -m'
git config --global alias.co 'checkout'
git config --global alias.col 'co -'
git config --global alias.default '! basename $(git symbolic-ref --short refs/remotes/origin/HEAD)'
git config --global alias.ec 'config --global -e'
git config --global alias.gu 'pull origin "$(current_branch)"'
git config --global alias.gur 'pull --rebase origin "$(current_branch)"'
git config --global alias.last 'log -1 HEAD --stat -p'
git config --global alias.lg "log --graph --pretty=tformat:'%Cred%h%Creset -%C(auto)%d%Creset %s %Cgreen(%cr) %C(bold blue)<%an>%Creset' --abbrev-commit --decorate=full"
git config --global alias.lgd 'lg -p'
git config --global alias.p 'push'
git config --global alias.pf 'push -f'
git config --global alias.rb 'rebase'
git config --global alias.rba 'rb --abort'
git config --global alias.rbc 'rb --continue'
git config --global alias.rbm 'rb -i master'
git config --global alias.st 'status'
git config --global alias.undo 'reset --hard HEAD~1'
git config --global alias.unstage 'reset HEAD --'
git config --global alias.wt-clean '!git worktree list --porcelain | grep "^worktree" | cut -d " " -f 2 | tail -n +2 | xargs -n 1 git worktree remove'
git config --global alias.wta 'worktree add'
git config --global alias.wtab '!f() { repo=$(basename $(git rev-parse --show-toplevel)); git worktree add "../$repo-$1" -b "$1"; }; f'
git config --global alias.wtl 'worktree list'
git config --global alias.wtr 'worktree remove'

# Global settings
git config --global push.autoSetupRemote true

echo "Git aliases configured."
