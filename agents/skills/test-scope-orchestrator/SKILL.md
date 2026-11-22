---
name: Test Scope Orchestrator
description: >-
  Use this skill when a user asks which test coverage a change needs
  and may want the tests implemented.
  Run test-scope selection first,
  then route approved implementation to the matching test-writing skill.
subagent: true
---

# Test Scope Orchestrator

Coordinate test-scope selection and test implementation.
Use the specialist skills for their decisions and test-writing guidance.

## Workflow

1. Load and follow `choose-test-scope`.
   Give it the behavior or code change under review.
   Do not start test implementation before it completes its decision process.

2. Follow its agreement process.
   Show its decision report and ask the user to agree, partly agree,
   or disagree.
   If the user partly agrees or disagrees, get clarification and repeat
   scope selection until the user agrees or ends the discussion.
   Let `choose-test-scope` record the final decision and feedback.

3. Route the agreed decision.
   - `No new test`: stop after the scope skill records the outcome.
   - `Other: <test_type>`: explain why the available writing skills do not
     cover that type, then stop.
   - `Unit`: continue to the implementation gate.
   - `Integration`: continue to the implementation gate.

4. Check for an implementation request.
   Write tests only when the user has both agreed with the recommendation
   and requested implementation.
   The implementation request may come before or after agreement.
   If the user has not requested implementation, stop after agreement.

5. Invoke only the matching writer.
   - For `Unit`, load and follow `write-unit-tests`.
   - For `Integration`, load and follow `write-integration-tests`.
   Do not invoke both writers for one decision.

6. Respect the writer's safety checks.
   If the writer finds that existing coverage is sufficient,
   or that the risk needs a different test scope, follow its stop or
   re-selection instructions.
   Do not bypass its implementation gate or weaken its test requirements.

## Boundaries

- Do not choose a test level yourself. Use `choose-test-scope`.
- Do not write tests before user agreement and an implementation request.
- Do not combine unit and integration work under one scope decision.
- Do not treat agreement alone as a request to implement tests.
