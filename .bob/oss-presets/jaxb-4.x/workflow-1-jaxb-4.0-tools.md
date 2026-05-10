# {{LIBRARY_NAME}} {{OLD_VERSION}} → {{NEW_VERSION}} Update Workflow
## JAXB 4.0 Tools Bundle Update

### Prerequisites

**IMPORTANT:** Ensure you have:
- Java 17 or Java 21 SDK installed
- `JAVA_HOME` environment variable set
- Access to {{LIBRARY_NAME}} {{NEW_VERSION}} release notes

---

### Your Assignment

You are responsible for updating the {{LIBRARY_NAME}} bundle from version {{OLD_VERSION}} to {{NEW_VERSION}}.

**{{LIBRARY_NAME}} Bundle (1):**
- `io.openliberty.xmlBinding.4.0.internal.tools`

**FAT Tests (1):**
- `io.openliberty.xmlBinding.4.0.internal_fat`

**Maven Artifacts (7):**
- `org.glassfish.jaxb:jaxb-core`
- `org.glassfish.jaxb:jaxb-runtime`
- `org.glassfish.jaxb:jaxb-xjc`
- `org.glassfish.jaxb:jaxb-jxc`
- `org.glassfish.jaxb:txw2`
- `org.glassfish.jaxb:codemodel`
- `org.glassfish.jaxb:xsom`

---

## Step 1: Research {{LIBRARY_NAME}} {{NEW_VERSION}} Release

**Objective:** Review {{LIBRARY_NAME}} {{NEW_VERSION}} release notes and identify changes.

### Actions:

```bash
# Review {{LIBRARY_NAME}} release notes on GitHub
open https://github.com/eclipse-ee4j/jaxb-ri/releases/tag/{{NEW_VERSION}}

# Check for breaking changes
curl -s https://api.github.com/repos/eclipse-ee4j/jaxb-ri/releases | \
  jq '.[] | select(.tag_name | startswith("4.0")) | {tag_name, name, body}' | less
```

### Key Areas to Review:
- **Performance Changes**: ClassFactory, Unmarshaller, UTF8XmlOutput optimizations
- **Bug Fixes**: NPE fixes, length calculations, plural generation
- **OSGi Changes**: META-INF/services handling, ClassNotFoundException fixes
- **XJC Improvements**: Timestamp prolog, default methods, javadoc generation
- **Known Regressions**: UTF8XmlOutput issues (check if fixed in target version)
- **Breaking Changes**: API changes, deprecated methods, module name changes

### Deliverable:
Create document: `tmp/jaxb-{{NEW_VERSION}}-analysis.md` containing:
- Summary of changes in {{LIBRARY_NAME}} {{NEW_VERSION}}
- Breaking changes affecting Liberty
- Known regressions or issues
- Performance improvements
- Security updates

---

## Step 2: Update Maven Coordinates

**Objective:** Update {{LIBRARY_NAME}} version in Maven dependency file.

### Actions:

```bash
# Navigate to Liberty dev directory
cd dev

# Update all 7 JAXB artifacts in oss_dependencies.maven
# Change from {{OLD_VERSION}} to {{NEW_VERSION}}
vi cnf/oss_dependencies.maven

# Search for org.glassfish.jaxb and update versions:
# - org.glassfish.jaxb:jaxb-core:{{OLD_VERSION}} → {{NEW_VERSION}}
# - org.glassfish.jaxb:jaxb-runtime:{{OLD_VERSION}} → {{NEW_VERSION}}
# - org.glassfish.jaxb:jaxb-xjc:{{OLD_VERSION}} → {{NEW_VERSION}}
# - org.glassfish.jaxb:jaxb-jxc:{{OLD_VERSION}} → {{NEW_VERSION}}
# - org.glassfish.jaxb:txw2:{{OLD_VERSION}} → {{NEW_VERSION}}
# - org.glassfish.jaxb:codemodel:{{OLD_VERSION}} → {{NEW_VERSION}}
# - org.glassfish.jaxb:xsom:{{OLD_VERSION}} → {{NEW_VERSION}}
```

### Verification:

```bash
# Verify all 7 artifacts updated
grep "org.glassfish.jaxb" cnf/oss_dependencies.maven | grep "{{NEW_VERSION}}"

# Should show 7 lines with {{NEW_VERSION}}
```

