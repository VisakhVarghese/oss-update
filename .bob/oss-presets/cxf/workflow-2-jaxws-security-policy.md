# {{LIBRARY_NAME}} {{OLD_VERSION}} → {{NEW_VERSION}} Update Workflow
## Developer 2: JAX-WS Policy, Management & Security

### Prerequisites

**IMPORTANT:** Before starting this workflow, ensure that the prerequisite Artifactory upload workflow has been completed. See [`workflow-0-prerequisite-artifactory-upload.md`](workflow-0-prerequisite-artifactory-upload.md) for details.

All {{LIBRARY_NAME}} {{NEW_VERSION}} and {{NEW_VERSION}}.1 artifacts must be available in IBM Artifactory before proceeding.

---

### Your Assignment

You are responsible for updating the JAX-WS policy, management, and security {{LIBRARY_NAME}} bundles from version {{OLD_VERSION}}/{{OLD_VERSION}}.1 to {{NEW_VERSION}}/{{NEW_VERSION}}.1.

**{{LIBRARY_NAME}} Bundles (10):**
- `com.ibm.ws.org.apache.cxf.cxf.rt.ws.policy.3.2` ({{OLD_VERSION}} → {{NEW_VERSION}})
- `com.ibm.ws.org.apache.cxf.cxf.rt.ws.addr.3.2` ({{OLD_VERSION}} → {{NEW_VERSION}})
- `com.ibm.ws.org.apache.cxf.cxf.rt.management.3.2` ({{OLD_VERSION}} → {{NEW_VERSION}})
- `com.ibm.ws.org.apache.cxf.cxf.rt.features.logging.3.2` ({{OLD_VERSION}} → {{NEW_VERSION}})
- `com.ibm.ws.org.apache.cxf.rt.ws.mex.3.4.1` ({{OLD_VERSION}}.1 → {{NEW_VERSION}})
- `com.ibm.ws.wssecurity.3.4.1`
- `io.openliberty.wssecurity`

**Liberty Implementation Bundles (4):**
- `com.ibm.ws.jaxws.security`
- `com.ibm.ws.jaxws.wsat`
- `com.ibm.ws.jaxws.clientcontainer.security`
- `io.openliberty.jaxws.wssecurity`

**FAT Tests (15):**
- `com.ibm.ws.jaxws.2.2.webcontainer_fat_extended`
- `io.openliberty.jaxws.security_fat`
- `io.openliberty.jaxws.security_fat.1`
- `io.openliberty.jaxws.security_fat.ssl`
- `com.ibm.ws.wssecurity_fat.wsscxf.1` through `.5`
- `com.ibm.ws.wssecurity_fat.wsscxf.saml.1` through `.6`

---

## Step 1: Identify Target OSS Version

**Objective:** Review {{LIBRARY_NAME}} {{NEW_VERSION}} release notes focusing on security, policy, and management changes.

### Actions:

```bash
# Review security-specific changes
curl -s https://cxf.apache.org/docs/35-migration-guide.html | grep -A 20 "security"

# Check for CVE fixes
curl -s https://cxf.apache.org/security-advisories.html | grep "{{NEW_VERSION}}"

# Review policy and WS-Security changes
grep -i "policy\|ws-security\|wss4j\|saml" apache-cxf-{{NEW_VERSION}}/CHANGES.txt
```

### Deliverable:
Create document: `docs/cxf-{{NEW_VERSION}}-security-analysis.md` containing:
- Security fixes and CVE patches in {{NEW_VERSION}}
- WS-Security and WS-Policy changes
- SAML processing updates
- Impact assessment on Liberty security features

---

## Step 2: Update Jars in Liberty

**Objective:** Update version properties in Liberty bundle files.

### Actions:

```bash
# Navigate to Liberty dev directory
cd dev

# Update policy/management bundles ({{OLD_VERSION}} → {{NEW_VERSION}})
for bundle in com.ibm.ws.org.apache.cxf.cxf.rt.ws.policy.3.2 \
              com.ibm.ws.org.apache.cxf.cxf.rt.ws.addr.3.2 \
              com.ibm.ws.org.apache.cxf.cxf.rt.management.3.2 \
              com.ibm.ws.org.apache.cxf.cxf.rt.features.logging.3.2; do
  sed -i '' 's/cxfVersion={{OLD_VERSION}}/cxfVersion={{NEW_VERSION}}/' $bundle/bnd.bnd
  echo "Updated $bundle to {{NEW_VERSION}}"
done

# Update security bundles ({{OLD_VERSION}}.1 → {{NEW_VERSION}}.1)
for bundle in com.ibm.ws.org.apache.cxf.rt.ws.mex.3.4.1; do
  sed -i '' 's/cxfVersion={{OLD_VERSION}}.1/cxfVersion={{NEW_VERSION}}.1/' $bundle/bnd.bnd
  echo "Updated $bundle to {{NEW_VERSION}}.1"
done
```

