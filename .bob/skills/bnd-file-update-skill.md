---
name: bnd-oss-artifact-updater
description: Update version properties in bnd.bnd and bnd.overrides files during OSS dependency updates. Use this skill whenever you need to update version properties in Open Liberty bundle files, especially when updating Apache CXF, RESTEasy, JAXB, Jackson, Jersey, or any other OSS library version. This skill handles both bnd.bnd and bnd.overrides files, ensuring proper precedence rules are followed. Always use this skill when version updates are required for dependencies in bnd files, bnd file modifications, or OSS dependency version changes.
---

# BND File Update Skill

## Purpose

Standardized procedure for updating version properties in bnd.bnd and bnd.overrides files during OSS dependency updates in Open Liberty.

## Inputs

### Required Inputs
- **Bundle Path**: Path to the bundle directory containing bnd.bnd file
  - Example: `dev/com.ibm.ws.org.apache.cxf.cxf.core.3.2`
- **Version Property Name**: Name of the version property to update
  - Example: `cxfVersion`, `resteasyVersion`, `jaxbVersion`
- **Old Version**: Current version value
  - Example: `3.5.5`, `6.2.9.Final`, `4.0.5`
- **New Version**: Target version value
  - Example: `3.5.9`, `7.0.2.Final`, `4.0.7`

### Optional Inputs
- **bnd.overrides Check**: Whether to check for and update bnd.overrides file
  - Default: `true` (always check)

## Outputs

**Artifact Location:** No artifacts generated (direct file modifications)

**Modified Files:**
- `{bundle-path}/bnd.bnd` - Updated version property
- `{bundle-path}/bnd.overrides` - Updated version property (if file exists)

**Verification:**
- Git diff showing version property changes
- Confirmation that bnd.overrides was checked and updated if present

## Steps

```
<Steps>
<Step>
Locate and Read bnd.bnd File:
- Navigate to bundle directory
- Read bnd.bnd file to identify current version property
- Verify version property exists and matches expected old version
- Example property format: `cxfVersion=3.5.5`
</Step>

<Step>
Update Version Property in bnd.bnd:
- Use sed or apply_diff to update version property
- Pattern: `{propertyName}={oldVersion}` → `{propertyName}={newVersion}`
- macOS sed command:
    ```bash
    sed -i '' 's/cxfVersion=3.5.5/cxfVersion=3.5.9/' bnd.bnd
    ```
- Linux sed command:
    ```bash
    sed -i 's/cxfVersion=3.5.5/cxfVersion=3.5.9/' bnd.bnd
    ```
- Verify update with git diff
</Step>

<Step>
Check for bnd.overrides File:
- Check if bnd.overrides exists in same directory as bnd.bnd
- **CRITICAL**: bnd.overrides ALWAYS takes precedence over bnd.bnd at build time
- If bnd.overrides exists, MUST update version there too
- If bnd.overrides doesn't exist, skip to verification step
</Step>

<Step>
Update Version Property in bnd.overrides (if exists):
- Use same sed pattern as bnd.bnd update
- Update same version property with same old→new version change
- Example:
    ```bash
    if [ -f "bnd.overrides" ]; then
      sed -i '' 's/cxfVersion=3.5.5/cxfVersion=3.5.9/' bnd.overrides
    fi
    ```
- Verify update with git diff
</Step>

<Step>
Verify All Changes:
- Review git diff for bnd.bnd
- Review git diff for bnd.overrides (if it exists)
- Confirm version property updated correctly in all files
- Confirm no unintended changes were made
- Report files modified and changes made
</Step>
</Steps>
```

## Notes

### Version Property Patterns

Common version property names in Open Liberty bundles:
- `cxfVersion` - Apache CXF
- `resteasyVersion` - RESTEasy  
- `jaxbVersion` - Glassfish JAXB
- `jacksonVersion` - Jackson
- `jerseyVersion` - Jersey

### Import-Package Version Ranges

When updating Import-Package declarations, use these version range patterns:
- `[3.5,4)` - Include 3.5.x, exclude 4.0 (major version compatibility)
- `[3.5.5,3.5.9]` - Specific range (exact versions)
- `[3.5,3.6)` - Minor version range

Example Import-Package:
```properties
Import-Package: \
  org.apache.cxf.*;version="[3.5,4)", \
  javax.xml.ws.*;version="[2.2,3)", \
  *
```

### Export-Package Version Format

Export-Package uses exact versions, not ranges:
```properties
Export-Package: \
  org.apache.cxf.core;version=3.5.9, \
  org.apache.cxf.transport.*;version=3.5.9
```

### Liberty Buildpath Dependencies

**Correct Format** (Liberty bundle reference):
```properties
-buildpath: \
  com.ibm.ws.org.apache.cxf.cxf.core.3.2;version=latest, \
  com.ibm.ws.logging;version=latest
```

**Incorrect Format** (Maven coordinates - don't use):
```properties
# WRONG - Don't use Maven coordinates in buildpath
-buildpath: \
  org.apache.cxf:cxf-core:3.5.9
```

### bnd.overrides Precedence Rule

**CRITICAL**: bnd.overrides ALWAYS takes precedence over bnd.bnd at build time.

Update process:
1. Update version in bnd.bnd
2. Check if bnd.overrides exists
3. If bnd.overrides exists, update version there too
4. bnd.overrides values will be used at build time

This ensures the build uses the correct version even if bnd.bnd has a different value.