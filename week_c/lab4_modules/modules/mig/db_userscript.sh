metadata_startup_script = <<-EOT
#!/bin/bash

apt-get update -y
apt-get install -y nginx postgresql-client google-cloud-cli

# Galactus (bad)
export PGPASSWORD="${var.db_password}"

# Norrin (good)
NORRIN_PASSWORD=$(gcloud secrets versions access latest --secret="norrin-db-password")

# Test both connections

echo "Testing Galactus..."
psql -h ${var.db_host} -U galactus -d ${var.db_name} -c '\l'

echo "Testing Norrin..."
PGPASSWORD=$NORRIN_PASSWORD psql -h ${var.db_host} -U norrin -d ${var.db_name} -c '\l'

echo "🔥 Norrin vs Galactus lab running" > /var/www/html/index.html
EOT