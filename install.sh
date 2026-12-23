SRC=~/.dotfiles

git submodule init
git submodule update --recursive

mkdir -p ~/.zprofile.d
ln -sf $SRC/zprofile ~/.zprofile
ln -sf $SRC/zprofile.d/base.zsh ~/.zprofile.d/50-base.zsh

mkdir -p ~/.zshrc.d
ln -sf $SRC/zshrc ~/.zshrc
ln -sf $SRC/zshrc.d/base.zsh ~/.zshrc.d/50-base.zsh

mkdir -p ~/.vim
mkdir -p ~/.vim/spell
ln -sf $SRC/vim/after ~/.vim
ln -sf $SRC/vim/colors ~/.vim
ln -sf $SRC/vim/ftplugin ~/.vim
ln -sf $SRC/vim/indent ~/.vim
ln -sf $SRC/vim/plugin ~/.vim
ln -sf $SRC/vimrc ~/.vimrc
ln -sf $SRC/vim/spell/en.utf-8.add ~/.vim/spell
ln -sf $SRC/vim/syntax ~/.vim
ln -sf $SRC/vim/templates ~/.vim

ln -sf $SRC/cookiecutterrc ~/.cookiecutterrc
ln -sf $SRC/gitignore ~/.gitignore
ln -sf $SRC/gitconfig ~/.gitconfig
ln -sf $SRC/inputrc ~/.inputrc
ln -sf $SRC/pythonrc ~/.pythonrc

if [ ! -e ~/.gitconfig.local ]; then
    cat <<'EOF'

ACTION REQUIRED: ~/.gitconfig.local doesn't exist.

This file specifies the key used to sign git commits on this machine.  Until 
you create it, `git commit` will fail.  To sign with an SSH key:

    [user]
        signingkey = ~/.ssh/id_ed25519.pub
    [gpg]
        format = ssh

To sign with a GPG key:

    [user]
        signingkey = <key id>

Either way, add the public key to GitHub: https://github.com/settings/keys
(For SSH, choose "Signing Key" as the key type.)
EOF
fi
