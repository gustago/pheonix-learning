#!/bin/sh
set -e

# Run migrations
bin/library eval "Library.Release.migrate"

# Start the server
bin/library start
