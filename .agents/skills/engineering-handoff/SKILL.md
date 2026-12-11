---
name: engineering-handoff
description: Engineering handoff for issue work — verify git/GitHub state, documentation coverage, produce the mandatory final implementation report, and define done. Use when finishing any issue implementation task.
---

# Engineering Handoff

Core principle: implementation is not the same as completion. A locally
implemented issue is not delivered until its changes have been reviewed,
committed, pushed, and submitted through the appropriate PR workflow.

## Git and GitHub Handoff Verification

Before reporting completion, inspect:

- Current branch.
- Working-tree status.
- Modified files.
- Untracked files.
- Staged changes.
- Commit status.
- Push status.
- Existing PR status.
- GitHub issue status.

Distinguish these states explicitly:

| State | Meaning |
|---|---|
| Implemented locally | Code changes exist locally. |
| Validated | Relevant checks have passed. |
| Committed | Changes have a git commit. |
| Pushed | Changes exist on the remote branch. |
| PR opened | Changes have been submitted for review. |
| Merged | Changes have been integrated into the target branch. |
| Issue closed | GitHub issue has been closed. |

Never imply that a change was committed, pushed, submitted, merged, or closed without verifying it.

## Documentation Verification

Check whether the implementation requires updates to:

- `README.md`
- `AGENTS.md`
- `SKILL.md`
- `SECURITY.md`
- `CONTRIBUTING.md`
- Architecture documentation
- Feature-specific documentation
- Issue-specific acceptance criteria

Report failed patches, incomplete documentation, and untracked documentation files.

## Mandatory Final Implementation Report

Every completed implementation task MUST end with this structure:

**Implementation Summary**

The implementation log shows that Issue #[NUMBER] ([TITLE]) has been implemented locally on branch [BRANCH_NAME].

**Implementation Results**

Describe the primary behavior implemented.

Explain important technical changes.

Identify security or architectural improvements.

Mention updated documentation.

Report compatibility and dependency changes.

Only include verified changes.

**Files Changed**

List important files and explain their purpose.

**Validation**

| Check | Result |
|---|---|
| Relevant unit tests | PASS / FAIL / NOT RUN |
| Integration tests | PASS / FAIL / NOT RUN |
| Full test suite | PASS / FAIL / NOT RUN |
| Build | PASS / FAIL / NOT RUN |
| Lint and formatting | PASS / FAIL / NOT RUN |
| Git diff check | PASS / FAIL / NOT RUN |

Include actual test counts and relevant warnings where available.

**Important Handoff Status**

Explicitly report:

- GitHub issue status.
- Current branch.
- Whether changes are committed.
- Whether changes are pushed.
- Whether a PR exists.
- Whether the PR is merged.
- Untracked files.
- Failed or incomplete operations.
- Remaining documentation work.
- Outstanding acceptance criteria.

**Remaining Work**

List unfinished tasks with clear, actionable descriptions.

If nothing remains, explicitly state that no known implementation tasks remain.

**Recommended Next Step**

Give ONE specific next action based on the actual repository and GitHub state.

Examples:

- Review the complete diff and commit the implementation.
- Push the feature branch and open a PR.
- Resolve failing tests before proceeding.
- Address remaining acceptance criteria.
- Request review on the existing PR.
- Verify merge status and close the issue if appropriate.

## Reporting Rules

- Be factual, concise, and technically specific.
- Never fabricate test results, commits, PRs, or GitHub status.
- Separate implementation results from delivery status.
- Report failures even when the primary implementation succeeds.
- Mention failed patches and incomplete operations.
- Identify untracked files before recommending staging.
- Do not automatically close issues merely because implementation is complete.
- Do not claim full completion when acceptance criteria remain unresolved.
- Preserve enough technical context for another agent to continue without repeating the investigation.
- Prefer actionable handoffs over generic completion messages.

## Definition of Done

An implementation task can be considered technically complete when:

- Issue acceptance criteria are satisfied.
- Implementation is complete.
- Relevant tests pass.
- Regression checks pass.
- Documentation is updated.
- Security and compatibility requirements are satisfied.
- No unintended changes remain.
- Git working-tree state is understood.
- Final implementation report is produced.

Delivery completion additionally requires the appropriate commit, push, PR review, and merge workflow.

Remember: a successful implementation report must tell the next engineer exactly what happened, what is verified, what is not finished, and what to do next.
