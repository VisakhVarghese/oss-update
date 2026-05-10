# {{LIBRARY_NAME}} {{OLD_VERSION}} → {{NEW_VERSION}} Update Workflow
## Developer 1: JAX-WS Core & Transport

### Prerequisites

**IMPORTANT:** Before starting this workflow, ensure that the prerequisite Artifactory upload workflow has been completed. See [`workflow-0-prerequisite-artifactory-upload.md`](workflow-0-prerequisite-artifactory-upload.md) for details.

All {{LIBRARY_NAME}} {{NEW_VERSION}} artifacts must be available in IBM Artifactory before proceeding.

---

### Your Assignment

You are responsible for updating the core JAX-WS and transport {{LIBRARY_NAME}} bundles from version {{OLD_VERSION}} to {{NEW_VERSION}}.

**{{LIBRARY_NAME}} Bundles (11):**
- `com.ibm.ws.org.apache.cxf.cxf.core.3.2`
- `com.ibm.ws.org.apache.cxf.cxf.rt.frontend.jaxws.3.2`
- `com.ibm.ws.org.apache.cxf.cxf.rt.frontend.simple.3.2`
- `com.ibm.ws.org.apache.cxf.cxf.rt.databinding.jaxb.3.2`
- `com.ibm.ws.org.apache.cxf.cxf.rt.bindings.soap.3.2`
- `com.ibm.ws.org.apache.cxf.cxf.rt.bindings.xml.3.2`
- `com.ibm.ws.org.apache.cxf.cxf.rt.transports.http.3.2`
- `com.ibm.ws.org.apache.cxf.cxf.rt.transports.http.hc.3.2`
- `com.ibm.ws.org.apache.cxf.cxf.rt.wsdl.3.2`
- `com.ibm.ws.org.apache.cxf.cxf.tools.common.3.2`
- `com.ibm.ws.org.apache.cxf.cxf.tools.validator.3.2`

**Liberty Implementation Bundles (4):**
- `com.ibm.ws.jaxws.2.3.common`
- `com.ibm.ws.jaxws.web`
- `com.ibm.ws.jaxws.ejb`
- `com.ibm.ws.jaxws.2.3.clientcontainer`

**FAT Tests (3):**
- `io.openliberty.jaxws_fat`
- `io.openliberty.xmlws.4.0.internal_fat`
- `com.ibm.ws.jaxws.2.2.webcontainer_fat`

---

## Step 1: Identify Target OSS Version

**Objective:** Review {{LIBRARY_NAME}} {{NEW_VERSION}} release notes and identify changes affecting JAX-WS.

### Actions:

```bash
# Review {{LIBRARY_NAME}} {{NEW_VERSION}} release notes
curl -s https://cxf.apache.org/docs/35-migration-guide.html | less

# Check for breaking changes affecting JAX-WS
grep -i "jaxws\|soap\|wsdl" RELEASE_NOTES.txt
```

### Deliverable:
Create a document: `docs/cxf-{{NEW_VERSION}}-jaxws-analysis.md` containing:
- Summary of changes in {{LIBRARY_NAME}} {{NEW_VERSION}}
- Breaking changes affecting JAX-WS
- Deprecated APIs that need attention
- New features or improvements

---

## Step 2: Update Jars in Liberty

**Objective:** Update version properties in Liberty bundle files.

### Actions:

```bash
# Navigate to Liberty dev directory
cd dev

# Update cxfVersion in each bundle's bnd.bnd file
for bundle in com.ibm.ws.org.apache.cxf.cxf.core.3.2 \
              com.ibm.ws.org.apache.cxf.cxf.rt.frontend.jaxws.3.2 \
              com.ibm.ws.org.apache.cxf.cxf.rt.frontend.simple.3.2 \
              com.ibm.ws.org.apache.cxf.cxf.rt.databinding.jaxb.3.2 \
              com.ibm.ws.org.apache.cxf.cxf.rt.bindings.soap.3.2 \
              com.ibm.ws.org.apache.cxf.cxf.rt.bindings.xml.3.2 \
              com.ibm.ws.org.apache.cxf.cxf.rt.transports.http.3.2 \
              com.ibm.ws.org.apache.cxf.cxf.rt.transports.http.hc.3.2 \
              com.ibm.ws.org.apache.cxf.cxf.rt.wsdl.3.2 \
              com.ibm.ws.org.apache.cxf.cxf.tools.common.3.2 \
              com.ibm.ws.org.apache.cxf.cxf.tools.validator.3.2; do
  sed -i '' 's/cxfVersion={{OLD_VERSION}}/cxfVersion={{NEW_VERSION}}/' $bundle/bnd.bnd
  echo "Updated $bundle"
done
```

