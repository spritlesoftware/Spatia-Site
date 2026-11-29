#!/usr/bin/env bash
# Analyze nginx access logs for real AI crawler traffic.
#
# Usage:
#   ./scripts/geo-logs.sh /path/to/access.log
#
# Export a week of logs from the server first, for example:
#   ssh <server> 'sudo zcat /var/log/nginx/access.log.*.gz /var/log/nginx/access.log' > access.log
#
# The --fetch-ip-ranges flag checks each claimed bot against the vendor's
# published address ranges. It downloads seven range files and sends no log data.

set -euo pipefail

if [[ $# -lt 1 ]]; then
  echo "Usage: $0 <access.log>" >&2
  exit 1
fi

if [[ ! -f "$1" ]]; then
  echo "Log file not found: $1" >&2
  exit 1
fi

uvx --from geo-optimizer-skill geo logs --file "$1" --fetch-ip-ranges
