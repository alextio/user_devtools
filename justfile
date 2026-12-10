# Short commands for this repo. Each recipe is a plain command with
# standard flags, so the raw command always works too.

# Show the recipes
default:
    @just --list

# Install Molecule's collections (molecule/requirements.yml) into .ansible/
deps:
    ansible-galaxy collection install -r molecule/requirements.yml -p .ansible/collections

# yamllint and ansible-lint, as CI's lint job runs them
lint:
    yamllint --strict .
    ansible-lint

# Test a role in Docker (CI runs every scenario): just molecule pnpm
molecule role scenario="default":
    cd roles/{{role}} && molecule -c ../../molecule/base.yml test -s {{scenario}}

# Update a release tool and its checksums: just bump helm 3.22.1
bump role version="" prefix="":
    scripts/bump-release.sh {{role}} {{version}} {{prefix}}

# Build the collection tarball, as CI's build job does
build:
    ansible-galaxy collection build --force