### Deliverable:
- 4 policy/management bundles updated to cxfVersion={{NEW_VERSION}}
- 4 security bundles updated to cxfVersion={{NEW_VERSION}}.1
- Verify changes with `git diff`

---

## Step 3: Identify Changes in Overlay Files

**Objective:** Compare {{LIBRARY_NAME}} {{OLD_VERSION}} vs {{NEW_VERSION}} focusing on security overlay files.

### Actions:

```bash
# Download {{LIBRARY_NAME}} source archives
wget https://archive.apache.org/dist/cxf/{{OLD_VERSION}}/apache-cxf-{{OLD_VERSION}}-src.zip
wget https://archive.apache.org/dist/cxf/{{NEW_VERSION}}/apache-cxf-{{NEW_VERSION}}-src.zip

# Extract sources
unzip apache-cxf-{{OLD_VERSION}}-src.zip
unzip apache-cxf-{{NEW_VERSION}}-src.zip

# Identify policy and management overlay files
grep -r "Liberty Change" com.ibm.ws.org.apache.cxf.cxf.rt.ws.policy.3.2/src/ > policy-overlays.txt
grep -r "Liberty Change" com.ibm.ws.org.apache.cxf.cxf.rt.management.3.2/src/ >> policy-overlays.txt

# Compare policy configurations
diff -r apache-cxf-{{OLD_VERSION}}/rt/ws/policy/src/main/java/org/apache/cxf/ws/policy/ \
        apache-cxf-{{NEW_VERSION}}/rt/ws/policy/src/main/java/org/apache/cxf/ws/policy/

# Compare management configurations
diff -r apache-cxf-{{OLD_VERSION}}/rt/management/src/main/java/org/apache/cxf/management/ \
        apache-cxf-{{NEW_VERSION}}/rt/management/src/main/java/org/apache/cxf/management/
```

### Key Policy & Management Overlay Files to Check:
- Policy engine configuration files
- Management MBean configurations
- `META-INF/cxf/bus-extensions.txt` for policy and management

### Deliverable:
Create document: `docs/overlay-changes-policy.md` containing:
- List of all policy and management overlay files
- Summary of policy-related changes
- Assessment of impact on Liberty policy integration

---

## Step 4: Pull Down New Version of Files

**Objective:** Copy new {{LIBRARY_NAME}} {{NEW_VERSION}} policy and management source files into Liberty bundles.

### Actions:

```bash
# Copy new policy files
cp -r apache-cxf-{{NEW_VERSION}}/rt/ws/policy/src/main/java/org/apache/cxf/ws/policy/* \
      com.ibm.ws.org.apache.cxf.cxf.rt.ws.policy.3.2/src/org/apache/cxf/ws/policy/

# Copy new management files
cp -r apache-cxf-{{NEW_VERSION}}/rt/management/src/main/java/org/apache/cxf/management/* \
      com.ibm.ws.org.apache.cxf.cxf.rt.management.3.2/src/org/apache/cxf/management/
```

### Deliverable:
- New {{LIBRARY_NAME}} {{NEW_VERSION}} policy and management files copied into bundles
- Files ready for Liberty overlay merge

---

## Step 5: Merge Changes (Liberty Change)

**Objective:** Re-apply Liberty-specific modifications to new {{LIBRARY_NAME}} {{NEW_VERSION}} policy and management files.

### Actions:

For each overlay file:

```bash
# Use vimdiff or your preferred merge tool for policy files
vimdiff com.ibm.ws.org.apache.cxf.cxf.rt.ws.policy.3.2/src/org/apache/cxf/ws/policy/PolicyEngine.java \
        apache-cxf-{{NEW_VERSION}}/rt/ws/policy/src/main/java/org/apache/cxf/ws/policy/PolicyEngine.java
```

### Critical Overlay Files:

1. **Policy Engine Files**
   - Liberty policy processing integration
   - Custom policy assertions

2. **Management MBean Files**
   - Liberty management integration
   - Custom monitoring hooks

3. **bus-extensions.txt**
   - Liberty extensions for policy and management

### Liberty Change Marking Example:

```java
// Liberty Change - Integrate with Liberty policy framework
@Override
protected void processPolicy(Policy policy) {
    // Apply Liberty-specific policy processing
    if (isLibertyPolicy(policy)) {
        applyLibertyPolicyRules(policy);
    }
    super.processPolicy(policy);
}
// End Liberty Change
```

### Deliverable:
- All overlay files merged with Liberty changes preserved
- All Liberty modifications marked with `// Liberty Change`
- Document any conflicts or issues

---

## Step 7: Compile Locally

**Objective:** Build all updated security bundles and verify compilation.

### Actions:

