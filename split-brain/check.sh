#!/bin/sh
# Detect PostgreSQL split-brain with two commands.
# Run the first one on every node: more than one node with pg_is_in_recovery = f means two primaries.
# Guide: https://www.highavailabilitydata.com/resources/postgresql-split-brain?lang=en
psql -Atc "SELECT inet_server_addr(), pg_is_in_recovery(), timeline_id FROM pg_control_checkpoint();"
patronictl -c /etc/patroni/patroni.yml list
