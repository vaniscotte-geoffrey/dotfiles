echo "My Dotfiles"
echo ""

####################################
# Get the right package manager  #
####################################

if command -v brew &>/dev/null; then
  PCK_CMD=brew
elif command -v apt &>/dev/null; then
  PCK_CMD=apt
else
  echo "Cannot find the package manager (apt or brew). Exiting."
  exit 1
fi  


##########################
# Install dependencies #
##########################

echo "Installing fzf..."
$PCK_CMD install fzf

echo "Installing neovim..."
$PCK_CMD install neovim

echo "Installing starship..."
$PCK_CMD install starship

echo "Installing go..."
$PCK_CMD install go

###########################
# Get the right rc file #
###########################

if test -f $HOME/.bashrc; then
  RC=$HOME/.bashrc
elif test -f $HOME/.zshrc; then
  RC=$HOME/.zshrc
else
  echo "No .bashrc or .zshrc found. Exiting."
  exit 1
fi


###########################
# Add source to rc file #
###########################

echo "Adding dotfiles to "$RC"..."


echo "" >> $RC
echo "########################################" >> $RC
echo "#               My Dotfiles          #" >> $RC
echo "########################################" >> $RC
echo "" >> $RC
echo "source $HOME/dotfiles/.profile" >> $RC


###########################
#      Link Config      #
###########################

ln -s $HOME/dotfiles/.config/nvim $HOME/.config/nvim
ln -s $HOME/dotfiles/.config/starship.toml $HOME/.config/starship.toml

echo "Done !"
