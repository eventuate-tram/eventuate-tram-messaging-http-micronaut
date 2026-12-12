#! /bin/bash -e

DOCKER_HOST_IP=$(hostname -I | sed -e 's/ .*//g')
export DOCKER_HOST_IP

./build-and-test-all-mysql-binlog.sh

./deploy-artifacts.sh
