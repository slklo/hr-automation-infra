# monitoring example

**Owner:** Member 4 — Messaging and Monitoring

This standalone root configuration demonstrates the relative source path for the
[`monitoring` module](../../modules/monitoring). The module is empty, so this example
creates nothing. It is independent of the deployment at the repository root.

From the repository root:

```sh
terraform -chdir=examples/monitoring init -backend=false -input=false
terraform -chdir=examples/monitoring validate
```

These commands check configuration locally. Examples must keep fake,
non-sensitive values and must not reference another root's state.

TODO: Add representative sample inputs and expected outputs after the module
owner publishes the interface. Any future example that creates resources needs
its own explicitly selected account, region, and state configuration.
