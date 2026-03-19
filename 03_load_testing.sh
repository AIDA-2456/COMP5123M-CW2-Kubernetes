#!/bin/bash
# HTTP Load Generation using 'wrk'

# Edge Test (Port 8081)
# 4 threads, 50 connections, 60 seconds
wrk -t4 -c50 -d60s http://localhost:8081

# Cloud Test (Port 8082)
# 4 threads, 50 connections, 60 seconds
wrk -t4 -c50 -d60s http://localhost:8082
