# {{LIBRARY_NAME}} {{OLD_VERSION}} → {{NEW_VERSION}} Update Workflow
## Developer 4: JAX-RS MicroProfile REST Client

### Prerequisites

**IMPORTANT:** Before starting this workflow, ensure that the prerequisite Artifactory upload workflow has been completed. See [`workflow-0-prerequisite-artifactory-upload.md`](workflow-0-prerequisite-artifactory-upload.md) for details.

All {{LIBRARY_NAME}} {{NEW_VERSION}} artifacts must be available in IBM Artifactory before proceeding.

---

### Your Assignment

You are responsible for updating the MicroProfile REST Client and JAX-RS integration {{LIBRARY_NAME}} bundles from version {{OLD_VERSION}} to {{NEW_VERSION}}.

**{{LIBRARY_NAME}} Bundles (4):**
- `com.ibm.ws.org.apache.cxf.cxf.rt.rs.mp.client.3.2`
- `com.ibm.ws.org.apache.cxf.cxf.rt.rs.mp.client.3.3`
- `io.openliberty.cxf.concurrent`
- Related JAX-RS 2.0 bundles if needed

**Liberty Implementation Bundles (7):**
- `com.ibm.ws.jaxrs.2.1.appSecurity`
- `com.ibm.ws.jaxrs.defaultexceptionmapper`
- `com.ibm.ws.microprofile.rest.client.cdi`
- `com.ibm.ws.microprofile.rest.client.ssl`
- `com.ibm.ws.jaxrs.2.0.ejb`
- `com.ibm.ws.jaxrs.2.0.managedbeans`
- `com.ibm.ws.jaxrs.2.0.cdi`

**FAT Tests (Multiple MicroProfile REST Client test suites):**
- `com.ibm.ws.microprofile.rest.client.1.0_fat`
- `com.ibm.ws.microprofile.rest.client.1.1_fat`
- `com.ibm.ws.microprofile.rest.client.1.2_fat`
- `com.ibm.ws.microprofile.rest.client.1.3_fat`
- `com.ibm.ws.microprofile.rest.client.1.4_fat`
- Additional integration tests

---
## Step 1: Identify Target OSS Version

**Objective:** Review {{LIBRARY_NAME}} {{NEW_VERSION}} release notes focusing on MicroProfile REST Client changes.

### Actions:

```bash
# Review MicroProfile REST Client changes
curl -s https://cxf.apache.org/docs/35-migration-guide.html | grep -A 20 "microprofile\|rest.client"

# Check async/reactive changes
grep -i "async\|reactive\|concurrent\|completable" apache-cxf-{{NEW_VERSION}}/CHANGES.txt

# Review CDI integration changes
grep -i "cdi\|injection\|context" apache-cxf-{{NEW_VERSION}}/rt/rs/microprofile-client/CHANGES.txt

# Check SSL/TLS changes
grep -i "ssl\|tls\|certificate" apache-cxf-{{NEW_VERSION}}/CHANGES.txt
```

### Deliverable:
Create document: `docs/cxf-{{NEW_VERSION}}-mp-restclient-analysis.md` containing:
- Summary of MicroProfile REST Client changes in {{LIBRARY_NAME}} {{NEW_VERSION}}
- Async/reactive processing updates
- CDI integration modifications
- SSL/TLS improvements
- Thread context propagation changes
- Breaking changes affecting MP REST Client
- Impact assessment on Liberty MP REST Client features

---

## Step 2: Update Jars in Liberty

**Objective:** Update version properties in Liberty MicroProfile REST Client bundle files.

### Actions:

```bash
# Navigate to Liberty dev directory
cd dev

# Update MicroProfile REST Client bundles ({{OLD_VERSION}} → {{NEW_VERSION}})
sed -i '' 's/cxfVersion={{OLD_VERSION}}/cxfVersion={{NEW_VERSION}}/' \
  com.ibm.ws.org.apache.cxf.cxf.rt.rs.mp.client.3.2/bnd.bnd

sed -i '' 's/cxfVersion={{OLD_VERSION}}/cxfVersion={{NEW_VERSION}}/' \
  com.ibm.ws.org.apache.cxf.cxf.rt.rs.mp.client.3.3/bnd.bnd

echo "Updated MicroProfile REST Client bundles to {{NEW_VERSION}}"
```

