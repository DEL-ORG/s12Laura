

#!/bin/bash

echo "Pulling latest code..."
git pull origin main

echo "Installing dependencies..."
npm install

echo "Restarting app..."
pm2 restart app

echo "Deployment complete!"

import subprocess

def run_command(command, step_name):
    print(f"{step_name}...")
    result = subprocess.run(command, shell=True)

    if result.returncode != 0:
        print(f"❌ Error during: {step_name}")
        exit(1)

# Step 1: Pull latest code
run_command("git pull origin main", "Pulling latest code")

# Step 2: Install dependencies
run_command("npm install", "Installing dependencies")

# Step 3: Restart app
run_command("pm2 restart app", "Restarting app")

print("✅ Deployment complete!")



#!/bin/bash

echo "Disk Usage:"
df -h

echo "Memory Usage:"
free -h
