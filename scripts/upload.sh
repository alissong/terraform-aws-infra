#!/bin/bash
set -e

BUCKET="site-5etools-alisson"
SOURCE_DIR="../5etools-site/site"

echo "Uploading site content to S3 bucket: $BUCKET"
aws s3 sync "$SOURCE_DIR" "s3://$BUCKET" --delete
echo "Upload complete!"