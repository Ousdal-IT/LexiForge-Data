# Contributing

Thank you for helping maintain official LexiForge datasets. By participating, follow the [Code of Conduct](CODE_OF_CONDUCT.md).

Dataset changes must be small, attributable, deterministic, and reviewable. Never invent provenance, reuse or rewrite a candidate UUID, alter existing review history, or treat an automated score as approval. Do not add bulk dictionaries or wordlists without explicit source and license review.

## Workflow

1. Read the [contributor guide](docs/contributor-guide.md), [dataset policy](docs/dataset-policy.md), and [licensing policy](docs/licensing.md).
2. Create a focused branch and edit only source data and relevant documentation.
3. Add candidate and provenance records together. Append review decisions only after a human decision.
4. Run `./scripts/check-repository-hygiene.sh`.
5. Install a compatible LexiForge version and run:

   ```bash
   lexiforge validate-repository --data-root ./data
   lexiforge validate --data-root ./data --all
   ```

6. Open a pull request describing the source, license basis, language, intended change, and validation result.

All dataset validation and mutation workflows are owned by LexiForge. This repository does not reproduce them. See [docs/review-process.md](docs/review-process.md) for reviewer responsibilities and [docs/releases.md](docs/releases.md) for release preparation.
