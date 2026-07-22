# Contributor guide

## Add candidates

Use the candidate workflow supplied by a compatible LexiForge release and target `data/`. Keep submissions focused on one language and source. New candidates need new UUIDs generated through the documented tool workflow; never hand-reuse, renumber, or rewrite an existing UUID. Inspect dry-run output before applying it.

Add a matching provenance record in the same pull request. State what you actually know: source kind and reference, contributor assertion, license basis, independent/bulk status, and useful notes. Empty values are acceptable only where the schema and facts permit them. Fabricated specificity is not.

## Review candidates

Run LexiForge validation and advisory reports, then make a human decision against the applicable language profile and shared policy. Use the LexiForge review workflow to append the decision. Never generate approval from a score, model answer, frequency, or similarity result. Preserve prior review events exactly.

## Update provenance

Add provenance for new candidates at submission time. Correct historical provenance only through a dedicated, explained audit pull request with maintainer and licensing review. Do not rewrite provenance to make a release appear eligible.

## Update blocklists

Explain the risk addressed, affected language, blocklist type, source, and expected impact. Update the declared blocklist metadata and file according to the existing interface. Keep UTF-8/LF formatting and deterministic ordering required by LexiForge. Blocklist changes require human policy review and a full all-language validation because shared configuration may have cross-language effects.

## Prepare a release

Release preparation is maintainer work. Group reviewed changes, update the manifest version and compatibility range, update the changelog, pin the LexiForge version used for verification, and complete [the release checklist](releases.md). Do not commit generated reports or builds and do not implement release automation here.

## Add a language

A future language gets one complete `data/languages/<code>/` implementation using the current interface and a manifest declaration. It needs responsible maintainers, a reviewed profile, complete required files, legitimate provenance, enough human-reviewed candidates, and LexiForge validation. No core philosophy or top-level repository redesign is needed.
