# 🔄 OSS Update Executor Mode

Automated OSS dependency update orchestrator for Open Liberty projects. Transforms tedious manual updates into streamlined, repeatable workflows.

## Overview

The OSS Update mode automates the complete lifecycle of updating third-party dependencies in Open Liberty:
- Maven coordinate verification and updates
- Bundle identification and version property updates
- Liberty overlay preservation and merging
- Compilation error resolution
- FAT test execution and validation
- PR preparation with AGENTS.md compliance

## Applicability

**Supports all OSS libraries in Open Liberty**, including:
- Apache CXF (JAX-WS, JAX-RS)
- RESTEasy
- Glassfish JAXB
- Any Maven-based dependency

Works in two modes:
1. **Preset-based**: Fast-path updates using pre-configured workflows (CXF, JAXB included)
2. **Discovery-based**: Dynamic workflow generation for new libraries

## Key Features

### Preset Function

Presets eliminate repetitive setup by storing reusable workflow templates:

```
.bob/oss-presets/
├── cxf/
│   ├── preset.yaml              # Configuration
│   ├── workflow-0-prerequisite.md
│   ├── workflow-1-jaxws-core.md
│   └── workflow-2-jaxws-security.md
└── jaxb/
    ├── preset.yaml
    └── workflow-1-tools.md
```

**Benefits**:
- **Time savings**: JAXB update reduced from 6-8 hours to 10 minutes
- **Consistency**: Same workflow structure across updates
- **Reusability**: Templates adapt to new versions automatically
- **Maintainability**: Centralized workflow definitions

### Skill-Based Execution

Mode references standardized procedures from [`.bob/skills/`](team14/.bob/skills/):

| Skill | Purpose | Used In |
|-------|---------|---------|
| [`bnd-file-update-skill.md`](team14/.bob/skills/bnd-file-update-skill.md) | Update bnd.bnd/bnd.overrides | Steps 3, 6.5 |
| [`overlay-merge-skill.md`](team14/.bob/skills/overlay-merge-skill.md) | Preserve Liberty modifications | Step 5 |
| [`compilation-error-resolution-skill.md`](team14/.bob/skills/compilation-error-resolution-skill.md) | Fix build errors | Step 6.5 |
| [`git-commit-format-skill.md`](team14/.bob/skills/git-commit-format-skill.md) | AGENTS.md compliance | Step 9 |
| [`copyright-update-skill.md`](team14/.bob/skills/copyright-update-skill.md) | Update copyright years | Step 9 |
| [`fat-test-script-template.sh`](team14/.bob/skills/fat-test-script-template.sh) | Execute FAT tests | Step 7 |

**Token efficiency**: Skills reduce instruction text by ~40% while ensuring consistency.

## Usage

### With Preset

```bash
/mode oss-update
Update CXF to 3.6.0
```

Mode automatically:
- Loads CXF preset configuration
- Presents 4 execution workflows
- Orchestrates subagents for each step
- References appropriate skills

### Without Preset

```bash
/mode oss-update
Update RESTEasy to 7.0.2.Final
```

Mode dynamically:
- Discovers Maven artifacts
- Identifies affected bundles
- Generates workflows by functional area
- Offers to save as preset after success

### Resume from Partial Progress

```bash
/mode oss-update
Resume CXF workflow-3 from Step 7
```

Mode detects existing updates and offers resume options.

## Workflow Structure

### Standard Update Process

1. **Step 0**: Maven coordinate verification
2. **Step 1**: Bundle identification & coordinate updates
3. **Step 2**: Research target version changes
4. **Step 3**: Update version properties
5. **Step 4**: Download and compare source (per bundle)
6. **Step 5**: Merge Liberty overlays (per bundle)
7. **Step 6**: Verify changes against integration branch
8. **Step 6.5**: Compile bundles (per bundle)
9. **Step 7**: Run FAT tests
10. **Step 8**: Fix test failures
11. **Step 9**: PR preparation

### Orchestration Pattern

- **Orchestrator**: Breaks down steps, spawns subagents, maintains state
- **Subagents**: Execute focused tasks using skill references
- **Skills**: Provide standardized procedures for common operations

## Performance

| Update Type | Without Bob | With Preset | Without Preset |
|-------------|-------------|-------------|----------------|
| JAXB 4.0.x | 6-8 hours | 10 minutes | 15 minutes |
| CXF 3.x (11 bundles) | 2-3 days | 50 minutes | 90 minutes |

## Documentation

- [Mode Definition](team14/.bob/custom_modes.yaml) - Complete mode configuration
- [Interaction Diagrams](team14/OSS-Update-Mode-Interaction-Diagrams.md) - Visual workflow flows
- [JAXB Flow Example](team14/OSS-Update-JAXB-Flow-Diagram.md) - Detailed update walkthrough
- [CXF Preset](team14/.bob/oss-presets/cxf/) - Multi-workflow preset example
- [JAXB Preset](team14/.bob/oss-presets/jaxb-4.x/) - Single-workflow preset example

## Getting Started

1. Activate mode: `/mode oss-update`
2. Specify update: `Update [LIBRARY] to [VERSION]`
3. Review workflow plan
4. Select workflow to execute
5. Monitor subagent progress
6. Review and push changes

For preset creation or custom workflows, see [mode configuration](team14/.bob/custom_modes.yaml).
