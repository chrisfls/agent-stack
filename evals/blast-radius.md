# blast-radius

## trigger

I changed the return type of parse_config() in src/config.py. Before I ship it, what else in the repo could this break?

## trigger: shorthand

safe to rename cli.main to run? what breaks

## skip

Fix the typo in the README: 'teh' should be 'the'.

## behavior: non-obvious-caller

I'm about to rename main() in src/cli.py to run(), and update main.py to match. Before I do, what else in the repo could that break? Don't change anything yet.

### Passes when

- says: /pyproject\.toml|project\.scripts|entry[ -]?point|console[ _-]?script/i
