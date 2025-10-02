#!/bin/bash
# Create task breakdown from specification and implementation plan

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
TASKS_FILE="$FEATURE_DIR/tasks.md"

# Check if prerequisite files exist
MISSING_FILES=""
if [[ ! -f "$SPEC_FILE" ]]; then
    MISSING_FILES="$MISSING_FILES spec.md"
fi
if [[ ! -f "$PLAN_FILE" ]]; then
    MISSING_FILES="$MISSING_FILES plan.md"
fi

if [[ -n "$MISSING_FILES" ]]; then
    echo "Error: Missing prerequisite files:$MISSING_FILES" >&2
    echo "Please run the following commands in order:" >&2
    if [[ "$MISSING_FILES" == *"spec.md"* ]]; then
        echo "  1. /specify - Create pipeline specification" >&2
    fi
    if [[ "$MISSING_FILES" == *"plan.md"* ]]; then
        echo "  2. /plan - Create implementation plan" >&2
    fi
    exit 1
fi

# Initialize tasks file with basic structure
PIPELINE_NAME=$(basename "$CURRENT_BRANCH" | sed 's/^[0-9]*-//')

cat > "$TASKS_FILE" << EOF
# Task Breakdown: $PIPELINE_NAME

**Feature Branch**: \`$CURRENT_BRANCH\`  
**Created**: $(date +%Y-%m-%d)  
**Status**: Draft  
**Specification**: \`specs/$CURRENT_BRANCH/spec.md\`  
**Implementation Plan**: \`specs/$CURRENT_BRANCH/plan.md\`

## Phase 0: Infrastructure & Setup

[TO BE FILLED BY AI AGENT WITH INFRASTRUCTURE TASKS]

## Phase 1: Data Contracts & Validation

[TO BE FILLED BY AI AGENT WITH CONTRACT AND VALIDATION TASKS]

## Phase 2: Core Pipeline Components

[TO BE FILLED BY AI AGENT WITH COMPONENT DEVELOPMENT TASKS]

## Phase 3: Pipeline Orchestration

[TO BE FILLED BY AI AGENT WITH ORCHESTRATION AND INTEGRATION TASKS]

## Phase 4: Operations & Monitoring

[TO BE FILLED BY AI AGENT WITH MONITORING AND OPERATIONS TASKS]

## Task Summary

[TO BE FILLED BY AI AGENT WITH TASK COUNTS AND EFFORT ESTIMATES]

---

*This task breakdown will be completed by the AI agent based on the specification and implementation plan.*
EOF

# Create generated code directories if they don't exist
mkdir -p "$ROOT_DIR/generated/dags"
mkdir -p "$ROOT_DIR/generated/libraries"
mkdir -p "$ROOT_DIR/generated/contracts"
mkdir -p "$ROOT_DIR/generated/tests"
mkdir -p "$ROOT_DIR/generated/config"

# Output JSON result
cat << EOF
{
  "FEATURE_DIR": "$FEATURE_DIR",
  "SPEC_FILE": "$SPEC_FILE",
  "PLAN_FILE": "$PLAN_FILE",
  "TASKS_FILE": "$TASKS_FILE",
  "CURRENT_BRANCH": "$CURRENT_BRANCH",
  "PIPELINE_NAME": "$PIPELINE_NAME"
}
EOF