### Deliverable:
- 2 MicroProfile REST Client bundles updated to cxfVersion={{NEW_VERSION}}
- Verify changes with `git diff`

---

## Step 3: Identify Changes in Overlay Files

**Objective:** Compare {{LIBRARY_NAME}} {{OLD_VERSION}} vs {{NEW_VERSION}} focusing on MicroProfile REST Client overlay files.

### Actions:

```bash
# Download {{LIBRARY_NAME}} source archives
wget https://archive.apache.org/dist/cxf/{{OLD_VERSION}}/apache-cxf-{{OLD_VERSION}}-src.zip
wget https://archive.apache.org/dist/cxf/{{NEW_VERSION}}/apache-cxf-{{NEW_VERSION}}-src.zip

# Extract sources
unzip apache-cxf-{{OLD_VERSION}}-src.zip
unzip apache-cxf-{{NEW_VERSION}}-src.zip

# Identify MicroProfile REST Client overlay files
grep -r "Liberty Change" com.ibm.ws.org.apache.cxf.cxf.rt.rs.mp.client.3.2/src/ > mp-overlays.txt
grep -r "Liberty Change" com.ibm.ws.org.apache.cxf.cxf.rt.rs.mp.client.3.3/src/ >> mp-overlays.txt

# Compare MicroProfile REST Client implementation
diff -r apache-cxf-{{OLD_VERSION}}/rt/rs/microprofile-client/src/main/java/org/apache/cxf/microprofile/client/ \
        apache-cxf-{{NEW_VERSION}}/rt/rs/microprofile-client/src/main/java/org/apache/cxf/microprofile/client/

# Compare thread context handling
diff apache-cxf-{{OLD_VERSION}}/rt/rs/microprofile-client/src/main/java/org/apache/cxf/microprofile/client/CxfTypeSafeClientBuilder.java \
     apache-cxf-{{NEW_VERSION}}/rt/rs/microprofile-client/src/main/java/org/apache/cxf/microprofile/client/CxfTypeSafeClientBuilder.java
```

### Key MicroProfile REST Client Overlay Files to Check:
- `com/ibm/ws/microprofile/rest/client/component/` - Liberty CDI integration
- `org/apache/cxf/microprofile/client/CxfTypeSafeClientBuilder.java` - Liberty client builder
- `org/apache/cxf/microprofile/client/proxy/` - Liberty proxy handling
- Thread context propagation handlers
- SSL configuration integration

### Deliverable:
Create document: `docs/overlay-changes-mp-restclient.md` containing:
- List of all MicroProfile REST Client overlay files
- Summary of CDI integration changes
- Thread context propagation updates
- SSL/TLS configuration changes
- Assessment of impact on Liberty MP REST Client integration

---

## Step 4: Pull Down New Version of Files

**Objective:** Copy new {{LIBRARY_NAME}} {{NEW_VERSION}} MicroProfile REST Client source files into Liberty bundles.

### Actions:

```bash
# Copy new MicroProfile REST Client files
cp -r apache-cxf-{{NEW_VERSION}}/rt/rs/microprofile-client/src/main/java/org/apache/cxf/microprofile/client/* \
      com.ibm.ws.org.apache.cxf.cxf.rt.rs.mp.client.3.2/src/org/apache/cxf/microprofile/client/

# Copy for 3.3 version if different
cp -r apache-cxf-{{NEW_VERSION}}/rt/rs/microprofile-client/src/main/java/org/apache/cxf/microprofile/client/* \
      com.ibm.ws.org.apache.cxf.cxf.rt.rs.mp.client.3.3/src/org/apache/cxf/microprofile/client/
```

### Deliverable:
- New {{LIBRARY_NAME}} {{NEW_VERSION}} MicroProfile REST Client files copied into bundles
- Files ready for Liberty overlay merge

---

## Step 5: Merge Changes (Liberty Change)

**Objective:** Re-apply Liberty-specific MicroProfile REST Client modifications to new {{LIBRARY_NAME}} {{NEW_VERSION}} files.

