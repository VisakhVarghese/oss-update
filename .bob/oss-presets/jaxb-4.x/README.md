# JAXB 4.x Preset - Template Documentation

## Overview

This preset contains version-agnostic workflow templates for Glassfish JAXB 4.x updates in Open Liberty. The templates use placeholders that are dynamically replaced when the oss-update mode generates workflows for a specific version update.

**IMPORTANT:** This preset is specifically for JAXB 4.x (Jakarta EE 10+) and should NOT be used for JAXB 3.x (Jakarta EE 9) or JAXB 2.x (Java EE 8).

## Version Scope

- **JAXB 4.x**: Jakarta EE 10+ (`jakarta.xml.bind` namespace)
- **Version Pattern**: `4.0.x` (e.g., 4.0.1, 4.0.7, 4.0.8)
- **NOT for**: JAXB 3.x or JAXB 2.x (different namespaces and APIs)

## Template Placeholders

The following placeholders are used throughout the workflow templates:

- **`{{LIBRARY_NAME}}`** - The library name (e.g., "Glassfish JAXB", "JAXB")
- **`{{OLD_VERSION}}`** - The current/source version (e.g., "4.0.1")
- **`{{NEW_VERSION}}`** - The target/destination version (e.g., "4.0.7")

## Workflow Files

### workflow-1-jaxb-4.0-tools.md
**Purpose:** Update JAXB 4.0 Tools Bundle (1 bundle, 1 FAT test)

**Placeholders Used:**
- `{{LIBRARY_NAME}}` - Library name throughout
- `{{OLD_VERSION}}` - Source version in Maven coordinates and bnd.bnd
- `{{NEW_VERSION}}` - Target version in updates and release notes

**Bundle Covered:**
- `io.openliberty.xmlBinding.4.0.internal.tools`

**Maven Artifacts (7):**
- `org.glassfish.jaxb:jaxb-core`
- `org.glassfish.jaxb:jaxb-runtime`
- `org.glassfish.jaxb:jaxb-xjc`
- `org.glassfish.jaxb:jaxb-jxc`
- `org.glassfish.jaxb:txw2`
- `org.glassfish.jaxb:codemodel`
- `org.glassfish.jaxb:xsom`

**FAT Test:**
- `io.openliberty.xmlBinding.4.0.internal_fat`

**Key Steps:**
1. Research release notes
2. Update Maven coordinates (7 artifacts)
3. Update bundle version property (single property cascades to 11+ references)
4. Check for Liberty overlays (typically minimal or none)
5. Compile bundle
6. Run FAT tests (~17 tests)
7. Debug failures (if any)
8. Create AGENTS.md compliant commit
9. Generate PR description
10. Push and create PR

## Usage

When the oss-update mode is activated with a JAXB 4.x update request, it:

1. **Detects the preset** - Recognizes "JAXB 4.x" or "Glassfish JAXB 4.0" in the user's request
2. **Validates version** - Ensures version matches 4.0.x pattern (not 3.x or 2.x)
3. **Loads preset.yaml** - Reads configuration from `.bob/oss-presets/jaxb-4.x/preset.yaml`
4. **Reads workflow template** - Loads workflow-1-jaxb-4.0-tools.md
5. **Replaces placeholders** - Substitutes actual values:
   - `{{LIBRARY_NAME}}` → "Glassfish JAXB" or "JAXB"
   - `{{OLD_VERSION}}` → Current version from Maven files or user input
   - `{{NEW_VERSION}}` → Target version from user input
6. **Presents workflow** - Shows parameterized workflow to user
7. **Executes workflow** - Runs the workflow with actual values

## Example Transformation

### Template (workflow-1-jaxb-4.0-tools.md):
```markdown
# {{LIBRARY_NAME}} {{OLD_VERSION}} → {{NEW_VERSION}} Update Workflow
## JAXB 4.0 Tools Bundle Update

You are responsible for updating the {{LIBRARY_NAME}} bundle from version 
{{OLD_VERSION}} to {{NEW_VERSION}}.
```

### Generated for 4.0.1 → 4.0.7 update:
```markdown
# Glassfish JAXB 4.0.1 → 4.0.7 Update Workflow
## JAXB 4.0 Tools Bundle Update

You are responsible for updating the Glassfish JAXB bundle from version 
4.0.1 to 4.0.7.
```

