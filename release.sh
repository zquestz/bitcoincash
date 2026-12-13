#!/bin/bash
set -euo pipefail

# Get current date.
curdate=`date +'%m-%d-%Y'`

# Build the site for bitcoincash.org and the docker image from bch.info's master branch.
docker build --pull --build-arg BASE_URL=https://bitcoincash.org/ -t bitcoincash \
  https://github.com/bchinfo/bch.info.git#master

# Tag and push to Docker Hub.
docker tag bitcoincash zquestz/bitcoincash:latest
docker tag bitcoincash zquestz/bitcoincash:$curdate
docker push zquestz/bitcoincash:latest
docker push zquestz/bitcoincash:$curdate

# Restart kubernetes deployment and wait until the new pods are ready.
kubectl rollout restart deployment/bitcoincash
kubectl rollout status deployment/bitcoincash
