# Working on LexiForge Data

This is the canonical data repository. It contains no LexiForge business logic, Python package, web framework, database, API, or publishing implementation. Validation and data mutation commands belong in the LexiForge tooling repository.

- Treat `data/` as a versioned interface. Read `data/manifest.yaml` and use a compatible LexiForge installation before editing.
- Preserve data integrity. Make the smallest deterministic edit and do not reorder, normalize, reformat, or regenerate unrelated records.
- Existing candidate UUIDs are permanent. Never rewrite or reuse them. Let the documented LexiForge workflow create identifiers for genuinely new candidates.
- Provenance is mandatory. Preserve it exactly, never invent or infer a source, license basis, contributor assertion, date, or eligibility claim.
- Review history is append-only. Never rewrite, squash, delete, backdate, or regenerate review events.
- Never approve or reject words automatically. Scores, reports, similarity checks, and model suggestions are advisory; a named human reviewer makes the decision.
- Do not silently change blocklists, shared policy, language profiles, compatibility ranges, or dataset versions. Explain their impact in the pull request.
- Do not add third-party or bulk word sources without explicit provenance and license review. CC0 eligibility must be established, not assumed.
- Keep UTF-8 text with LF endings. Avoid locale-dependent sorting, timestamps, randomness, and filesystem-order assumptions.
- Do not commit generated builds, reports, caches, environments, or release artefacts as source data.
- Future languages use `data/languages/<code>/` and the existing dataset interface. Do not add speculative empty language directories.
- Before finishing, run `./scripts/check-repository-hygiene.sh`, `lexiforge validate-repository --data-root ./data`, and `lexiforge validate --data-root ./data --all`.
