# PostgreSQL high availability examples

Ready-to-copy configuration for a PostgreSQL high-availability cluster with **Patroni, etcd, HAProxy and PgBouncer**, plus a browser-based **quorum and split-brain simulator**.

| Folder | What it is | Full guide |
|---|---|---|
| [`patroni/`](patroni/) | Minimal `patroni.yml` and a `patronictl` cheatsheet | [What is Patroni](https://www.highavailabilitydata.com/resources/patroni-postgresql?lang=en) |
| [`haproxy/`](haproxy/) | Route writes to the Patroni leader and reads to the replicas | [What is Patroni](https://www.highavailabilitydata.com/resources/patroni-postgresql?lang=en) |
| [`pgbouncer/`](pgbouncer/) | Transaction pooling in front of PostgreSQL | [PgBouncer guide](https://www.highavailabilitydata.com/resources/pgbouncer-postgresql?lang=en) |
| [`split-brain/`](split-brain/) | Detect two primaries with two commands | [PostgreSQL split-brain](https://www.highavailabilitydata.com/resources/postgresql-split-brain?lang=en) |
| [`quorum-simulator/`](quorum-simulator/) | What happens with 2 nodes, 2 nodes + witness or 3 nodes when a node or the network fails (open `index.html` in a browser) | [Quorum simulator](https://www.highavailabilitydata.com/resources/postgresql-quorum-simulator?lang=en) |

Replace the example IPs (`10.0.0.x`) and the `CHANGE_ME` passwords before use.

## Don't want to write these by hand?

[HighAvailabilityData](https://www.highavailabilitydata.com/?lang=en) is a free web console that deploys and runs this stack on your own servers (and MariaDB Galera, MySQL Group Replication, MongoDB, Valkey/Redis and ClickHouse), with automatic failover, backups with PITR and monitoring. No limit on servers, clusters or nodes, and no per-node pricing.

---

Examples licensed under the [MIT licence](LICENSE). Maintained by NUTRADELIS S.L.
