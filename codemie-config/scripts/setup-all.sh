#!/bin/bash

# Complete automated setup of CodeMie SDLC configuration
# This orchestrates all setup steps in order

set -e

echo "╔══════════════════════════════════════════════════════════════╗"
echo "║                                                              ║"
echo "║   Complete CodeMie SDLC Setup                                ║"
echo "║                                                              ║"
echo "╚══════════════════════════════════════════════════════════════╝"
echo ""

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

echo "This script will:"
echo "  1. Create all 9 assistants"
echo "  2. Prompt you to update workflow YAML with new IDs"
echo "  3. Create the workflow"
echo "  4. Provide instructions for datasource setup"
echo ""
read -p "Continue? (y/n): " -n 1 -r
echo ""

if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "❌ Aborted"
    exit 1
fi

echo ""
echo "════════════════════════════════════════════════════════════"
echo " Step 1: Creating Assistants"
echo "════════════════════════════════════════════════════════════"
echo ""

bash "$SCRIPT_DIR/create-assistants.sh"

echo ""
echo "════════════════════════════════════════════════════════════"
echo " Step 2: Update Workflow Configuration"
echo "════════════════════════════════════════════════════════════"
echo ""
echo "⚠️  MANUAL STEP REQUIRED"
echo ""
echo "Before creating the workflow, you must:"
echo ""
echo "1. Open: codemie-config/workflows/agentic-sdlc-workflow.json"
echo ""
echo "2. In the 'yaml_config' field, update each assistant_id:"
echo ""
cat "$SCRIPT_DIR/assistant-ids.txt" | while IFS='=' read -r name id; do
    echo "   - $name: $id"
done
echo ""
echo "3. Save the file"
echo ""
read -p "Press Enter when you've updated the workflow YAML..."

echo ""
echo "════════════════════════════════════════════════════════════"
echo " Step 3: Creating Workflow"
echo "════════════════════════════════════════════════════════════"
echo ""

# Create workflow (will prompt for confirmation)
bash "$SCRIPT_DIR/create-workflow.sh"

echo ""
echo "════════════════════════════════════════════════════════════"
echo " Step 4: Datasource Setup"
echo "════════════════════════════════════════════════════════════"
echo ""
echo "⚠️  MANUAL STEP REQUIRED"
echo ""
echo "Create the datasource manually:"
echo ""
echo "codemie sdk datasources create code --data '{"
echo "  \"name\":\"codemie-sdlc-workflow\","
echo "  \"project_name\":\"YOUR_PROJECT_NAME\","
echo "  \"link\":\"https://github.com/YOUR_USERNAME/codemie-sdlc-workflow\","
echo "  \"branch\":\"main\","
echo "  \"index_type\":\"code\","
echo "  \"shared_with_project\":true,"
echo "  \"docs_generation\":true"
echo "}'"
echo ""
echo "Then attach it to assistants 2-6:"
echo "  - Software Architect"
echo "  - Implementation Planner"
echo "  - Developer"
echo "  - Code Reviewer"
echo "  - QA Engineer"
echo "  - Release Manager"
echo ""

echo "════════════════════════════════════════════════════════════"
echo ""
echo "✅ Setup Complete!"
echo ""
echo "   Verify everything in CodeMie UI:"
echo "   https://codemie.lab.epam.com/"
echo ""
echo "   Test the workflow with a simple user story!"
echo ""
