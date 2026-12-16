+++
description = "Back up your model settings, test a Paddler upgrade and restore a working deployment."
layout = "LayoutDocumentationPage"
title = "Upgrade and recover"

[[collection]]
after = "docs/best-practices/how-to-handle-the-load"
name = "documentation_pages"
parent = "docs/paddler-in-your-project/index"
+++

Treat the balancer, agents and saved settings as one deployment. Test changes with the same model and a representative prompt in a separate cluster.

## Before changing versions

1. Record your current versions and startup flags. Check the [changelog](docs/introduction/changelog) for required fields and changes to request formats.
2. Save the [desired state](api/management-service/get-balancer-desired-state) as JSON.
3. Test the new version with a copy of the configuration. Use matching balancer and agent versions unless the release explicitly supports a mixed deployment.

## Verify or restore

Pause new traffic and let queued and active requests finish. Stop the old processes. If you use a [state database](docs/starting-out/running-the-balancer-with-state-database), back up the file now and keep the original safe. The balancer updates its working file whenever you change settings.

Start the new version with the same addresses and flags. With in-memory storage, [apply your tested desired state](api/management-service/put-balancer-desired-state) now. Confirm that all expected agents reconnect, [verify the model](docs/troubleshooting/readiness) and repeat your test request. With file storage, restart the test cluster once to verify that the settings persist.

If a model change fails, [send the previous desired state](api/management-service/put-balancer-desired-state) and repeat the checks. If an upgrade fails, stop the new processes and restore the previous binaries and their matching state file. For in-memory storage, reapply the saved desired state after startup. Resume traffic once the checks pass.
