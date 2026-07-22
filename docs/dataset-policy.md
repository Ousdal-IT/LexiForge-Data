# Dataset policy

## Authority and invariants

Official releases from this repository are authoritative LexiForge datasets. The manifest declares the dataset version, schema version, supported languages, license identity, maintainer, and compatible LexiForge range.

Every change must preserve these invariants:

- candidate UUIDs are stable and never reused;
- provenance is accurate, complete, and retained;
- review history is append-only and reflects human decisions;
- source ordering and formatting remain deterministic;
- generated builds are reproducible from committed source data;
- automated findings never become semantic approval.

Do not normalize existing records merely for style. Do not regenerate UUIDs or review events. A correction to historical provenance or review data needs explicit maintainer approval, a clear audit explanation, and a changelog entry; it must not be disguised as routine cleanup.

## Lifecycle

1. A contributor proposes a candidate and corresponding provenance.
2. LexiForge validates repository structure and record syntax.
3. Human reviewers assess language policy, safety, provenance, and licensing.
4. Decisions are appended to review history using LexiForge's supported workflow.
5. Maintainers prepare a coherent dataset version and run the release checklist.
6. The reviewed commit is tagged; generated artefacts, if any, are produced by LexiForge outside this source tree.

Shared policy, scoring, category, language-profile, and blocklist changes can affect many records and require heightened review. Scores and structural analysis are decision support only.

## Compatibility

The dataset interface, not repository topology, is the stable boundary. A breaking contract change increments `schema_version` and requires coordinated LexiForge support. Compatible dataset contents evolve through `dataset_version`. The inclusive minimum and exclusive maximum LexiForge versions in `manifest.yaml` are enforced by LexiForge.