```bash
# Build policy/management bundles
./gradlew com.ibm.ws.org.apache.cxf.cxf.rt.ws.policy.3.2:build
./gradlew com.ibm.ws.org.apache.cxf.cxf.rt.ws.addr.3.2:build
./gradlew com.ibm.ws.org.apache.cxf.cxf.rt.management.3.2:build
./gradlew com.ibm.ws.org.apache.cxf.cxf.rt.features.logging.3.2:build
./gradlew com.ibm.ws.org.apache.cxf.rt.ws.mex.3.4.1:build

# Build Liberty security implementations
./gradlew com.ibm.ws.wssecurity.3.4.1:build
./gradlew io.openliberty.wssecurity:build
./gradlew com.ibm.ws.jaxws.security:build
./gradlew com.ibm.ws.jaxws.wsat:build
./gradlew com.ibm.ws.jaxws.clientcontainer.security:build
./gradlew io.openliberty.jaxws.wssecurity:build
```

### Common Compilation Issues:
- Policy API signature changes
- Deprecated security methods
- WSS4J dependency updates
- SAML processing API changes

### Deliverable:
- All 10 {{LIBRARY_NAME}} bundles compile successfully
- All 4 Liberty security implementation bundles compile successfully
- No compilation errors or warnings

---

## Step 8: Run FAT Tests Locally

**Objective:** Execute comprehensive security functional tests.

### Actions:

```bash
# Run extended JAX-WS tests
./gradlew com.ibm.ws.jaxws.2.2.webcontainer_fat_extended:buildandrun

# Run JAX-WS security tests
./gradlew io.openliberty.jaxws.security_fat:buildandrun
./gradlew io.openliberty.jaxws.security_fat.1:buildandrun
./gradlew io.openliberty.jaxws.security_fat.ssl:buildandrun

# Run WS-Security FAT tests (CRITICAL for security updates)
./gradlew com.ibm.ws.wssecurity_fat.wsscxf.1:buildandrun
./gradlew com.ibm.ws.wssecurity_fat.wsscxf.2:buildandrun
./gradlew com.ibm.ws.wssecurity_fat.wsscxf.3:buildandrun
./gradlew com.ibm.ws.wssecurity_fat.wsscxf.4:buildandrun
./gradlew com.ibm.ws.wssecurity_fat.wsscxf.5:buildandrun

# Run SAML security tests
./gradlew com.ibm.ws.wssecurity_fat.wsscxf.saml.1:buildandrun
./gradlew com.ibm.ws.wssecurity_fat.wsscxf.saml.2:buildandrun
./gradlew com.ibm.ws.wssecurity_fat.wsscxf.saml.3:buildandrun
./gradlew com.ibm.ws.wssecurity_fat.wsscxf.saml.4:buildandrun
./gradlew com.ibm.ws.wssecurity_fat.wsscxf.saml.5:buildandrun
./gradlew com.ibm.ws.wssecurity_fat.wsscxf.saml.6:buildandrun
```

### Security Test Coverage:
- Username token authentication
- X.509 certificate validation
- SAML token processing
- Encryption/decryption
- Digital signatures
- Timestamp validation
- Security policy enforcement
- SSL/TLS integration

### Deliverable:
- Test execution logs for all 15 security test suites
- Initial test results (pass/fail counts)
- List of any failing security tests

---

## Step 9: Iterate Through FAT Failures

**Objective:** Debug and fix security test failures.

### Actions:

```bash
# Analyze security test failures
grep "FAILED\|ERROR" build/com.ibm.ws.wssecurity_fat.wsscxf.*/output/*/results/*.xml

# View detailed security logs
less build/com.ibm.ws.wssecurity_fat.wsscxf.1/output/servers/*/logs/messages.log
less build/com.ibm.ws.wssecurity_fat.wsscxf.1/output/servers/*/logs/trace.log

# Re-run specific failing security test
./gradlew com.ibm.ws.wssecurity_fat.wsscxf.1:buildandrun --tests "com.ibm.ws.wssecurity.fat.specific.SecurityTest"
```

### Common Security Issues:

1. **Certificate Validation Changes**
   - Check certificate chain validation
   - Verify trust store configuration
   - Review certificate expiration handling

2. **Encryption Algorithm Updates**
   - Verify supported algorithms
   - Check algorithm strength requirements
   - Review cipher suite configuration

3. **Token Validation Modifications**
   - Check token lifetime validation
   - Verify token cache behavior
   - Review token replay detection

4. **SAML Processing Changes**
   - Verify SAML assertion validation
   - Check SAML token encryption
   - Review SAML signature validation

5. **Policy Enforcement Updates**
   - Check WS-SecurityPolicy processing
   - Verify policy assertion handling
   - Review policy alternative selection

