# PATCH GitHub Template 

A forkable GitHub repo you can use for PATCH projects, designed to help you
implement development best practices.

This repo is initially configured to help you run **Python** projects, but can
be modified as needed, or used just as a reference for your own technologies.

Regardless of whether or not you fork this repo, please be mindful of following
suggested best practices.

## TL;DR

When working on any codebase within PATCH, follow these best practices:

- Document your code on the [PATCH Confluence](https://northeastern-patch.atlassian.net/wiki/home) or in the GitHub repo
- Use Agile methodology, and make use of the [PATCH Jira](https://northeastern-patch.atlassian.net/jira/for-you)
- Implement CI/CD pipelines (we recommend GitHub Actions)
    - Write tests!
- Protect your main branch, require pull request approvals and status checks before merging
- Use either MIT or BSD License, and do not include GPL or LGPL code or dependencies
- Integrate linting/formatting/type-checking, and automated testing in your pipelines.
    - Consider using pre-commit hooks to make sure developers push formatted/linted code

## Adding Documentation

The PATCH organization already has a [Confluence Wiki](https://northeastern-patch.atlassian.net/wiki/home)
set up. Please take advantage of this as a resource to document your team's
work. Consider adding docs for

- Architechture Overviews: How is your project made up, and what tools does it requiret to run?
- Developing Guides: How can developers on your team contribute to any code written?
- Testing and Debugging: How do you test and debug your code?
- CI/CD: How is your code built, tested, and deployed?

It may also be helpful to add docs as markdown files in your GitHub repo. Create
documentation wherever it makes sense, but let's please try to limit ourselves
to using Confluence and GitHub.

> [!TIP]
> This repository contains example documentation in the [`docs` directory](./docs/internal/)

## Agile Best Practices

> Agile is an approach that divides work into phases, emphasizing continuous delivery and improvement. The Agile methodology benefits teams by enabling adaptive planning, rapid execution, and ongoing evaluation, leading to more responsive and successful outcomes.

Further Reading on [Atlassian's What is the Agile methodology?](https://www.atlassian.com/agile) page

So that we can most efficively organize developers around actionable tasks, and monitor project progress, we'll be using the [PATCH Jira](https://northeastern-patch.atlassian.net/jira/for-you) for project management.

Each task should be a Jira ticket, and is assigned to team members in 2 week "sprints". Team members should aim to have completed their tasks by the end of the sprint. Larger tasks can be organized as Epics, which subdivide into smaller tasks as individual tickets. We recommend meeting daily with your team in a quick standup meeting to report on sprint progress.

Feel free to use our [Sprint Retropsective template](https://northeastern-patch.atlassian.net/wiki/spaces/SD/pages/36175875/Template+-+Sprint+Retrospective) to reflect on sprints as they are completed. These documents can be copied and saved in Confluence.

### Further Reading

* [Agile Methodology Wikipedia](https://en.wikipedia.org/wiki/Agile_software_development)
* [Learn agile with Jira (tutorials)](https://www.atlassian.com/agile/tutorials)

## GitHub CI/CD

> CI/CD stands for Continuous Integration and Continuous Deployment (or Continuous Delivery). It's a set of practices and tools designed to improve the software development process by automating builds, testing, and deployment, enabling you to ship code changes faster and reliably.

Further Reading on [GitHub's What is CI/CD?](https://github.com/resources/articles/ci-cd) page

We *strongly* recommend you implement CI/CD pipelines to automatically test, build, and deploy your code.

> [!TIP]
> This repository contains an [example Github Action](./.github/workflows/ci.yml) that can be modified for CI/CD

### Testing

Testing should be considered a must, and needs to be implemented into any CI/CD pipeline. Code should only be merged if tests pass.

> [!TIP]
> This repository uses pytest for testing

## Protected `main` Branch

If you implement best CI/CD practices, changes to your main branch will automatically be deployed to a staging environment. As such, your main branch should be *protected*. This protects against threats like broken code being merged into main (and then being deployed) or someone accidentally deleting team work, and helps you organize your code.

Whenever developing a new feature for your project, create a new branch. When you're ready to merge your new additions into the codebase, create a Pull Request. This will trigger a GitHub Action that will run checks on your code, ensuring it passes tests, is properly formatted, and can be built/deployed. Another team member will then review your code. If everything looks good you'll get an approval, allowing you to merge your branch into `main`. Otherwise, you can integrate team feedback and re-request a review.

You can protect your branch in GitHub in the `Settings` menu > Rules > Rulesets

> [!TIP]
> You can [view the rules for this repo](https://github.com/PATCH-UPGRADE/patch-github-template/settings/rules) on GitHub.

### Further Reading

* [GitHub documentation on protected branches](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-protected-branches/about-protected-branches)

## Code Review Guidelines

Review [suggested Code Review Guidelines on Confluence](https://northeastern-patch.atlassian.net/wiki/spaces/SD/pages/36503554/Code+Review+Guidelines)

## Linting / Formatting / Type-Checking

> [!TIP]
> This repo uses [ruff](https://astral.sh/ruff) for Python linting and formatting, and [pre-commit](https://pre-commit.com/) for pre-commit hooks.

Linting and formatting helps create common standards for developers and reduces the number of unnecessary changes to a codebase.

Type checking helps find bugs and logical errors before they create problems in production.

Pre-commit hooks help developers save time, and limit the number of workflows that need to be ran, by running linting/formatting checks before committing.

Pre-commit hooks to check out:

* [pre-commit](https://pre-commit.com/) (Multiple languages)
* [husky](https://github.com/typicode/husky) (often used for JS/TypeScript)

Linters/formatters/type-checkers to check out:

* [ruff](https://astral.sh/ruff) (Python linting and formatting)
* [pyright](https://github.com/microsoft/pyright) (Python type checking)
* [ty](https://github.com/astral-sh/ty) (Python type checking)
* [black](https://github.com/psf/black) (Python formatting)
* [biome](https://biomejs.dev/) (TYpescript/JS linting and formatting)
* [eslint](https://eslint.org/) (JS linting and type checking)
* [tsc](https://www.npmjs.com/package/typescript) (TypesScript type checking)
* [prettier](https://prettier.io/) (JS/TypeScript code formatting)

## Misc Further Reading

* [Git basics guide](https://github.com/git-guides)

## Getting Help / Feedback

Not familiar with software development? Feel free to [ping Cassidy](https://patch-upgrade.slack.com/team/U09LV8SNULW) in the PATCH slack.
