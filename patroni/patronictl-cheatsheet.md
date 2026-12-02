# patronictl cheatsheet

Guide: [What is Patroni and how it works](https://www.highavailabilitydata.com/resources/patroni-postgresql?lang=en)

```bash
# Cluster state: leader, replicas, lag and timeline
patronictl -c /etc/patroni/patroni.yml list

# Planned switch of the primary from pg1 to pg2
patronictl -c /etc/patroni/patroni.yml switchover --leader pg1 --candidate pg2 --scheduled now

# Manual failover to pg2 (also when there is no healthy primary)
patronictl -c /etc/patroni/patroni.yml failover --candidate pg2

# Restart PostgreSQL on one member, for example after changing a parameter
patronictl -c /etc/patroni/patroni.yml restart pg-cluster pg3

# Rebuild a replica from scratch
patronictl -c /etc/patroni/patroni.yml reinit pg-cluster pg3

# Edit the dynamic configuration stored in the DCS
patronictl -c /etc/patroni/patroni.yml edit-config

# Maintenance: disable and re-enable automatic failover
patronictl -c /etc/patroni/patroni.yml pause
patronictl -c /etc/patroni/patroni.yml resume
```
