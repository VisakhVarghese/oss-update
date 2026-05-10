# JAXB 4.x Preset Usage Guide

## Quick Start

To use this preset for updating Glassfish JAXB 4.x in Open Liberty:

### 1. Activate OSS Update Mode

```
Update Glassfish JAXB 4.x to version 4.0.8
```

or

```
Update JAXB from 4.0.5 to 4.0.9
```

### 2. Mode Detection

The oss-update mode will:
- Detect "JAXB" or "Glassfish JAXB" in your request
- Validate version matches 4.0.x pattern (NOT 3.x or 2.x)
- Load the JAXB 4.x preset automatically
- Present the workflow with actual version numbers

### 3. Follow the Workflow

The mode will guide you through:
1. Research release notes
2. Update Maven coordinates (7 artifacts)
3. Update bundle version property
4. Check for overlays
5. Compile bundle
6. Run FAT tests
7. Create commit
8. Generate PR description

## Example Usage Scenarios

### Scenario 1: Simple Version Update

**User Request:**
```
Update Glassfish JAXB to 4.0.8
```

**Mode Response:**
- Detects JAXB 4.x preset
- Determines current version from Maven files (e.g., 4.0.7)
- Presents workflow: "Glassfish JAXB 4.0.7 → 4.0.8 Update Workflow"
- Executes 10-step workflow

### Scenario 2: Explicit Version Range

**User Request:**
```
Update JAXB from 4.0.5 to 4.0.9
```

**Mode Response:**
- Detects JAXB 4.x preset
- Uses specified versions: 4.0.5 → 4.0.9
- Presents workflow with actual versions
- Executes workflow

### Scenario 3: Invalid Version (Rejected)

**User Request:**
```
Update JAXB to 3.0.5
```

**Mode Response:**
- Detects JAXB but version 3.0.5 doesn't match 4.0.x pattern
- Rejects preset usage
- Falls back to discovery mode or asks for clarification
- Prevents accidental use of 4.x preset for 3.x updates

## Preset Files

### preset.yaml
Configuration file defining:
- Library name and Maven group
- Version pattern (4.0.x only)
- Bundle patterns
- Maven artifacts (7 total)
- Workflow reference

### workflow-1-jaxb-4.0-tools.md
Template workflow with placeholders:
- `{{LIBRARY_NAME}}` - Replaced with "Glassfish JAXB"
- `{{OLD_VERSION}}` - Replaced with source version
- `{{NEW_VERSION}}` - Replaced with target version

### README.md
Documentation explaining:
- Template system
- Placeholder usage
- Workflow structure
- Maintenance guidelines

### USAGE.md (this file)
Quick start guide for using the preset

## Key Features

### Version Safety
- **Pattern matching**: Only accepts 4.0.x versions
- **Namespace aware**: jakarta.xml.bind (not javax.xml.bind)
- **Prevents confusion**: Won't accidentally use for JAXB 3.x or 2.x

### Efficiency
- **Single workflow**: One streamlined process
- **Fast updates**: 3-3.5 days vs. 9-10 days for complex libraries
- **Minimal overlays**: Typically no merge conflicts

### Automation
- **Auto-detection**: Recognizes JAXB in user requests
- **Version discovery**: Finds current version from Maven files
- **Template rendering**: Replaces placeholders with actual values

## Workflow Steps Summary

| Step | Task | Duration | Output |
|------|------|----------|--------|
| 1 | Research release notes | 0.5 days | Analysis document |
| 2 | Update Maven coordinates | 0.25 days | 7 artifacts updated |
| 3 | Update bundle property | 0.25 days | bnd.bnd updated |
| 4 | Check for overlays | 0.5 days | Overlay analysis |
| 5 | Compile bundle | 0.5 days | Build success |
| 6 | Run FAT tests | 0.5 days | Test results |
| 7 | Debug failures | 0.5-1 day | All tests passing |
| 8 | Create commit | 0.25 days | AGENTS.md compliant |
| 9 | Generate PR description | 0.25 days | Comprehensive PR |
| 10 | Push and create PR | 0.25 days | PR ready for review |

**Total: 3-3.5 days**

## Files Modified

### Maven Coordinates
- `dev/cnf/oss_dependencies.maven` - 7 artifact versions updated

### Bundle Configuration
- `dev/io.openliberty.xmlBinding.4.0.internal.tools/bnd.bnd` - jaxb-version property

### Documentation (Created)
- `tmp/jaxb-{version}-analysis.md` - Release notes analysis
- `tmp/jaxb-{version}-overlay-analysis.md` - Overlay assessment (if needed)
- `tmp/pr-description.md` - PR description

## Testing

### Compilation
```bash
./gradlew io.openliberty.xmlBinding.4.0.internal.tools:build
```

### FAT Tests
```bash
./gradlew io.openliberty.xmlBinding.4.0.internal_fat:buildandrun
```

**Expected Results:**
- ~17 tests
- 100% pass rate
- ~25-30 seconds duration

## Common Issues

### Issue 1: Version Pattern Mismatch
**Problem:** Trying to use preset for JAXB 3.x or 2.x
**Solution:** Use discovery mode or create separate presets for those versions

### Issue 2: Maven Artifacts Not Found
**Problem:** New version not in Maven Central yet
**Solution:** Wait for release or use snapshot versions (not recommended)

### Issue 3: Test Failures
**Problem:** FAT tests fail after update
**Solution:** 
1. Check release notes for breaking changes
2. Review test logs for specific errors
3. Check for known regressions
4. Update test expectations if needed

### Issue 4: Compilation Errors
**Problem:** Bundle doesn't compile
**Solution:**
1. Check for API changes in release notes
2. Update imports if needed
3. Verify buildpath in bnd.bnd
4. Check for deprecated API usage

## Best Practices

### Before Starting
1. ✅ Review JAXB release notes on GitHub
2. ✅ Check for known regressions
3. ✅ Ensure Java 17 or 21 SDK available
4. ✅ Verify current version in Maven files

### During Update
1. ✅ Follow workflow steps sequentially
2. ✅ Document any issues encountered
3. ✅ Test thoroughly before committing
4. ✅ Create comprehensive PR description

### After Update
1. ✅ Monitor CI/CD pipeline
2. ✅ Watch for test failures in other areas
3. ✅ Update documentation if needed
4. ✅ Notify team of any breaking changes

## Support

### Resources
- **JAXB-RI GitHub**: https://github.com/eclipse-ee4j/jaxb-ri
- **Release Notes**: https://github.com/eclipse-ee4j/jaxb-ri/releases
- **Liberty Docs**: Internal documentation
- **Slack Channels**: Liberty team channels

### Getting Help
1. Review this USAGE.md and README.md
2. Check JAXB-RI release notes
3. Search Liberty Slack channels
4. Ask team members
5. Escalate to team lead if blocked

## Version History

- **v1.0** (2026-04-29) - Initial preset creation
  - Based on 4.0.1 → 4.0.7 update experience
  - Single workflow for JAXB 4.0 tools bundle
  - Version pattern: 4.0.x only