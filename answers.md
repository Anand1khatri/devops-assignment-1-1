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
