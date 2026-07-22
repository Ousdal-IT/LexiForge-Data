# Review process

## Pull-request review

At least one maintainer with relevant language or policy competence reviews every data change. High-impact changes—bulk sources, licensing, shared policy, language profiles, blocklists, compatibility, or release metadata—should receive a second maintainer review.

Reviewers verify:

- the diff is focused and deterministic;
- existing UUIDs, provenance, and review history are unchanged unless the pull request explicitly audits a correction;
- every new candidate has truthful, specific provenance and a defensible license basis;
- third-party and bulk sources have explicit rights review;
- decisions are human judgments consistent with language and moderation policy;
- LexiForge repository and dataset validation pass.

Automated scores, similarity results, and generated reports may highlight work. They never approve words, invent provenance, or substitute for a reviewer.

## Review records

Use LexiForge's documented review command and dry-run/apply workflow. Inspect the staged diff before committing. Review events are append-only: do not delete, reorder, backdate, regenerate, or rewrite prior events. A later decision supersedes an earlier decision through a new event rather than historical editing.

Conflicts of interest and uncertain language judgments should be disclosed. Leave a candidate pending when evidence or competent review is insufficient.

## Merge readiness

A pull request is ready only when required human approvals are present, provenance and licensing questions are resolved, CI passes, and the final diff contains no generated output or unrelated reformatting.
