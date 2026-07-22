# LexiForge Data

LexiForge Data is the canonical source repository for official LexiForge datasets. It contains dataset records and the policy documents needed to maintain them. It contains no application logic.

[LexiForge](https://github.com/Ousdal-IT/LexiForge) is the offline tool that validates, reviews, analyses, and builds these datasets. A future LexiForge-Web may provide a contribution and moderation interface, but it will neither own the data nor redefine release eligibility. Every interface must produce the same versioned dataset contract and pass LexiForge validation.

## Dataset root

The normative interface begins at [`data/`](data/):

```text
data/
├── manifest.yaml
├── shared/
│   ├── blocklist-types.yaml
│   ├── categories.yaml
│   ├── policy.yaml
│   └── scoring.yaml
└── languages/
    ├── en/
    ├── nb/
    └── nn/
```

Repository names, Git hosting, branches, and the location of `data/` inside a checkout are not part of the contract. See [repository architecture](docs/repository.md) and [dataset policy](docs/dataset-policy.md).

## Validate locally

Install a compatible LexiForge release from its repository, then point it at this checkout:

```bash
git clone https://github.com/Ousdal-IT/LexiForge.git ../LexiForge
uv tool install ../LexiForge
lexiforge validate-repository --data-root ./data
lexiforge validate --data-root ./data --all
```

LexiForge is the sole source of dataset schema and semantic validation. The small hygiene script in this repository only checks repository structure, UTF-8, and LF line endings:

```bash
./scripts/check-repository-hygiene.sh
```

## Contributing and releases

Start with [CONTRIBUTING.md](CONTRIBUTING.md) and the detailed [contributor guide](docs/contributor-guide.md). Changes require human review; tools never approve words automatically. Releases follow [docs/releases.md](docs/releases.md) and are recorded in [CHANGELOG.md](CHANGELOG.md).

The current manifest declares dataset schema 1, dataset version `0.2.5-dev`, and compatibility with LexiForge `>=0.1.0,<1.0.0`. The manifest is authoritative.

## Licensing

Eligible LexiForge-created data is dedicated under CC0 1.0 only when the project has the rights to do so. Source-specific terms and provenance remain binding. See [LICENSE](LICENSE) and [docs/licensing.md](docs/licensing.md).
