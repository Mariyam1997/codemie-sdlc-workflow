#!/bin/bash

# Create all 9 CodeMie assistants from exported configurations
# This script creates new assistants (IDs will be different from originals)

set -e

echo "╔══════════════════════════════════════════════════════════════╗"
echo "║                                                              ║"
echo "║   CodeMie Assistants Creation Script                         ║"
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
ASSISTANTS_DIR="$SCRIPT_DIR/../assistants"
OUTPUT_FILE="$SCRIPT_DIR/assistant-ids.txt"

# Clear previous output
> "$OUTPUT_FILE"

echo "Creating 9 assistants..."
echo ""

# Array of assistant files
ASSISTANTS=(
    "requirements-analyst"
    "software-architect"
    "design-reviewer"
    "implementation-planner"
    "developer"
    "code-reviewer"
    "qa-engineer"
    "release-manager"
    "sdlc-orchestrator"
)

# Create each assistant
for assistant in "${ASSISTANTS[@]}"; do
    echo "→ Creating: $assistant"

    # Extract minimal required fields for creation
    jq '{
        name: .name,
        project: .project,
        system_prompt: .system_prompt,
        llm_model_type: .llm_model_type,
        description: .description,
        toolkit_ids: .toolkit_ids,
        datasource_ids: .datasource_ids,
        skill_ids: .skill_ids,
        categories: .categories,
        shared: .shared,
        visibility: "project"
    }' "$ASSISTANTS_DIR/${assistant}.json" > "/tmp/${assistant}-create.json"

    # Create assistant and capture ID
    RESULT=$(codemie sdk assistants create --json "/tmp/${assistant}-create.json" 2>&1)

    if echo "$RESULT" | grep -q "✓"; then
        # Extract ID from result (format may vary)
        ID=$(echo "$RESULT" | grep -oP 'ID: \K[a-f0-9-]+' || echo "unknown")
        echo "  ✓ Created: $ID"
        echo "${assistant}=${ID}" >> "$OUTPUT_FILE"
    else
        echo "  ✗ Failed: $RESULT"
        echo "${assistant}=FAILED" >> "$OUTPUT_FILE"
    fi

    echo ""
done

echo "═══════════════════════════════════════════════════════════"
echo ""
echo "✅ Assistant creation complete!"
echo ""
echo "New assistant IDs saved to: $OUTPUT_FILE"
echo ""
echo "⚠️  IMPORTANT: Update the workflow YAML with these new IDs"
echo "   before creating the workflow!"
echo ""
cat "$OUTPUT_FILE"
echo ""
