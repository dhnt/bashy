# Sprint 962 integration plan

1. Preserve the shared checkout changes and verify each dependency against published history. Keep prior research private.
2. Align Yoke consumers and Bashy in dependency order. Verify the workspace and standalone builds.
3. Reproduce Go failures, repair their causes and rerun affected tests. Validate the restricted route within the existing subscription only.
4. Record remaining failures and verify published commits. No release or installation.

## Verification

Umbrella `c41e59f0` pins Bashy `85808017`, Ycode `f65c4e6d`, Outpost
`7436e0c` and Yoke `2ae682e0`. All 65 sibling requirements agree.

- `bashy go -C bashy test -p 3 -timeout 35m -v ./...` passed in all 44
  packages with tests. The run recorded 2,586 top-level passes and 41
  top-level skips. Allow enough time for the full agentos package, which
  took about 17 minutes here.
- The GNU Bash 5.3 suite passed 86 of 86 using fixture revision `e338086`.
- The seven sprint-driver scenarios passed. The queue fixture checks the
  remote completion records. A separate staged-file check verified that
  committing a sprint record left unrelated work staged.
- The [named profile check](named-command-profiles.md#live-subscription-check)
  covered an actual OpenCode coding-plan turn. The local recorder covered
  delegation and revocation.