### Deliverable:
- `dev/cnf/oss_dependencies.maven` updated with {{NEW_VERSION}}
- Verify changes with `git diff cnf/oss_dependencies.maven`

---

## Step 3: Update Bundle Version Property

**Objective:** Update jaxb-version property in bundle bnd.bnd file.

### Actions:

```bash
# Update jaxb-version property in bundle bnd.bnd
vi io.openliberty.xmlBinding.4.0.internal.tools/bnd.bnd

# Find line with jaxb-version property (typically around line 23)
# Change: jaxb-version={{OLD_VERSION}}
# To:     jaxb-version={{NEW_VERSION}}
```

### Key Property:
The `jaxb-version` property is used throughout the bnd.bnd file in:
- `Include-Resource` section (lines ~82-86) - JAR file references
- `-buildpath` section (lines ~109-114) - Compile-time dependencies

**One property change updates all 11+ references automatically.**

### Verification:

```bash
# Verify property updated
grep "jaxb-version" io.openliberty.xmlBinding.4.0.internal.tools/bnd.bnd

# Should show: jaxb-version={{NEW_VERSION}}
```

### Deliverable:
- `io.openliberty.xmlBinding.4.0.internal.tools/bnd.bnd` updated
- Single property change cascades to all JAR references

---

## Step 4: Check for Liberty Overlays

**Objective:** Identify any Liberty-specific modifications in bundle source files.

### Actions:

```bash
# Search for Liberty Change markers in bundle source
cd io.openliberty.xmlBinding.4.0.internal.tools
grep -r "Liberty Change" src/ || echo "No Liberty Change markers found"

# Check for IBM copyright headers (may indicate overlays)
grep -r "Copyright (c) [0-9]* IBM Corporation" src/ | head -5

# List all source files
find src/ -name "*.java" | wc -l
```

### Overlay Analysis:
If overlay files are found:
1. **Document each overlay file** - Note file path and purpose
2. **Check for explicit markers** - Look for `// Liberty Change` comments
3. **Assess modification type**:
   - Complete file copy (no merge needed)
   - Modified file (merge required)
   - Liberty-specific file (keep as-is)

### Common Overlay Scenarios:
- **No overlays**: Bundle uses JARs directly, no source modifications
- **Complete file copies**: IBM copyright but no "Liberty Change" markers
- **Modified overlays**: Explicit "Liberty Change" markers present

### Deliverable:
Create document: `tmp/jaxb-{{NEW_VERSION}}-overlay-analysis.md` containing:
- List of overlay files (if any)
- Assessment of each file (copy vs. modification)
- Merge requirements (if any)

---

## Step 5: Compile Bundle

**Objective:** Build the updated bundle and verify compilation.

### Actions:

```bash
# Initialize Gradle if needed
./gradlew cnf:initialize

# Build the JAXB tools bundle
./gradlew io.openliberty.xmlBinding.4.0.internal.tools:build
```

### Common Compilation Issues:
- **Missing imports**: Add to bnd.bnd Import-Package
- **Deprecated API usage**: Update to new APIs per release notes
- **Type mismatches**: Check API signature changes in {{NEW_VERSION}}
- **Missing dependencies**: Verify buildpath in bnd.bnd

### Debugging Compilation Errors:

```bash
# View detailed build output
./gradlew io.openliberty.xmlBinding.4.0.internal.tools:build --info

# Check for specific error patterns
./gradlew io.openliberty.xmlBinding.4.0.internal.tools:build 2>&1 | grep -i "error"

# Clean and rebuild if needed
./gradlew io.openliberty.xmlBinding.4.0.internal.tools:clean
./gradlew io.openliberty.xmlBinding.4.0.internal.tools:build
```

### Deliverable:
- Bundle compiles successfully with no errors
- No new compiler warnings introduced
- Build output shows: `BUILD SUCCESSFUL`

---

## Step 6: Run FAT Tests

**Objective:** Execute functional acceptance tests to verify JAXB functionality.

### Actions:

```bash
# Run JAXB 4.0 FAT tests
./gradlew io.openliberty.xmlBinding.4.0.internal_fat:buildandrun
```

### Test Execution Details:
- Tests run in isolated Liberty servers
- Validates JAXB marshalling/unmarshalling
- Tests servlet-6.0, servlet-6.1, xmlbinding-4.0 features
- Typical test count: ~17 tests
- Expected duration: ~25-30 seconds