## Key Differences from CXF Preset

### Simpler Structure
- **Single workflow** vs. CXF's 4 workflows
- **1 bundle** vs. CXF's 29 bundles
- **1 FAT test** vs. CXF's 28 FAT tests
- **No overlays** (typically) vs. CXF's extensive overlays

### Faster Updates
- **3-3.5 days** vs. CXF's 9-10 days per workflow
- **Minimal merge conflicts** vs. CXF's complex overlay merging
- **Single property change** cascades to all references

### Version Specificity
- **4.0.x only** - Strict version pattern matching
- **Namespace aware** - jakarta.xml.bind (not javax.xml.bind)
- **Jakarta EE 10+** - Not compatible with earlier Jakarta EE versions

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
3. **Keep artifact lists current** - Update if Maven artifacts change
4. **Maintain version specificity** - Ensure 4.x-only patterns remain
5. **Document known issues** - Add notes about regressions or breaking changes

### Version-Specific Content
Some content may need to remain version-specific:

- **Bundle names** - Tied to Liberty's versioning (e.g., `4.0.internal.tools`)
- **Liberty paths** - Workspace-specific paths should remain as-is
- **Maven group** - `org.glassfish.jaxb` is the actual group ID
- **Namespace** - `jakarta.xml.bind` is the actual namespace for 4.x

## Benefits of Template System

1. **Reusability** - Same templates work for any JAXB 4.x version update
2. **Maintainability** - Update once, applies to all future 4.x updates
3. **Consistency** - Ensures uniform workflow structure across versions
4. **Efficiency** - No need to create new workflows for each version
5. **Safety** - Version pattern prevents accidental use for 3.x or 2.x
6. **Simplicity** - Single workflow vs. multiple complex workflows

## Common JAXB 4.x Update Scenarios

### Scenario 1: Patch Release (e.g., 4.0.5 → 4.0.6)
- **Typical changes**: Bug fixes, minor improvements
- **Overlay impact**: Usually none
- **Test impact**: Minimal, all tests should pass
- **Timeline**: 2-3 days

### Scenario 2: Minor Release with Features (e.g., 4.0.1 → 4.0.7)
- **Typical changes**: Performance improvements, new features, bug fixes
- **Overlay impact**: Rare, check for API changes
- **Test impact**: May need test updates for new features
- **Timeline**: 3-4 days

### Scenario 3: Release with Known Regression (e.g., 4.0.7 with UTF8XmlOutput issue)
- **Typical changes**: Mix of improvements and regressions
- **Overlay impact**: May need workarounds
- **Test impact**: Monitor for regression-related failures
- **Timeline**: 3-5 days (includes regression analysis)

## Known Issues to Monitor

### UTF8XmlOutput Regression
- **Affected versions**: 4.0.7 (fixed in 4.0.8)
- **Impact**: Performance optimization introduced regression
- **Mitigation**: Test thoroughly, document in PR
- **Reference**: GitHub issue in JAXB-RI repository

### GroupId Migration
- **Affected versions**: 4.0.7+
- **Change**: `com.sun.xml.bind.mvn` → `org.glassfish.jaxb`
- **Impact**: Maven coordinates changed
- **Mitigation**: Update all references in Maven files

### Module Name Changes
- **Affected versions**: 4.0.4+
- **Change**: TXW module names changed
- **Impact**: Direct TXW users affected
- **Mitigation**: Liberty typically unaffected (uses JARs)

## Related Files

- **preset.yaml** - Preset configuration with version mappings
- **../skills/** - Reusable skill documents referenced by workflows
- **../../custom_modes.yaml** - Mode configuration that loads this preset

## Support and Questions

For questions about this preset:
1. Review this README and preset.yaml
2. Check JAXB-RI release notes on GitHub
3. Consult Liberty team documentation
4. Ask in Liberty Slack channels

## Version History

- **v1.0** (2026-04-29) - Initial preset creation based on 4.0.1 → 4.0.7 update
  - Single workflow for JAXB 4.0 tools bundle
  - 7 Maven artifacts
  - 1 bundle, 1 FAT test
  - Version pattern: 4.0.x only