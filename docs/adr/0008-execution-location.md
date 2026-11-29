# Subscription tokens run only in the private lab, in a fresh container per job

Status: accepted (2026-11-02). Revises #22's "fresh VM per job".

The benchmark (ADR 0007) and the self-improvement loop (ADR 0006) run harnesses on the maintainer's subscriptions: a Claude Code OAuth token (`claude setup-token`, one year) and a Codex login. Where they run decides who can see those tokens.

- **Private lab only.** Anything that uses a subscription token runs only in a private lab repository, on self-hosted runners on a home hypervisor. Public repositories are not enabled on those runners, so no public or fork job reaches them. The runners are isolated from the maintainer's internal network. agent-camp's public workflows (briefing, bump hashes, gate, CI) stay as they are and do only deterministic work.
- **A fresh container per job.** Each job runs the harness in a new Docker container, removed with its volumes at job end. Nothing from the maintainer's Mac home is mounted.
- **Credentials stay in the lab.** Subscription credentials are held only by the private lab and injected only into the job's container. They never appear in agent-camp's workflows or logs.
- **Codex auth survives rotation.** Codex refreshes its login periodically. The lab persists the refreshed credential, and a concurrency group keeps Codex jobs from running at the same time.
- **The lab polls.** The lab reads agent-camp's issues and labels on a schedule. agent-camp uses no `repository_dispatch` and holds no token for the lab.
- **Narrow writes.** The lab writes through a GitHub App limited to issues, pull requests and contents on agent-camp, plus what the lab needs on its own repository to persist refreshed credentials.
- **Accepted risk.** The runners are shared with other private workloads of the maintainer. The maintainer has reviewed and accepted the residual risk of this sharing.

## Considered options

- A fresh VM per job (the #22 plan): the strongest isolation, but it needs hypervisor automation and VM templates that do not exist yet. It may replace the shared runners later.
- The shared runners with a fresh container per job: chosen.
- GitHub-hosted runners on the public repository: rejected. A refreshed token is a new value that secret masking does not know, so it can appear unmasked in a public log; and OpenAI advises against ChatGPT login on public repositories.
- A self-hosted runner on the public repository: rejected, a fork PR could run code on it.
- The maintainer's Mac: rejected, a job would run next to the maintainer's own keys and sessions, and only while the Mac is up.