### Test Results Location:

```bash
# XML results
ls build/io.openliberty.xmlBinding.4.0.internal_fat/build/libs/autoFVT/results/junit/*.xml

# HTML report
open build/io.openliberty.xmlBinding.4.0.internal_fat/build/libs/autoFVT/results/junit.html/index.html
```

### Monitoring for Known Issues:
Based on release notes analysis, watch for:
- **UTF8XmlOutput issues**: Check for encoding errors
- **Performance regressions**: Note any significant slowdowns
- **Marshalling failures**: Verify XML generation
- **Unmarshalling failures**: Verify XML parsing

### Deliverable:
- Test execution logs
- Test results summary (pass/fail counts)
- List of any failing tests with error details

---

## Step 7: Debug Test Failures (If Any)

**Objective:** Analyze and fix any test failures.

### Actions:

```bash
# Analyze test failures
grep "FAILED" build/io.openliberty.xmlBinding.4.0.internal_fat/build/libs/autoFVT/results/junit/*.xml

# View detailed server logs
less build/io.openliberty.xmlBinding.4.0.internal_fat/build/libs/autoFVT/output/servers/*/logs/messages.log

# Check for JAXB-specific errors
grep -i "jaxb\|marshal\|unmarshal" build/io.openliberty.xmlBinding.4.0.internal_fat/build/libs/autoFVT/output/servers/*/logs/messages.log
```

### Common JAXB Test Issues:

1. **Marshalling Failures**
   - Check XML namespace handling
   - Verify schema validation
   - Review JAXB annotations

2. **Unmarshalling Failures**
   - Check XML parsing
   - Verify type conversions
   - Review error handling

3. **Performance Issues**
   - Compare test execution times
   - Check for timeout failures
   - Review resource usage

4. **Encoding Issues**
   - Verify UTF-8 handling
   - Check special character processing
   - Review XML declaration

### Debugging Process:
1. Identify failing test
2. Review test logs and server logs
3. Reproduce issue locally if possible
4. Check {{LIBRARY_NAME}} {{NEW_VERSION}} release notes for related changes
5. Fix code or configuration
6. Rebuild bundle
7. Re-run test
8. Verify fix
9. Document issue and resolution

### Deliverable:
- All FAT tests passing (100% pass rate)
- Document any issues found and fixes applied
- Update analysis document with findings

---

## Step 8: Create Git Commit

**Objective:** Commit changes following AGENTS.md format.

### Pre-Commit Checklist:

- [ ] Bundle updated to {{NEW_VERSION}}
- [ ] Maven coordinates updated in oss_dependencies.maven
- [ ] Bundle compiles successfully
- [ ] All FAT tests passing
- [ ] No new compiler warnings
- [ ] Analysis document created
- [ ] Changes reviewed

### Git Commit Format:

Per AGENTS.md, all commits with AI-generated content must include:

```bash
# Create feature branch
git checkout -b jaxb-{{NEW_VERSION}}-update

# Stage changes
git add dev/cnf/oss_dependencies.maven
git add dev/io.openliberty.xmlBinding.4.0.internal.tools/bnd.bnd

# Create commit with proper format
git commit -m "Update {{LIBRARY_NAME}} to {{NEW_VERSION}}

- Updated 7 artifacts from {{OLD_VERSION}} to {{NEW_VERSION}}
- Updated jaxb-version property in io.openliberty.xmlBinding.4.0.internal.tools
- All compilation successful
- All FAT tests passing (17/17)

Note: [Include any important notes from release analysis, such as known regressions]

Co-authored-by-AI: IBM Bob 1.0.0 (Claude Sonnet 4.6)"
```

### Deliverable:
- Git commit created with proper AGENTS.md format
- Branch ready for push
- Commit message includes all relevant details

---

## Step 9: Generate PR Description

**Objective:** Create comprehensive pull request description.

### PR Description Template:

