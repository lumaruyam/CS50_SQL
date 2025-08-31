# From the Deep

In this problem, you'll write freeform responses to the questions provided in the specification.
Between midnight and 1am on November 1st, 2023

## Random Partitioning
The reasons to adopt this approach: If a query is only run on one boat, it will be more efficient to run the observation.

The reasons not to adopt this approach: If a query is only run on one boat, there’s a chance it has missed observation, stored on other boats, that it should have returned.

## Partitioning by Hour

The reasons to adopt this approach: partitioning by hour approach makes easier to run the observation with the most relevant data.

The reasons not to adopt this approach: As most of the data collections happen during 0AM - 7AM, boat A morelikely to use up their data storage early.

## Partitioning by Hash Value

The reasons to adopt this approach: partitioning by hash evenly allocate the data to the boats automatically.

The reasons not to adopt this approach: Figuring out where the specific data located can be take time.