### Deliverable:
- 11 bnd.bnd files updated with `cxfVersion={{NEW_VERSION}}`
- Verify changes with `git diff`

---

## Step 3: Identify Changes in Overlay Files

**Objective:** Compare {{LIBRARY_NAME}} {{OLD_VERSION}} vs {{NEW_VERSION}} source files to identify what changed in files with Liberty overlays.

### Actions:

```bash
# Download {{LIBRARY_NAME}} source archives
wget https://archive.apache.org/dist/cxf/{{OLD_VERSION}}/apache-cxf-{{OLD_VERSION}}-src.zip
wget https://archive.apache.org/dist/cxf/{{NEW_VERSION}}/apache-cxf-{{NEW_VERSION}}-src.zip

# Extract sources
unzip apache-cxf-{{OLD_VERSION}}-src.zip
unzip apache-cxf-{{NEW_VERSION}}-src.zip

# Identify Liberty overlay files (files with "Liberty Change" comments)
grep -r "Liberty Change" com.ibm.ws.org.apache.cxf.cxf.core.3.2/src/ > overlay-files.txt
grep -r "Liberty Change" com.ibm.ws.org.apache.cxf.cxf.rt.frontend.jaxws.3.2/src/ >> overlay-files.txt

# For each overlay file, compare versions
for file in $(cat overlay-files.txt | cut -d: -f1 | sort -u); do
  relative_path=${file#*/src/}
  echo "=== Comparing $relative_path ==="
  diff apache-cxf-{{OLD_VERSION}}/core/src/main/java/$relative_path \
       apache-cxf-{{NEW_VERSION}}/core/src/main/java/$relative_path || true
done > overlay-changes.diff
```

### Key Overlay Files to Check:
- `org/apache/cxf/bus/osgi/{{LIBRARY_NAME}}Activator.java` - Liberty classloader integration
- `org/apache/cxf/bus/{{LIBRARY_NAME}}BusFactory.java` - Liberty bus initialization
- `META-INF/cxf/bus-extensions.txt` - Liberty extensions
- Any files in `com/ibm/ws/` packages

### Deliverable:
Create document: `docs/overlay-changes-jaxws-core.md` containing:
- List of all overlay files
- Summary of changes in each file
- Assessment of impact on Liberty overlays

---

## Step 4: Pull Down New Version of Files

**Objective:** Copy new {{LIBRARY_NAME}} {{NEW_VERSION}} source files into Liberty bundles.

### Actions:

```bash
# For each bundle, copy new source files
# Example for cxf.core.3.2
cp -r apache-cxf-{{NEW_VERSION}}/core/src/main/java/org/apache/cxf/* \
      com.ibm.ws.org.apache.cxf.cxf.core.3.2/src/org/apache/cxf/

# Example for cxf.rt.frontend.jaxws.3.2
cp -r apache-cxf-{{NEW_VERSION}}/rt/frontend/jaxws/src/main/java/org/apache/cxf/* \
      com.ibm.ws.org.apache.cxf.cxf.rt.frontend.jaxws.3.2/src/org/apache/cxf/

# Repeat for all 11 bundles
```

### Deliverable:
- New {{LIBRARY_NAME}} {{NEW_VERSION}} source files copied into all 11 bundles
- Files ready for Liberty overlay merge

---

## Step 5: Merge Changes (Liberty Change)

**Objective:** Re-apply Liberty-specific modifications to new {{LIBRARY_NAME}} {{NEW_VERSION}} files.

### Actions:

For each file with Liberty overlays:

```bash
# Use vimdiff or your preferred merge tool
vimdiff com.ibm.ws.org.apache.cxf.cxf.core.3.2/src/org/apache/cxf/bus/{{LIBRARY_NAME}}BusFactory.java \
        apache-cxf-{{NEW_VERSION}}/core/src/main/java/org/apache/cxf/bus/{{LIBRARY_NAME}}BusFactory.java
```

