#!/bin/bash
# Create implementation plan from pipeline specification

set -euo pipefail

# Get the directory where this script is located
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/../.." && pwd)"

# Source common functions
source "$SCRIPT_DIR/common.sh"

# Get current pipeline info
BRANCH_INFO=$(get_pipeline_info_from_branch)
CURRENT_BRANCH=$(echo "$BRANCH_INFO" | grep -o '"CURRENT_BRANCH": "[^"]*"' | cut -d'"' -f4)

# Determine feature directory from current branch
if [[ "$CURRENT_BRANCH" =~ ^[0-9]{3}- ]]; then
    FEATURE_DIR="$ROOT_DIR/specs/$CURRENT_BRANCH"
else
    echo "Error: Not on a pipeline feature branch. Current branch: $CURRENT_BRANCH" >&2
    echo "Please run /specify first to create a pipeline specification." >&2
    exit 1
fi

SPEC_FILE="$FEATURE_DIR/spec.md"
PLAN_FILE="$FEATURE_DIR/plan.md"

# Check if spec file exists
if [[ ! -f "$SPEC_FILE" ]]; then
    echo "Error: Pipeline specification not found at $SPEC_FILE" >&2
    echo "Please run /specify first to create a pipeline specification." >&2
    exit 1
fi

# Initialize plan file with basic structure
PIPELINE_NAME=$(basename "$CURRENT_BRANCH" | sed 's/^[0-9]*-//')

cat > "$PLAN_FILE" << EOF
# Implementation Plan: $PIPELINE_NAME

**Feature Branch**: \`$CURRENT_BRANCH\`  
**Created**: $(date +%Y-%m-%d)  
**Status**: Draft  
**Specification**: \`specs/$CURRENT_BRANCH/spec.md\`

## Technology Stack & Architecture

[TO BE FILLED BY AI AGENT BASED ON USER PREFERENCES AND SPECIFICATION]

## Pipeline Architecture Pattern

[TO BE FILLED BY AI AGENT BASED ON COMPLEXITY ASSESSMENT]

## Data Flow Implementation

[TO BE FILLED BY AI AGENT WITH PHASE-BY-PHASE APPROACH]

## Project Structure

[TO BE FILLED BY AI AGENT WITH GENERATED ARTIFACTS LAYOUT]

## Implementation Gates

[TO BE FILLED BY AI AGENT WITH QUALITY GATES AND CHECKPOINTS]

---

*This implementation plan will be completed by the AI agent using the pipeline-plan-template.md*
EOF

# Create additional directories for implementation artifacts
mkdir -p "$FEATURE_DIR/contracts/inputs"
mkdir -p "$FEATURE_DIR/contracts/outputs" 
mkdir -p "$FEATURE_DIR/contracts/transformations"

# Output JSON result
cat << EOF
{
  "FEATURE_DIR": "$FEATURE_DIR",
  "SPEC_FILE": "$SPEC_FILE",
  "PLAN_FILE": "$PLAN_FILE",
  "CURRENT_BRANCH": "$CURRENT_BRANCH",
  "PIPELINE_NAME": "$PIPELINE_NAME"
}
EOF