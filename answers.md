## PART 1, Task 1
Problem 1: Siloed teams and blame culture. Developers and operations work separately with conflicting goals (speed vs. stability), leading to finger-pointing when releases fail. 
DevOps Fix: Shared ownership and blameless postmortems where both teams collaborate across the full lifecycle.

Problem 2: Large, infrequent batch deployments (every 3 months). Accumulating 3 months of code makes releases risky and debugging painful. 
DevOps Fix: CI/CD pipelines and automated testing to deploy small, frequent changes safely.


## PART 1, Task 2
Plan: GitHub Issues / Jira (free tier)
Code: Git / VS Code
Build: Maven / Docker / npm
Test: JUnit / Selenium / pytest
Release: GitHub Actions / Jenkins
Deploy: Docker / Ansible / Kubernetes
Operate: Linux (systemd) / Kubernetes
Monitor: Prometheus / Grafana / journalctl


## PART 1, Task 3

Culture: Hold a blameless 10-minute review after a broken push to fix the process instead of blaming a teammate.

Automation: Set up a GitHub Actions workflow to run unit tests automatically on every push.

Lean: Break the semester project into small, weekly Pull Requests instead of merging everything the night before the deadline.

Measurement: Track how many PRs fail automated tests and how long it takes to fix them.

Sharing: Document setup steps and troubleshooting tips in a shared README.md or tips/ folder in the repo.


## PART 1, Task 4

(a) DORA Metrics:
Speed (Throughput): Deployment Frequency and Lead Time for Changes.
Stability: Change Failure Rate and Mean Time to Restore (MTTR).

(b) Matching to the Three Ways:
Automated test failing a push within minutes → Feedback (The Second Way).
Blameless review after an outage → Continual Learning (The Third Way).
Releasing small changes every day instead of quarterly → Flow (The First Way).


## PART 2, Task 1
COMMANDS:
mkdir -p ~/assignment/linux/data/reports ~/assignment/linux/data/archive
ls -R ~/assignment/linux

OUTPUTS:
home/payalkhatri/assignment/linux:
data

/home/payalkhatri/assignment/linux/data:
archive  reports

/home/payalkhatri/assignment/linux/data/archive:

/home/payalkhatri/assignment/linux/data/reports:


EXPLANATION:


## PART 2, Task 2
COMMANDS:
cd ~/assignment/linux
touch report.txt run.sh
chmod 640 report.txt
chmod 754 run.sh
ls -l

OUTPUTS:
total 4
drwxrwxr-x 4 payalkhatri payalkhatri 4096 نومبر  28 17:23 data
-rw-r----- 1 payalkhatri payalkhatri    0 نومبر  28 17:29 report.txt
-rwxr-xr-- 1 payalkhatri payalkhatri    0 نومبر  28 17:29 run.sh

EXPLANATION:
eport.txt (640 / rw-r-----): Owner can read and write (6); Group can only read (4); Others have no permissions (0).

run.sh (754 / rwxr-xr--): Owner can read, write, and execute (7); Group can read and execute (5); Others can only read (4).
![Part 2 Task 2](screenshots/p2t2.png)


## PART 2, Task 3
COMMANDS:
grep "ERROR" server.log | wc -l
grep "WARN" server.log | wc -l
grep "ERROR" server.log | grep "disk"

OUTPUTS:
5
2
ERROR disk full
ERROR disk full
ERROR disk full

EXPLANATION:

## PART 2, Task 4
COMMANDS:
sleep 600 &
ps
kill 6996

sleep 600 &
ps
kill -9 7005

OUTPUTS:
[1] 6996
PID TTY          TIME CMD
   2077 pts/0    00:00:00 bash
   6996 pts/0    00:00:00 sleep
   6997 pts/0    00:00:00 ps

2] 7005
[1]   Terminated              sleep 600
<pre> PID TTY          TIME CMD
   2077 pts/0    00:00:00 bash
   7005 pts/0    00:00:00 sleep
   7006 pts/0    00:00:00 ps
</pre>
[2]+  Killed                  sleep 600


EXPLANATION:
Plain kill sends SIGTERM (15), which politely asks a process to clean up resources and exit gracefully; use it first for normal shutdowns. kill -9 sends SIGKILL (9), which immediately forces the kernel to terminate the process without cleanup; use it only when a process is frozen and ignores SIGTERM.


## PART 2, Task 5
COMMANDS:
whoami
groups
sudo apt update

OUTPUTS:
payalkhatri
payalkhatri sudo
[sudo] password for payalkhatri: 
Hit:1 http://security.ubuntu.com/ubuntu jammy-security InRelease               
Hit:2 http://us.archive.ubuntu.com/ubuntu jammy InRelease                      
Hit:3 http://us.archive.ubuntu.com/ubuntu jammy-updates InRelease
Hit:4 http://us.archive.ubuntu.com/ubuntu jammy-backports InRelease
Reading package lists... Done
Building dependency tree... Done
Reading state information... Done
659 packages can be upgraded. Run 'apt list --upgradable' to see them.


EXPLANATION:
Using sudo grants elevated privileges only for a single command, limiting the blast radius of accidental typos (like rm -rf) and keeping an audit trail, whereas staying logged in as root leaves the entire system vulnerable to mistakes or malicious scripts.


## PART 3, Task 1

COMMANDS:
git config user.name
git config user.email

OUTPUTS:
Payal Khatri
payalkhatri2004@gmail.com

EXPLANATION:



## PART 3, Task 2

COMMANDS:
git status


OUTPUTS:
On branch main

No commits yet

Untracked files:
  (use "git add <file>..." to include in what will be committed)
	.gitignore
	README.md
	answers.md