### Liberty Change Marking:
Always mark Liberty-specific code with comments:

```java
// Liberty Change - Use Liberty classloader
private ClassLoader getClassLoader() {
    return AccessController.doPrivileged(
        new PrivilegedAction<ClassLoader>() {
            public ClassLoader run() {
                return Thread.currentThread().getContextClassLoader();
            }
        }
    );
}
// End Liberty Change
```

### Critical Overlay Files:

1. **{{LIBRARY_NAME}}Activator.java**
   - Liberty OSGi bundle activation
   - Classloader handling

2. **{{LIBRARY_NAME}}BusFactory.java**
   - Liberty bus initialization
   - Extension loading

3. **bus-extensions.txt**
   - Liberty-specific extensions

### Deliverable:
- All overlay files merged with Liberty changes preserved
- All Liberty modifications marked with `// Liberty Change` comments
- Document any conflicts or issues in merge notes

---

## Step 7: Compile Locally

**Objective:** Build all updated bundles and verify compilation.

### Actions:

```bash
# Build each {{LIBRARY_NAME}} bundle
./gradlew com.ibm.ws.org.apache.cxf.cxf.core.3.2:build
./gradlew com.ibm.ws.org.apache.cxf.cxf.rt.frontend.jaxws.3.2:build
./gradlew com.ibm.ws.org.apache.cxf.cxf.rt.frontend.simple.3.2:build
./gradlew com.ibm.ws.org.apache.cxf.cxf.rt.databinding.jaxb.3.2:build
./gradlew com.ibm.ws.org.apache.cxf.cxf.rt.bindings.soap.3.2:build
./gradlew com.ibm.ws.org.apache.cxf.cxf.rt.bindings.xml.3.2:build
./gradlew com.ibm.ws.org.apache.cxf.cxf.rt.transports.http.3.2:build
./gradlew com.ibm.ws.org.apache.cxf.cxf.rt.transports.http.hc.3.2:build
./gradlew com.ibm.ws.org.apache.cxf.cxf.rt.wsdl.3.2:build
./gradlew com.ibm.ws.org.apache.cxf.cxf.tools.common.3.2:build
./gradlew com.ibm.ws.org.apache.cxf.cxf.tools.validator.3.2:build

# Build Liberty implementation bundles
./gradlew com.ibm.ws.jaxws.2.3.common:build
./gradlew com.ibm.ws.jaxws.web:build
./gradlew com.ibm.ws.jaxws.ejb:build
./gradlew com.ibm.ws.jaxws.2.3.clientcontainer:build
```

### Common Compilation Issues:
- Missing imports (add to bnd.bnd Import-Package)
- Deprecated API usage (update to new APIs)
- Type mismatches (check API signature changes)
- Missing dependencies (verify buildpath in bnd.bnd)

### Deliverable:
- All 11 {{LIBRARY_NAME}} bundles compile successfully
- All 4 Liberty implementation bundles compile successfully
- No compilation errors or warnings

---

## Step 8: Run FAT Tests Locally

**Objective:** Execute functional acceptance tests to verify functionality.

### Actions:

```bash
# Run JAX-WS FAT tests
./gradlew io.openliberty.jaxws_fat:buildandrun
./gradlew io.openliberty.xmlws.4.0.internal_fat:buildandrun
./gradlew com.ibm.ws.jaxws.2.2.webcontainer_fat:buildandrun
```

### Test Execution Tips:
- Tests run in isolated Liberty servers
- Check `build/<fat-project>/output/` for logs
- Each test creates server logs in `output/servers/`
- Results are in `output/*/results/*.xml`

### Deliverable:
- Test execution logs
- Initial test results (pass/fail counts)
- List of any failing tests

---

## Step 9: Iterate Through FAT Failures

**Objective:** Debug and fix any test failures.

### Actions:

```bash
# Analyze test failures
grep "FAILED" build/io.openliberty.jaxws_fat/output/*/results/*.xml

# View detailed test logs
less build/io.openliberty.jaxws_fat/output/servers/*/logs/messages.log

# Re-run specific failing test
./gradlew io.openliberty.jaxws_fat:buildandrun --tests "com.ibm.ws.jaxws.fat.specific.TestClass"
```

