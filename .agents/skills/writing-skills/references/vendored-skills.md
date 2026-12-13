# Vendored and adapted skills

A vendored skill, listed in `vendor/sources.tsv`, stays as its authors wrote it. Never edit it here.

- It joins an index skill through `vendor/index.tsv`, and nests under an owner through `vendor/owners.tsv`, because it cannot carry `metadata:`.
- After moving one, update its destination in `vendor/sources.tsv`, and run `scripts/vendor-fetch.sh` to confirm that the copy comes out unchanged.

An adapted skill, rewritten from another project's skill, is this repository's own, so every rule of `writing-skills` applies to it.

- Keep the source's licence file in its folder, listed in `vendor/sources.tsv`.
- Name the source and its licence in a comment under the frontmatter, such as `<!-- Adapted from <project>'s <skill> skill, by <author>, MIT licensed: see LICENSE. -->`.
