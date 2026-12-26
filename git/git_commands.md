# Git Command Reference

Replace values in angle brackets before running a command.

## Configuration

```bash
git config --global user.name "Your Name"
git config --global user.email "you@example.com"
git config --global init.defaultBranch main
git config --global gpg.format ssh # Specifying to git to use ssh key as signed key.
git config --global user.signingkey /PATH/TO/.SSH/KEY.PUB # Adding the ssh key path to use for signing commits.
git config --global commit.gpgsign true # To sign all commits by default in local repositories.
git config --list # checking the current configuration file in the system.
git <command> --help
```

## Tracking

### Initializing And Staging

```bash
git init # Intializing git repository.
git status # Show the working tree and staging area status.
touch .gitignore # Creating ".gitignore" file and then putting file/dir names in there, which won't be tracked.
git add <path> # Stage a specific file or directory.
git add . # Stage changes under the current directory.
git add -A # Stage all tracked and untracked changes; run from the repository root to stage everything.
git add -p <file_name> # For interactve staging in repository.
git restore --staged <filename> # Removing files from staging area.
git restore <path> # Discard unstaged changes to a file. This overwrites those changes.
git stash # Stashing changes in the working directory to do other works.
git stash pop # Retrieving stashed changes in the wroking directory.
```

### Making Commits And Tagging

```bash
git commit # Commiting changes to the git repository, props-up cli editor to write proper message.
git commit -m <message> # Commiting changes and writing a quick shorte message.
git commit --amend -m <message> # Changing a bad commit message that is accidently happened, it also changes the commit hash. Try only if commits are not pushed to remote or it will cause conflicts.
git commit --amend # Adding newly staged changes to last commit without making a new commit, but it does changes the commit hash.
git cherry-pick <commit> # Apply one existing commit to the current branch.
git cherry-pick <commit1> <commit2> # Apply multiple commits in the given order.
git reset <commit> # Move HEAD and reset the index; keep working-tree changes unstaged.
git reset --soft <commit> # Move HEAD while keeping the index and working tree unchanged; current changes remain staged.
git reset --hard <commit> # Reset HEAD, index, and tracked working-tree files. Destructive: discards tracked uncommitted changes; untracked files remain.
git revert <commit_hash> # It makes a new commit by undoing a specific commit that has passed to it as argument.
git tag -a v1.0 # Annotated tag of a specific point of commit.
git tag # for listing tags.
git tag -d v1.0 # deleting a tag.
git push origin <tag_name> # Pushing git tags in remote repo.
git rm --cached <file_name> # Stop tracking a file in the working directory, but keep it in the file system.
git clean -ndf # Preview untracked files and directories that git clean -df would remove.
git clean -df # Remove untracked files and directories. Destructive: review the preview first.
```

### Logging And Changes

```bash
git reflog # Show recent updates to HEAD and other references; useful for finding commits after branch or reset changes.
git log # Checking the previous commits with commit hashes.
git log --oneline # Checking the previous commits with commit hashes in short format.
git log --all --graph --decorate # Shows a nice and clean graph of git commits from all branches.
git diff # Compare unstaged working-tree changes with the index.
git diff -- <path> # Show unstaged changes for one path.
git diff --cached # Compare staged changes with HEAD.
git diff <commit1> <commit2> # Compare two commits.
git blame <file_name> # Debugging a specific file by lines and who was responsible for specific commit.
git show <commit/tag> # Shows a specific commit or tag in human readable way.
```

### Working With Remote

```bash
git init --bare # initializing this command on remote directory to make the dir as bare repo.
git remote add origin <path> # adding local repo into remote location.
git remote remove origin # removing remote location from the local repo.
git push -u origin <branch_name> # Push the branch and set its upstream; -u is short for --set-upstream.
git push origin <branch_name> # pushing changes into remote repository branch.
git fetch --all # fetching changes from remote repo to local.
git pull origin <branch_name> # Fetch and integrate that remote branch into the current branch.
git clone <repo_url_or_path> # Clone a repository.
git clone --depth 1 <repo_url_or_path> # Make a shallow clone containing one commit of history.
git remote -v # checking information about remote location of the repository.
```

### Branching

```bash
git branch # lists all of the local branches.
git branch -a # Checking all the branches that are local and remote. "-a" is short of "--all" option.
git branch <name> # create new branch. Some convention to create branches follows: "dev/query-inputs", "feature/user-bot".
git switch <branch_name> # Switch to an existing local branch.
git switch -c <branch_name> # Create and switch to a new branch.
git switch --detach origin/<branch_name> # Inspect a remote-tracking branch without creating a local branch.
git switch --track -c <branch_name> origin/<branch_name> # Create a local branch that tracks the remote branch.
git branch --merged # List branches already merged into the current branch.
git merge <branch_name> # merging branch with the master.
git branch -d <branch_name> # to delete a local branch.
git push origin -d <branch_name> # to delete a branch from remote.
```

## Troubleshooting

### If Git Reports A Lock File, First Confirm No Git Process Is Running. Remove Only The Specific Stale Lock File

```bash
rm .git/index.lock # Example only: run after confirming the lock is stale and no Git process is active.
```

## Resources

- [Pro Git](https://git-scm.com/book/en/v2)
