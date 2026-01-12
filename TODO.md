## TODO

### in feat/lambda-trial

- [ ] is Finish

1. Define Node.js layout (root = tools, services = runtime).
1. Setup root Node.js environment for shared tooling (volta, lint/format/test).
1. Create Lambda runtime Node.js environment per function under services/lambdas/.
1. Create minimum lambda handler. (Hello,World! & Logs)
1. Create manual invoke script.
1. Update README and TODO.

### out of initial setup

- [ ] is Finish

- Add GitHub Actions for CI (lint/test) and basic status checks
- Add infrastructure setup (Terraform/CloudFormation) for non-local environments
- Add tests (unit/integration) and error-handling guardrails
- Add monitoring/logging defaults for local and future deployments
