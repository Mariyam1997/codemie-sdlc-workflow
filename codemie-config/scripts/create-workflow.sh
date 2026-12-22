#!/bin/bash

# Create the CodeMie workflow from exported configuration
# Note: Assistant IDs in the YAML must be updated first!

set -e

echo "╔══════════════════════════════════════════════════════════════╗"
echo "║                                                              ║"
echo "║   CodeMie Workflow Creation Script                           ║"
echo "║                                                              ║"
echo "╚══════════════════════════════════════════════════════════════╝"
echo ""

# Check if codemie CLI is available
if ! command -v codemie &> /dev/null; then
    echo "❌ Error: codemie CLI not found"
    echo "   Install: npm install -g @codemieai/code"
    exit 1
fi

echo "✓ CodeMie CLI found"
echo ""

# Directory setup
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
WORKFLOW_FILE="$SCRIPT_DIR/../workflows/agentic-sdlc-workflow.json"

if [ ! -f "$WORKFLOW_FILE" ]; then
    echo "❌ Error: Workflow file not found at $WORKFLOW_FILE"
    exit 1
fi

echo "⚠️  WARNING: Make sure you've updated the assistant IDs in the workflow YAML!"
echo ""
read -p "Have you updated the assistant IDs? (y/n): " -n 1 -r
echo ""

if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "❌ Aborted. Update assistant IDs first."
    echo ""
    echo "   Steps:"
    echo "   1. Check assistant-ids.txt for new IDs"
    echo "   2. Edit workflows/agentic-sdlc-workflow.json"
    echo "   3. Update assistant_id fields in yaml_config"
    echo "   4. Run this script again"
    echo ""
    exit 1
fi

echo ""
echo "Creating workflow..."
echo ""

# Extract metadata and YAML config
jq '{
    name: .name,
    project: .project,
    description: .description,
    mode: .mode,
    shared: .shared
}' "$WORKFLOW_FILE" > /tmp/workflow-meta.json

# Extract YAML config
jq -r '.yaml_config' "$WORKFLOW_FILE" > /tmp/workflow-config.yaml

# Create workflow
echo "→ Creating: Agentic SDLC Workflow"
codemie sdk workflows create \
    --json /tmp/workflow-meta.json \
    --config /tmp/workflow-config.yaml

echo ""
echo "✅ Workflow created successfully!"
echo ""
echo "   Verify in CodeMie UI:"
echo "   https://codemie.lab.epam.com/"
echo ""
