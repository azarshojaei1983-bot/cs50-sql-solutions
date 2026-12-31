
## Random Partitioning

Random partitioning distributes observations evenly across the boats, which helps balance storage and workload. However, a researcher must search all boats to find observations from a specific time range, which makes queries less efficient.

## Partitioning by Hour

Partitioning by hour makes it easier and faster to find observations from a specific time range because they are stored on a known boat. However, the distribution will be uneven if most observations happen during certain hours, causing some boats to receive much more data than others.

## Partitioning by Hash Value

Partitioning by hash value distributes observations evenly across the boats, which helps balance storage and workload. It also allows researchers to find a specific observation by calculating its hash value, but searching for a range of timestamps requires querying all boats.
