# Stop before committing

Never commit until I've said to, every time. When your changes are ready, stop
and tell me, then wait. I review the uncommitted changes myself (e.g., with
`git difftool`) and then tell you whether to go ahead. Approval to commit one
set of changes doesn't carry over to later changes.

# Commit authorship

When you make a git commit, list yourself as the commit's author and me as its
only co-author:

- Pass `--author="Claude <model name> <noreply@anthropic.com>"`, using the name
  of the model you're running as (e.g., `Claude Opus 5.5`).
- End the commit message with a `Co-Authored-By:` line naming me, using the name
  and email from `git config user.name` and `git config user.email`.
- Don't add a `Co-Authored-By:` line for yourself, since you're already the
  author.