### Actions:

For each MicroProfile REST Client overlay file:

```bash
# Use vimdiff or your preferred merge tool
vimdiff com.ibm.ws.org.apache.cxf.cxf.rt.rs.mp.client.3.2/src/org/apache/cxf/microprofile/client/CxfTypeSafeClientBuilder.java \
        apache-cxf-{{NEW_VERSION}}/rt/rs/microprofile-client/src/main/java/org/apache/cxf/microprofile/client/CxfTypeSafeClientBuilder.java
```

### Critical MicroProfile REST Client Overlay Files:

1. **com/ibm/ws/microprofile/rest/client/component/**
   - Liberty CDI integration
   - Bean discovery and registration
   - Injection point handling

2. **CxfTypeSafeClientBuilder.java**
   - Liberty client builder customizations
   - Configuration integration
   - Provider registration

3. **org/apache/cxf/microprofile/client/proxy/**
   - Liberty proxy generation
   - Method invocation handling
   - Exception translation

4. **Thread Context Propagation**
   - Liberty thread context capture
   - Context propagation to async operations
   - Context cleanup

5. **SSL Configuration**
   - Liberty SSL configuration integration
   - Certificate handling
   - Trust store management

### Liberty Change Marking Example:

```java
// Liberty Change - Integrate with Liberty thread context
@Override
public <T> T build(Class<T> interfaceClass) {
    // Capture Liberty thread context
    ThreadContext threadContext = ThreadContextAccessor.getThreadContext();
    
    T client = super.build(interfaceClass);
    
    // Wrap client with thread context propagation
    return (T) Proxy.newProxyInstance(
        interfaceClass.getClassLoader(),
        new Class<?>[] { interfaceClass },
        (proxy, method, args) -> {
            return threadContext.contextualCallable(() -> {
                return method.invoke(client, args);
            }).call();
        }
    );
}
// End Liberty Change
```

### Deliverable:
- All MicroProfile REST Client overlay files merged with Liberty changes preserved
- All Liberty MP REST Client modifications marked with `// Liberty Change`
- Document any conflicts or issues in merge notes

---

## Step 7: Compile Locally

**Objective:** Build all updated MicroProfile REST Client bundles and verify compilation.

### Actions:

```bash
# Build MicroProfile REST Client {{LIBRARY_NAME}} bundles
./gradlew com.ibm.ws.org.apache.cxf.cxf.rt.rs.mp.client.3.2:build
./gradlew com.ibm.ws.org.apache.cxf.cxf.rt.rs.mp.client.3.3:build
./gradlew io.openliberty.cxf.concurrent:build

# Build Liberty MicroProfile REST Client implementations
./gradlew com.ibm.ws.microprofile.rest.client.cdi:build
./gradlew com.ibm.ws.microprofile.rest.client.ssl:build
./gradlew com.ibm.ws.jaxrs.2.1.appSecurity:build
./gradlew com.ibm.ws.jaxrs.defaultexceptionmapper:build
./gradlew com.ibm.ws.jaxrs.2.0.ejb:build
./gradlew com.ibm.ws.jaxrs.2.0.managedbeans:build
./gradlew com.ibm.ws.jaxrs.2.0.cdi:build
```

### Common MicroProfile REST Client Compilation Issues:
- CDI API changes
- Async/CompletionStage API updates
- Thread context API modifications
- SSL configuration API changes
- Provider registration changes

### Deliverable:
- All 4 MicroProfile REST Client {{LIBRARY_NAME}} bundles compile successfully
- All 7 Liberty MP REST Client implementation bundles compile successfully
- No compilation errors or warnings

---

## Step 8: Run FAT Tests Locally

**Objective:** Execute MicroProfile REST Client functional acceptance tests.

### Actions:

```bash
# Run MicroProfile REST Client FAT tests for all versions
./gradlew com.ibm.ws.microprofile.rest.client.1.0_fat:buildandrun
./gradlew com.ibm.ws.microprofile.rest.client.1.1_fat:buildandrun
./gradlew com.ibm.ws.microprofile.rest.client.1.2_fat:buildandrun
./gradlew com.ibm.ws.microprofile.rest.client.1.3_fat:buildandrun
./gradlew com.ibm.ws.microprofile.rest.client.1.4_fat:buildandrun

# Run integration tests if available
./gradlew com.ibm.ws.jaxrs.2.1.appSecurity_fat:buildandrun
```

### MicroProfile REST Client Test Coverage:
- Client interface generation
- CDI injection
- Async/reactive operations
- Exception mapping
- Provider registration
- SSL/TLS configuration
- Thread context propagation
- Timeout handling
- Retry logic
- Circuit breaker integration
- Header propagation
- Query parameter handling

### Deliverable:
- Test execution logs for all MicroProfile REST Client test suites
- Initial test results (pass/fail counts)
- List of any failing MP REST Client tests

---

## Step 9: Iterate Through FAT Failures

**Objective:** Debug and fix MicroProfile REST Client test failures.

### Actions:

```bash
# Analyze MicroProfile REST Client test failures
grep "FAILED" build/com.ibm.ws.microprofile.rest.client.*/output/*/results/*.xml

# View detailed test logs
less build/com.ibm.ws.microprofile.rest.client.1.4_fat/output/servers/*/logs/messages.log
less build/com.ibm.ws.microprofile.rest.client.1.4_fat/output/servers/*/logs/trace.log

# Re-run specific failing test
./gradlew com.ibm.ws.microprofile.rest.client.1.4_fat:buildandrun --tests "com.ibm.ws.microprofile.rest.client.fat.specific.TestClass"
```

### Common MicroProfile REST Client Issues:

1. **CDI Injection Changes**
   - Check bean discovery
   - Verify injection point resolution
   - Review scope handling
   - Test producer methods

2. **Async/Reactive Behavior Modifications**
   - Verify CompletionStage handling
   - Check async timeout behavior
   - Review reactive streams integration
   - Test error propagation in async calls

3. **SSL/TLS Configuration Updates**
   - Check SSL context creation
   - Verify certificate validation
   - Review trust store configuration
   - Test mutual TLS

4. **Thread Context Propagation**
   - Verify context capture
   - Check context propagation to async operations
   - Review context cleanup
   - Test with multiple contexts

5. **Provider Registration**
   - Check provider discovery
   - Verify provider priority
   - Review provider lifecycle
   - Test custom providers

6. **Exception Handling**
   - Verify exception mapper execution
   - Check exception translation
   - Review error response handling
   - Test custom exceptions

### MicroProfile REST Client Debugging Process:
1. Identify failing MP REST Client test
2. Review test logs and trace
3. Check for CDI-related exceptions
4. Verify client interface registration
5. Test provider chain execution
6. Check thread context propagation
7. Verify SSL configuration
8. Fix code or overlay
9. Rebuild affected bundles
10. Re-run test
11. Verify fix doesn't break other MP versions
12. Document issue and resolution

### Deliverable:
- All MicroProfile REST Client FAT test suites passing
- Document all MP REST Client issues found and fixes applied
- Update MP REST Client overlay documentation if needed
- Verify backward compatibility across MP REST Client versions

---

## Step 10: Local PR Review and Checklist

**Objective:** Self-review MicroProfile REST Client changes and prepare for pull request.

### Pre-PR Checklist:

- [ ] All 4 MicroProfile REST Client {{LIBRARY_NAME}} bundles updated to cxfVersion={{NEW_VERSION}}
- [ ] All 7 Liberty MP REST Client implementation bundles updated
- [ ] All Liberty MP REST Client overlays preserved and marked
- [ ] CDI integration preserved
- [ ] Thread context propagation preserved
- [ ] SSL configuration integration preserved
- [ ] All bundles compile successfully with no errors
- [ ] All MP REST Client FAT test suites passing (all versions)
- [ ] Async/reactive functionality tested
- [ ] CDI injection tested
- [ ] SSL/TLS tested
- [ ] Thread context propagation tested
- [ ] Backward compatibility verified across MP REST Client versions
- [ ] No new compiler warnings introduced
- [ ] Git commits follow AGENTS.md format
- [ ] Changes documented in commit messages
- [ ] Self-review completed (code quality, MP REST Client best practices)

### Git Commit Format:

```bash
git checkout -b cxf-{{NEW_VERSION}}-jaxrs-mp-restclient

git add dev/com.ibm.ws.org.apache.cxf.cxf.rt.rs.mp.client.*/
git add dev/io.openliberty.cxf.concurrent/
git add dev/com.ibm.ws.microprofile.rest.client.*/
git add dev/com.ibm.ws.jaxrs.2.1.appSecurity/
git add dev/com.ibm.ws.jaxrs.defaultexceptionmapper/
git add dev/com.ibm.ws.jaxrs.2.0.ejb/
git add dev/com.ibm.ws.jaxrs.2.0.managedbeans/
git add dev/com.ibm.ws.jaxrs.2.0.cdi/