```markdown
# Update {{LIBRARY_NAME}} to {{NEW_VERSION}}

## Overview
Updates Eclipse JAXB-RI from {{OLD_VERSION}} to {{NEW_VERSION}}.

## Changes Made

### Artifacts Updated (7 total)
Updated in `dev/cnf/oss_dependencies.maven`:
- `org.glassfish.jaxb:jaxb-core`: {{OLD_VERSION}} → {{NEW_VERSION}}
- `org.glassfish.jaxb:jaxb-runtime`: {{OLD_VERSION}} → {{NEW_VERSION}}
- `org.glassfish.jaxb:jaxb-xjc`: {{OLD_VERSION}} → {{NEW_VERSION}}
- `org.glassfish.jaxb:jaxb-jxc`: {{OLD_VERSION}} → {{NEW_VERSION}}
- `org.glassfish.jaxb:txw2`: {{OLD_VERSION}} → {{NEW_VERSION}}
- `org.glassfish.jaxb:codemodel`: {{OLD_VERSION}} → {{NEW_VERSION}}
- `org.glassfish.jaxb:xsom`: {{OLD_VERSION}} → {{NEW_VERSION}}

### Build Configuration
Updated in `dev/io.openliberty.xmlBinding.4.0.internal.tools/bnd.bnd`:
- `jaxb-version` property: {{OLD_VERSION}} → {{NEW_VERSION}}

## Testing Results

### Compilation
✅ All compilation successful

### FAT Tests
✅ All tests passing:
- `io.openliberty.xmlBinding.4.0.internal_fat` (17 tests)

## Key Changes in {{NEW_VERSION}}

[Include summary from release analysis document]

## Known Issues

[Include any known issues or regressions from release notes]

## References
- [{{LIBRARY_NAME}} {{NEW_VERSION}} Release](https://github.com/eclipse-ee4j/jaxb-ri/releases/tag/{{NEW_VERSION}})
- Analysis document: `tmp/jaxb-{{NEW_VERSION}}-analysis.md`
```

### Deliverable:
- Comprehensive PR description ready
- All sections filled with actual data
- References to analysis documents included

---

## Step 10: Push and Create PR

**Objective:** Push branch and create pull request.

### Actions:

```bash
# Push branch to remote
git push origin jaxb-{{NEW_VERSION}}-update

# Create PR using GitHub CLI (if available)
gh pr create --title "Update {{LIBRARY_NAME}} to {{NEW_VERSION}}" \
             --body-file tmp/pr-description.md \
             --base main

# Or create PR manually via GitHub web interface
```

### PR Creation Checklist:
- [ ] Branch pushed to remote
- [ ] PR created with descriptive title
- [ ] PR description includes all relevant information
- [ ] Analysis documents referenced
- [ ] Test results documented
- [ ] Known issues noted
- [ ] Ready for team review

### Deliverable:
- Pull request created and ready for review
- All documentation included
- Team notified

---

## Timeline Estimate

- **Step 1:** 0.5 days - Research release notes
- **Step 2:** 0.25 days - Update Maven coordinates
- **Step 3:** 0.25 days - Update bundle version property
- **Step 4:** 0.5 days - Check for overlays
- **Step 5:** 0.5 days - Compile bundle
- **Step 6:** 0.5 days - Run FAT tests
- **Step 7:** 0.5-1 day - Debug failures (if any)
- **Step 8:** 0.25 days - Create commit
- **Step 9:** 0.25 days - Generate PR description
- **Step 10:** 0.25 days - Push and create PR

**Total: 3-3.5 days**

---

## Success Criteria

✅ Bundle updated to {{NEW_VERSION}}
✅ All Maven coordinates updated
✅ Bundle compiles successfully
✅ All FAT tests passing (100% pass rate)
✅ No new compiler warnings
✅ Git commit follows AGENTS.md format
✅ PR created with comprehensive description
✅ Analysis documents created and referenced
✅ Ready for team review

---

## Support and Questions

If you encounter issues:
1. Review {{LIBRARY_NAME}} release notes and migration guides
2. Check Liberty Slack channels
3. Consult with team members
4. Escalate to team lead if blocked

---

## Important Notes

- **Version Specificity**: This preset is for JAXB 4.x ONLY (Jakarta EE 10+)
- **Do NOT use for**: JAXB 3.x (Jakarta EE 9) or JAXB 2.x (Java EE 8)
- **Namespace**: JAXB 4.x uses `jakarta.xml.bind` namespace
- **Minimal Overlays**: JAXB bundle typically has few or no Liberty overlays
- **Release Cadence**: JAXB releases are less frequent than CXF
- **Regression Monitoring**: Always check for known regressions in release notes