./aider-setup.sh 
ls -alt ~/
cat ~/.anthropic-key 
rm ~/.anthropic-key 
./aider-setup.sh 
cd ../aider-setup/
./claude-complete.sh "def print_hello(): pass"
ls -alt
./setup-key.sh 
./aider-setup.sh 
./setup-key.sh 
cd ../aider-setup/
git init 
git branch -m main