git commit -m "Update {{LIBRARY_NAME}} to {{NEW_VERSION}} for MicroProfile REST Client

- Updated cxfVersion from {{OLD_VERSION}} to {{NEW_VERSION}} in MP REST Client bundles
- Updated 7 Liberty MicroProfile REST Client implementation bundles
- Preserved Liberty overlays for CDI integration and thread context
- All MicroProfile REST Client FAT tests passing (versions 1.0-1.4)

MicroProfile REST Client functionality verified:
- CDI injection: PASS
- Async operations: PASS
- SSL/TLS: PASS
- Thread context propagation: PASS
- Provider registration: PASS
- Exception mapping: PASS
- Backward compatibility: PASS

Co-authored-by-AI: IBM Bob 1.0.0 (Claude Sonnet 4.6)"

git push origin cxf-{{NEW_VERSION}}-jaxrs-mp-restclient
```

### Create Pull Request:
1. Go to GitHub repository
2. Create PR from your branch to main
3. Fill in PR template
4. Request review from MicroProfile REST Client team member
5. Link to related MicroProfile issues if any

### Deliverable:
- Pull request created
- All MicroProfile REST Client checklist items verified
- Ready for team review

---

## Timeline Estimate

- **Step 1:** 0.5 days - Review MP REST Client release notes
- **Step 2:** 0.5 days - Upload to Artifactory
- **Step 3:** 0.5 days - Update bnd.bnd files
- **Step 4:** 1 day - Identify MP REST Client overlay changes
- **Step 5:** 0.5 days - Pull new MP REST Client files
- **Step 6:** 2 days - Merge Liberty MP REST Client changes
- **Step 7:** 1 day - Compile and fix errors
- **Step 8:** 1.5 days - Run all MP REST Client FAT tests
- **Step 9:** 2-3 days - Fix MP REST Client test failures
- **Step 10:** 0.5 days - PR review and submission

**Total: 10-11 days**

---

## MicroProfile REST Client Best Practices

1. **Test with all MP REST Client versions** (1.0 through 1.4)
2. **Verify CDI injection** in all contexts
3. **Test async operations** thoroughly
4. **Check thread context propagation** with multiple contexts
5. **Verify SSL/TLS** with various configurations
6. **Test provider registration** and priority
7. **Check exception mapping** hierarchy
8. **Verify backward compatibility** across versions
9. **Test timeout and retry** mechanisms
10. **Check header propagation** functionality

---

## Support and Questions

If you encounter MicroProfile REST Client issues:
1. Check with other MP REST Client team members
2. Review {{LIBRARY_NAME}} MicroProfile REST Client documentation
3. Check Liberty MicroProfile Slack channels
4. Review MicroProfile REST Client specification
5. Check MicroProfile Config integration
6. Escalate to team lead if blocked

---

## Success Criteria

✅ All 4 MicroProfile REST Client {{LIBRARY_NAME}} bundles updated to {{NEW_VERSION}}
✅ All 7 Liberty MP REST Client implementations updated
✅ All Liberty MP REST Client overlays preserved
✅ All bundles compile successfully
✅ All MP REST Client FAT test suites passing (versions 1.0-1.4)
✅ CDI injection verified
✅ Async/reactive operations verified
✅ SSL/TLS verified
✅ Thread context propagation verified
✅ Backward compatibility verified
✅ PR created and approved
✅ Changes merged to main branch