### Security Debugging Process:
1. Identify failing security test
2. Review security-specific logs (messages.log, trace.log)
3. Check for security exceptions or warnings
4. Verify security configuration (server.xml)
5. Test with security trace enabled
6. Fix security overlay or configuration
7. Rebuild security bundles
8. Re-run security test
9. Verify security fix doesn't introduce regressions
10. Document security issue and resolution

### Deliverable:
- All 15 security FAT test suites passing
- Document all security issues found and fixes applied
- Update security overlay documentation if needed
- Verify no security regressions introduced

---

## Step 10: Local PR Review and Checklist

**Objective:** Self-review security changes and prepare for pull request.

### Security-Specific Pre-PR Checklist:

- [ ] All 10 {{LIBRARY_NAME}} security/policy bundles updated
- [ ] All 4 Liberty security implementation bundles updated
- [ ] All Liberty security overlays preserved and marked
- [ ] Security configurations preserved (ehcache, interceptors)
- [ ] All bundles compile successfully with no errors
- [ ] All 15 security FAT test suites passing (100% pass rate)
- [ ] No security regressions identified
- [ ] CVE fixes verified and documented
- [ ] Security policy enforcement tested
- [ ] Certificate validation tested
- [ ] Encryption/decryption tested
- [ ] SAML processing tested
- [ ] No new security warnings introduced
- [ ] Git commits follow AGENTS.md format
- [ ] Security changes documented in commit messages
- [ ] Self-review completed (security best practices)

### Git Commit Format:

```bash
git checkout -b cxf-{{NEW_VERSION}}-jaxws-security

git add dev/com.ibm.ws.org.apache.cxf.cxf.rt.ws.policy.3.2/
git add dev/com.ibm.ws.org.apache.cxf.cxf.rt.management.3.2/
git add dev/com.ibm.ws.wssecurity.*/
git add dev/io.openliberty.wssecurity/
git add dev/com.ibm.ws.jaxws.security/
git add dev/io.openliberty.jaxws.wssecurity/

git commit -m "Update {{LIBRARY_NAME}} to {{NEW_VERSION}} for JAX-WS security and policy bundles

- Updated cxfVersion from {{OLD_VERSION}} to {{NEW_VERSION}} in policy and management bundles
- Preserved Liberty policy and management overlays
- All 15 WS-Security FAT test suites passing
- Verified CVE fixes applied (CVE-XXXX-XXXX if applicable)
- No security regressions identified

Security testing completed:
- Username token authentication: PASS
- X.509 certificate validation: PASS
- SAML token processing: PASS
- Encryption/decryption: PASS
- Digital signatures: PASS
- Security policy enforcement: PASS

Co-authored-by-AI: IBM Bob 1.0.0 (Claude Sonnet 4.6)"

git push origin cxf-{{NEW_VERSION}}-jaxws-security
```

### Create Pull Request:
1. Go to GitHub repository
2. Create PR from your branch to main
3. Fill in PR template with security-specific details
4. **Important:** Tag PR with "security" label
5. Request review from security team member
6. Link to CVE issues if applicable

### Deliverable:
- Pull request created with security label
- All security checklist items verified
- Security testing results documented
- Ready for security-focused team review

---

## Timeline Estimate

- **Step 1:** 1 day - Review security release notes and CVEs
- **Step 2:** 0.5 days - Upload to Artifactory
- **Step 3:** 0.5 days - Update bnd.bnd files
- **Step 4:** 1.5 days - Identify security overlay changes
- **Step 5:** 0.5 days - Pull new security files
- **Step 6:** 2-3 days - Merge Liberty security changes
- **Step 7:** 1 day - Compile and fix errors
- **Step 8:** 2 days - Run all 15 security FAT tests
- **Step 9:** 3-4 days - Fix security test failures
- **Step 10:** 1 day - Security PR review and submission

**Total: 12-15 days**

---

## Security Best Practices

1. **Never disable security features to make tests pass**
2. **Always verify CVE fixes are properly applied**
3. **Test with multiple security configurations**
4. **Check for security warnings in logs**
5. **Verify backward compatibility with existing security configs**
6. **Document any security behavior changes**
7. **Test with both valid and invalid security credentials**
8. **Verify security policy enforcement**

---

## Support and Questions

Security-specific support:
1. Check with security team lead for security-related issues
2. Review {{LIBRARY_NAME}} security documentation
3. Check Liberty security Slack channels
4. Escalate security concerns immediately
5. Never commit code with known security vulnerabilities

---

## Success Criteria

✅ All 10 {{LIBRARY_NAME}} security/policy bundles updated
✅ All 4 Liberty security implementations updated
✅ All Liberty security overlays preserved
✅ All bundles compile successfully
✅ All 15 security FAT test suites passing
✅ No security regressions
✅ CVE fixes verified
✅ PR created with security label and approved
✅ Changes merged to main branch