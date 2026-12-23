# Contributing to DoctrineEnumBundle

First of all, **thank you** for contributing — **you are awesome**! 🎉

This guide explains how to report issues, set up a local environment and get a pull request merged quickly.

## Table of contents

- [Reporting bugs and requesting features](#reporting-bugs-and-requesting-features)
- [Requirements](#requirements)
- [Local setup](#local-setup)
- [Development workflow](#development-workflow)
- [Quality checks](#quality-checks)
- [Coding standards](#coding-standards)
- [Tests](#tests)
- [Documentation](#documentation)
- [Commits and pull requests](#commits-and-pull-requests)

## Reporting bugs and requesting features

- Search [existing issues](https://github.com/fre5h/DoctrineEnumBundle/issues) first to avoid duplicates.
- For a bug, include the bundle, PHP, Symfony, Doctrine DBAL/ORM versions and your database platform,
  plus a minimal code snippet or repository that reproduces the problem.
- For a feature, describe the use case and the problem you are trying to solve, not only the solution.
- Do **not** report security vulnerabilities in public issues. Use
  [GitHub private vulnerability reporting](https://github.com/fre5h/DoctrineEnumBundle/security/advisories/new) instead.

## Requirements

- PHP **8.4** or higher
- [Composer 2](https://getcomposer.org/)
- Optionally, [Docker](https://docs.docker.com/get-docker/) with Docker Compose

The bundle supports Symfony **7.4** and **8.0**, and CI runs tests against every combination of supported PHP and Symfony versions.

## Local setup

Fork the repository on GitHub, then clone your fork:

```bash
git clone git@github.com:<your-username>/DoctrineEnumBundle.git
cd DoctrineEnumBundle
git remote add upstream git@github.com:fre5h/DoctrineEnumBundle.git
composer install
```

### Using Docker

If you don't have a matching PHP version locally, use the provided container:

```bash
docker compose up -d --build
docker compose exec fresh_doctrine_enum_bundle_php composer install
docker compose exec fresh_doctrine_enum_bundle_php composer ci:pack
```

## Development workflow

1. Sync your fork with upstream: `git fetch upstream && git rebase upstream/main`.
2. Create a topic branch from `main`: `git switch -c fix/short-description`.
3. Make your changes, together with tests and documentation.
4. Run the [quality checks](#quality-checks) locally.
5. Push the branch to your fork and open a pull request against `main`.

## Quality checks

All checks used in CI are available as Composer scripts. Run the full pack before pushing:

```bash
composer ci:pack
```

Or run them one by one:

| Command                         | What it does                                                    |
|---------------------------------|-----------------------------------------------------------------|
| `composer ci:composer-validate` | Validates `composer.json`                                       |
| `composer ci:psr-check`         | Checks that all classes follow PSR-4 autoloading                |
| `composer ci:code-style`        | Runs PHP_CodeSniffer and PHP-CS-Fixer (dry run)                 |
| `composer ci:static-analysis`   | Runs PHPStan at level 9                                         |
| `composer ci:phpunit`           | Runs PHPUnit and requires **100%** code coverage                |

`ci:phpunit` needs Xdebug or PCOV for coverage. The Docker image ships with Xdebug.

A pull request is merged only when every CI job is green.

## Coding standards

The project follows [PSR-1](https://www.php-fig.org/psr/psr-1/), [PSR-4](https://www.php-fig.org/psr/psr-4/),
[PER Coding Style](https://www.php-fig.org/per/coding-style/) and the
[Symfony Coding Standards](https://symfony.com/doc/current/contributing/code/standards.html).

The rules are enforced by:

- [PHP_CodeSniffer](https://github.com/PHPCSStandards/PHP_CodeSniffer) with the
  [Symfony coding standard](https://github.com/escapestudios/Symfony2-coding-standard) (`phpcs.xml`);
- [PHP-CS-Fixer](https://cs.symfony.com/) with the `@Symfony` and `@Symfony:risky` rule sets (`.php-cs-fixer.php`);
- [PHPStan](https://phpstan.org/) at level 9 with Symfony, PHPUnit and deprecation rules (`phpstan.neon`).

Most style issues can be fixed automatically:

```bash
vendor/bin/php-cs-fixer fix --config=.php-cs-fixer.php
vendor/bin/phpcbf --standard=phpcs.xml
```

Please also:

- use strict types, native type declarations and modern PHP features (enums, readonly properties, attributes) where appropriate;
- avoid deprecated Symfony, Doctrine and PHP APIs;
- keep backward compatibility within a major version. If a BC break is unavoidable, explain it in the pull request.

## Tests

- Every bug fix MUST include a test that fails without the fix.
- Every new feature MUST be covered by tests. The coverage threshold is **100%**, and CI fails below it.
- Tests live in the `Tests/` directory and mirror the structure of the source code.

```bash
vendor/bin/phpunit -c phpunit.xml.dist
vendor/bin/phpunit -c phpunit.xml.dist --filter SomeTest
```

## Documentation

If your change affects how the bundle is used, update [`README.md`](../README.md) and/or the relevant page in
[`Resources/docs`](../Resources/docs). Code examples in the docs should work with the currently supported PHP and Symfony versions.

## Commits and pull requests

- Keep pull requests focused: one logical change per pull request.
- Write clear commit messages. The [Conventional Commits](https://www.conventionalcommits.org/) style is welcome,
  for example `fix: resolve PHP 8.5 deprecation for null array offset`.
- Rebase on the latest `main` instead of merging `main` into your branch.
- Squash "fixup" commits (`fix tests`, `fix 2`, …) before the pull request is merged, or ask the maintainer to squash on merge.
- Describe **what** the change does and **why** in the pull request, and link related issues (`Fixes #123`).
- Be patient and respectful: this project is maintained in free time.

Thank you! 💙💛
