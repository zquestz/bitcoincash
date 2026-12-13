# BitcoinCash.org

This repository deploys [bitcoincash.org](https://bitcoincash.org). The site itself, including its content, `Dockerfile` and `nginx.conf`, lives in [bchinfo/bch.info](https://github.com/bchinfo/bch.info), which also serves it at [bch.info](https://bch.info). Please open issues and pull requests about the site there.

## Contents

- `release.sh`: builds the Docker image, pushes it to Docker Hub, and restarts the Kubernetes deployment.
- `kube/`: Kubernetes deployment, service, and ingress for bitcoincash.org.

## Deploy

```
./release.sh
```

This builds the image from the `master` branch of [bchinfo/bch.info](https://github.com/bchinfo/bch.info) with `BASE_URL=https://bitcoincash.org/`, pushes it as `zquestz/bitcoincash:latest` and a dated tag, then restarts `deployment/bitcoincash` and waits for the new pods to be ready.

It needs `docker` logged in to Docker Hub and `kubectl` pointed at the cluster.

## License

bitcoincash.org is released under the terms of the MIT license. See [COPYING](COPYING) for more
information or see https://opensource.org/licenses/MIT.
