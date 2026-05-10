# CXF Preset - Template Documentation

## Overview

This preset contains version-agnostic workflow templates for Apache CXF updates in Open Liberty. The templates use placeholders that are dynamically replaced when the oss-update mode generates workflows for a specific version update.

## Template Placeholders

The following placeholders are used throughout the workflow templates:

- **`{{LIBRARY_NAME}}`** - The library name (e.g., "Apache CXF", "CXF")
- **`{{OLD_VERSION}}`** - The current/source version (e.g., "3.5.5")
- **`{{NEW_VERSION}}`** - The target/destination version (e.g., "3.5.9")
- **`{{COMPONENT_AREA}}`** - Component area description (e.g., "JAX-WS Core & Transport")
- **`{{ARTIFACT_COUNT}}`** - Number of artifacts being updated
- **`{{BUNDLE_COUNT}}`** - Number of bundles being updated

## Workflow Files

### workflow-0-prerequisite-artifactory-upload.md
**Purpose:** Prerequisite workflow for uploading CXF artifacts to IBM Artifactory

**Placeholders Used:**
- `{{LIBRARY_NAME}}` - Library name in titles and descriptions
- `{{OLD_VERSION}}` - Source version in title
- `{{NEW_VERSION}}` - Target version in URLs, titles, and artifact references

**Key Sections:**
- Artifact list with download URLs
- Upload instructions
- Verification steps

### workflow-1-jaxws-core-transport.md
**Purpose:** Update JAX-WS Core & Transport bundles (11 bundles, 3 FAT tests)

**Placeholders Used:**
- `{{LIBRARY_NAME}}` - Library name throughout
- `{{OLD_VERSION}}` - Source version in sed commands and comparisons
- `{{NEW_VERSION}}` - Target version in updates and downloads

**Bundles Covered:**
- cxf-core, cxf-rt-frontend-jaxws, cxf-rt-frontend-simple
- cxf-rt-databinding-jaxb, cxf-rt-bindings-soap, cxf-rt-bindings-xml
- cxf-rt-transports-http, cxf-rt-transports-http-hc
- cxf-rt-wsdl, cxf-tools-common, cxf-tools-validator

### workflow-2-jaxws-security-policy.md
**Purpose:** Update JAX-WS Security & Policy bundles (10 bundles, 15 FAT tests)

**Placeholders Used:**
- `{{LIBRARY_NAME}}` - Library name throughout
- `{{OLD_VERSION}}` - Source version (including .1 suffix for security bundles)
- `{{NEW_VERSION}}` - Target version (including .1 suffix for security bundles)

**Bundles Covered:**
- cxf-rt-ws-policy, cxf-rt-ws-addr, cxf-rt-management
- cxf-rt-features-logging, cxf-rt-ws-mex
- Security bundles with .1 suffix

### workflow-3-jaxrs-core-client.md
**Purpose:** Update JAX-RS Core & Client bundles (4 bundles, 3 FAT tests)

**Placeholders Used:**
- `{{LIBRARY_NAME}}` - Library name throughout
- `{{OLD_VERSION}}` - Source version
- `{{NEW_VERSION}}` - Target version

**Bundles Covered:**
- cxf-rt-frontend-jaxrs, cxf-rt-rs-client
- cxf-rt-rs-sse, cxf-rt-rs-json-basic

### workflow-4-jaxrs-mp-restclient.md
**Purpose:** Update JAX-RS MicroProfile REST Client bundles (4 bundles, 7 FAT tests)

**Placeholders Used:**
- `{{LIBRARY_NAME}}` - Library name throughout
- `{{OLD_VERSION}}` - Source version
- `{{NEW_VERSION}}` - Target version

**Bundles Covered:**
- cxf-rt-rs-mp-client, cxf-rt-rs-json-basic
- MicroProfile REST Client integration bundles

## Usage

When the oss-update mode is activated with a CXF update request, it:

1. **Detects the preset** - Recognizes "CXF" in the user's request
2. **Loads preset.yaml** - Reads configuration from `.bob/oss-presets/cxf/preset.yaml`
3. **Reads workflow templates** - Loads all workflow-*.md files
4. **Replaces placeholders** - Substitutes actual values for placeholders:
   - `{{LIBRARY_NAME}}` → "Apache CXF" or "CXF"
   - `{{OLD_VERSION}}` → Current version from Maven files or user input
   - `{{NEW_VERSION}}` → Target version from user input
5. **Presents workflows** - Shows parameterized workflows to user
6. **Executes selected workflow** - Runs the chosen workflow with actual values

## Example Transformation

### Template (workflow-1-jaxws-core-transport.md):
```markdown
# {{LIBRARY_NAME}} {{OLD_VERSION}} → {{NEW_VERSION}} Update Workflow
## Developer 1: JAX-WS Core & Transport

You are responsible for updating the core JAX-WS and transport {{LIBRARY_NAME}} 
bundles from version {{OLD_VERSION}} to {{NEW_VERSION}}.
```

### Generated for 3.5.5 → 3.6.0 update:
```markdown
# Apache CXF 3.5.5 → 3.6.0 Update Workflow
## Developer 1: JAX-WS Core & Transport

You are responsible for updating the core JAX-WS and transport Apache CXF 
bundles from version 3.5.5 to 3.6.0.
```

## Maintaining Templates

### Adding New Placeholders
If you need to add new placeholders:

1. Choose a descriptive name in UPPER_SNAKE_CASE
2. Wrap in double curly braces: `{{NEW_PLACEHOLDER}}`
3. Update this README with the new placeholder
4. Update preset.yaml if the placeholder needs configuration
5. Update the oss-update mode to handle the new placeholder

### Updating Workflows
When updating workflow templates:

1. **Preserve placeholders** - Don't replace placeholders with actual values
2. **Test with multiple versions** - Ensure templates work for different version updates
3. **Keep bundle lists current** - Update bundle names if they change
4. **Maintain consistency** - Use the same placeholder format across all workflows

### Version-Specific Content
Some content may need to remain version-specific:

- **Bundle names** - These are tied to Liberty's versioning scheme (e.g., `.3.2`, `.3.4.1`)
- **Liberty paths** - Workspace-specific paths should remain as-is
- **License information** - "Apache License 2.0" is the actual license name, not a placeholder

## Benefits of Template System

1. **Reusability** - Same templates work for any CXF version update
2. **Maintainability** - Update once, applies to all future updates
3. **Consistency** - Ensures uniform workflow structure across versions
4. **Efficiency** - No need to create new workflows for each version
5. **Scalability** - Easy to add new workflows or modify existing ones

## Related Files

- **preset.yaml** - Preset configuration with version mappings
- **../skills/oss-update/** - Reusable skill documents referenced by workflows
- **../../custom_modes.yaml** - Mode configuration that loads this preset