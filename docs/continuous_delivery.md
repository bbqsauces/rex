## Documentation on Continuous Delivery (CD)

## What is Continuous Delivery?

Continuous Delivery (CD), much like Continuous Integration (CI), is a series of actions that are executed on certain events. CD is a type of automation, which means it does not need a human to manually start it. Instead, CD is automatically invoked during daily developer actions, such as merging code into main.

## Whats the difference between CI and CD?

CI and CD serve fundamentally different purposes. CI handles pre-merge checks and ensures codebase is correct and current. CD is specifically targeted for deployments or *delivery*. Actions that are related to this may be:
* Running a deploy script
* Running a heavier test suite (E2E)
* Starting / Notifying services (in a microservice architecture / node-based cluster)

In REX, CD is used to deploy the site to github.

## How do you write CD?

Writing CD is straightforward and very similar to CI. Just like CI, you use GitHub Actions to run the process, GitHub Workflow to define the process, and write the process in a .yml file in .github/workflows. Inside this file you can build dependencies, optimize to a production build, and run any final, heavier tests.