nothing added to commit but untracked files present (use "git add" to track)


EXPLANATION:


## PART 3, Task 3
COMMANDS:
echo "# DevOps Assignment 1" >> README.md
git status
git add README.md
git status
git commit -m "Update README.md with title"
git status

OUTPUTS:
On branch main
Changes not staged for commit:
  (use "git add <file>..." to update what will be committed)
  (use "git restore <file>..." to discard changes in working directory)
	modified:   README.md

no changes added to commit (use "git add" and/or "git commit -a")

On branch main
Changes to be committed:
  (use "git restore --staged <file>..." to unstage)
	modified:   README.md

[main b09305c] Update README.md with title
 1 file changed, 1 insertion(+)

On branch main
nothing to commit, working tree clean

EXPLANATION:


## PART 3, Task 4
COMMANDS:
git remote set-url origin git@github.com:payalkhatri2004-create/devops-assignment-1.git
git push -u origin main

git remote -v
git log --oneline

OUTPUTS:
Enumerating objects: 16, done.
Counting objects: 100% (16/16), done.
Delta compression using up to 4 threads
Compressing objects: 100% (13/13), done.
Writing objects: 100% (16/16), 136.37 KiB | 569.00 KiB/s, done.
Total 16 (delta 4), reused 0 (delta 0), pack-reused 0
remote: Resolving deltas: 100% (4/4), done.
To github.com:payalkhatri2004-create/devops-assignment-1.git
 * [new branch]      main -> main
Branch 'main' set up to track remote branch 'main' from 'origin'.

origin	git@github.com:payalkhatri2004-create/devops-assignment-1.git (fetch)
origin	git@github.com:payalkhatri2004-create/devops-assignment-1.git (push)

b09305c (HEAD -> main, origin/main) Update README.md with title
9edbe7f Complete Part 2: Linux command line tasks and screenshots
31f0341 Complete Part 1: DevOps concepts
03f6389 Initial commit: add README, answers.md, and .gitignore


EXPLANATION:


## PART 4, Task 1
COMMANDS:
git checkout -b add-notes
echo "First note" > notes.md
git add notes.md
git commit -m "Add notes.md"

echo "Second note" >> notes.md
git add notes.md
git commit -m "Update notes.md with second line"

git checkout main
git merge add-notes
git branch -d add-notes
git log --oneline --graph

OUTPUTS:
Switched to a new branch 'add-notes'
[add-notes f41685d] Add notes.md
 1 file changed, 1 insertion(+)
 create mode 100644 notes.md

 second line"
[add-notes d4a56a9] Update notes.md with second line
 1 file changed, 1 insertion(+)

Switched to branch 'main'
Your branch is up to date with 'origin/main'.

Updating fce6d49..d4a56a9
Fast-forward
 notes.md | 2 ++
 1 file changed, 2 insertions(+)
 create mode 100644 notes.md
Deleted branch add-notes (was d4a56a9).

* d4a56a9 (HEAD -> main) Update notes.md with second line
* f41685d Add notes.md
* fce6d49 (origin/main) Complete Part 3: Git and GitHub setup
* b09305c Update README.md with title
* 9edbe7f Complete Part 2: Linux command line tasks and screenshots
* 31f0341 Complete Part 1: DevOps concepts
* 03f6389 Initial commit: add README, answers.md, and .gitignore

EXPLANATION:
Yes, it was a fast-forward merge because no new commits were made on main after add-notes was created, so Git simply moved the main pointer forward to match add-notes.


## PART 4, Task 2
COMMANDS:
echo "Hello from main" > greeting.txt
git add greeting.txt
git commit -m "Add greeting.txt"

git checkout -b branch-a
echo "Hello from A" > greeting.txt
git add greeting.txt
git commit -m "Change greeting to A"

git checkout main
git checkout -b branch-b
echo "Hello from B" > greeting.txt
git add greeting.txt
git commit -m "Change greeting to B"

git checkout main
git merge branch-a
git merge branch-b

cat greeting.txt

cat << 'EOF' > greeting.txt
Hello from A
Hello from B
EOF

git add greeting.txt
git commit -m "Resolve merge conflict in greeting.txt by keeping both greetings"

OUTPUTS:
<<<<<<< HEAD
Hello from A
=======
Hello from B
>>>>>>> branch-b


EXPLANATION:
<<<<<<< HEAD marks the start of the current branch's (main/A) version; ======= separates the two conflicting versions; >>>>>>> branch-b marks the end of the incoming branch's version. Git could not auto-resolve it because both branches modified the exact same line differently

## PART 4, Task 3
COMMANDS:

OUTPUTS:

EXPLANATION:

## PART 4, Task 4
COMMANDS:
cd ~/devops-assignment-1
git add answers.md
git commit -m "Complete Part 4 and add Part 6 notes placeholder. Closes #1"
git push

OUTPUTS:
main 57a2746] Complete Part 4 and add Part 6 notes placeholder. Closes #1
 1 file changed, 105 insertions(+), 1 deletion(-)

Enumerating objects: 23, done.
Counting objects: 100% (23/23), done.
Delta compression using up to 4 threads
Compressing objects: 100% (15/15), done.
Writing objects: 100% (21/21), 2.70 KiB | 120.00 KiB/s, done.
Total 21 (delta 8), reused 0 (delta 0), pack-reused 0
remote: Resolving deltas: 100% (8/8), completed with 1 local object.
To github.com:payalkhatri2004-create/devops-assignment-1.git
   fce6d49..57a2746  main -> main

Issue link:https://github.com/payalkhatri2004-create/devops-assignment-1/issues/1
EXPLANATION:

## PART 4, Task 5
COMMANDS:

OUTPUTS:

EXPLANATION:
