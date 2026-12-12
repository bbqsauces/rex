## Documentation on Continuous Integration (CI)

Continuous Integration (CI) is a series of actions that happen when code is 'integrated' into main. CI is a type of automation, meaning these actions happen without relying on developers to initiate them. Because they are automated, CI is a great place to define actions that ensure your code is correct (testing) or ensure the app is properly constructed (building).

## Testing in CI

Developers *should* be testing their code, but mistakes happen. CI ensures mistakes don't happen. A test step inside a CI pipeline always runs against the requested changes and checks for correctness. Additionally, CI pipelines can be configured to *block* pull requests if they don't pass a step, such as testing. This is important for two reasons. First, you can always be sure code behind a CI pipeline passes tests (doesn't mean correct!) and two you don't have to rely on humans to run these correctness tests.

## Building in CI

Another responsibility that can go into a CI pipeline is *building* Oftentimes, a build is a compiled or transpiled version of code that other systems rely on. If a CI test runs against the built system, a build step in CI ensures the build is actually saved into the repo. This eliminates a common source of errors and once again removes another responsibility from human error. 

## How to write CI?

CI pipelines for GitHub are written using GitHub Actions, GitHub Workflows, and .yml files. A yml file in /.github/workflows defines what happens during CI. Ours is in the same location and is called ci.yml. All together, these steps are called a Workflow. GitHub Actions is a service that can run workflows when things happen. In the yml file, you define when the Workflow is executed. This information is shared with GitHub Actions, which manages executing the Workflow on your behalf.