#!/bin/bash

timestamp=$(date +%s)
echo "production:{\"test\":\"message\",\"timestamp\":$timestamp}" \
    | kafka-console-producer --broker-list localhost:29092 --topic test-topic \
      --property parse.key=true --property key.separator=: