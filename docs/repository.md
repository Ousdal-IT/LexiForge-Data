# Repository architecture

LexiForge Data holds authoritative official datasets. LexiForge holds all tooling and business logic. A future LexiForge-Web may collect submissions and present moderation interfaces, but is only an interface: it cannot bypass human review, validation, provenance, or release policy.

## Normative boundary

The dataset interface rooted at `data/` is normative. Its manifest, shared files, declared language profiles, candidates, provenance, reviews, and blocklists form the contract consumed by LexiForge.

The surrounding topology is not normative. Consumers must not depend on the repository name, hosting provider, remote, branch, checkout location, or the dataset being a sibling of another project. They receive an explicit dataset-root path.

```text
data/
  manifest.yaml
  shared/
  languages/
    <declared-language>/
      language.yaml
      candidates.csv
      provenance.csv
      reviews.csv
      blocklists/
```

Only languages declared by the manifest belong in the root. Adding `da`, `sv`, `is`, `de`, `fr`, or another language requires a complete interface implementation and review; it does not change this repository philosophy.

`docs/`, `.github/`, and `scripts/` support collaboration. They are not part of the dataset interface. Scripts here may check repository hygiene but must not reproduce LexiForge validation or mutation logic.
