#!/usr/bin/env bash
# Exit immediately if a command exits with a non-zero status,
set -euo pipefail
exec kafka-server-start /opt/confluent/etc/kafka/server.properties