### Common JAX-WS Issues:
1. **WSDL Generation Changes**
   - Compare generated WSDL files
   - Check namespace handling

2. **SOAP Message Format**
   - Verify SOAP envelope structure
   - Check header/body processing

3. **Handler Chain Processing**
   - Verify handler execution order
   - Check handler context propagation

4. **Classloader Issues**
   - Verify Liberty classloader integration
   - Check resource loading

### Debugging Process:
1. Identify failing test
2. Review test logs
3. Reproduce issue locally if possible
4. Fix code or overlay
5. Rebuild affected bundles
6. Re-run test
7. Verify fix
8. Document issue and resolution

### Deliverable:
- All FAT tests passing
- Document any issues found and fixes applied
- Update overlay documentation if needed

---

## Step 10: Local PR Review and Checklist

**Objective:** Self-review changes and prepare for pull request.

### Pre-PR Checklist:

- [ ] All 11 {{LIBRARY_NAME}} bundles updated to cxfVersion={{NEW_VERSION}}
- [ ] All 4 Liberty implementation bundles updated
- [ ] All Liberty overlays preserved and marked with `// Liberty Change`
- [ ] All bundles compile successfully with no errors
- [ ] All 3 FAT test suites passing (100% pass rate)
- [ ] No new compiler warnings introduced
- [ ] Git commits follow AGENTS.md format (see below)
- [ ] Changes documented in commit messages
- [ ] Self-review completed (code quality, style, best practices)
- [ ] No debug code or temporary changes left in
- [ ] Documentation updated if needed

### Git Commit Format:

Per AGENTS.md, all commits with AI-generated content must include:

```bash
git checkout -b cxf-{{NEW_VERSION}}-jaxws-core

git add dev/com.ibm.ws.org.apache.cxf.cxf.*.3.2/
git add dev/com.ibm.ws.jaxws.*/

git commit -m "Update {{LIBRARY_NAME}} to {{NEW_VERSION}} for JAX-WS core bundles

- Updated cxfVersion from {{OLD_VERSION}} to {{NEW_VERSION}} in 11 {{LIBRARY_NAME}} bundles
- Updated 4 Liberty JAX-WS implementation bundles
- Preserved Liberty overlays in {{LIBRARY_NAME}}BusFactory and {{LIBRARY_NAME}}Activator
- All compilation successful
- All FAT tests passing (io.openliberty.jaxws_fat, xmlws.4.0, webcontainer_fat)

Co-authored-by-AI: IBM Bob 1.0.0 (Claude Sonnet 4.6)"

git push origin cxf-{{NEW_VERSION}}-jaxws-core
```

### Create Pull Request:
1. Go to GitHub repository
2. Create PR from your branch to main
3. Fill in PR template
4. Request review from team
5. Link to related issues if any

### Deliverable:
- Pull request created
- All checklist items verified
- Ready for team review

---

## Timeline Estimate

- **Step 1:** 0.5 days - Review release notes
- **Step 2:** 0.5 days - Upload to Artifactory
- **Step 3:** 0.5 days - Update bnd.bnd files
- **Step 4:** 1 day - Identify overlay changes
- **Step 5:** 0.5 days - Pull new files
- **Step 6:** 2 days - Merge Liberty changes
- **Step 7:** 1 day - Compile and fix errors
- **Step 8:** 1 day - Run FAT tests
- **Step 9:** 2-3 days - Fix test failures
- **Step 10:** 0.5 days - PR review and submission

**Total: 9-10 days**

---

## Support and Questions

If you encounter issues:
1. Check with other team members (they may have similar issues)
2. Review {{LIBRARY_NAME}} documentation and migration guides
3. Check Liberty Slack channels
4. Escalate to team lead if blocked

---

## Success Criteria

✅ All 11 {{LIBRARY_NAME}} bundles updated to {{NEW_VERSION}}
✅ All 4 Liberty implementation bundles updated
✅ All Liberty overlays preserved
✅ All bundles compile successfully
✅ All 3 FAT test suites passing
✅ PR created and approved
✅ Changes merged to main branch