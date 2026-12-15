#!/bin/sh
set -e
if [ ! -f "$CONTACTS_FILE" ]; then
  cp /app/contacts.csv "$CONTACTS_FILE"
fi
exec flask --app app run --host=0.0.0.0 --port=5000