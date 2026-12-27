# WorkoutApplication: engineering guide

## Business requirements

Friends need a consistent way to share a workout and compare completed targets.

**Required outcome**: Keep the score for a group session separate from solo progress.

**Acceptance scenario**: Import a sample workout and join a group on a second test device. Complete a target once, refresh both devices and compare scores.

## Architecture

```mermaid
flowchart LR
    A["Workout URL"] ==> B["Flutter exercise view"] ==> C["Session scoring"] ==> D["Firebase group state"] ==> E["Results screen"]
```

**Implementation and design references**: [lib/main.dart](lib/main.dart) · [lib/group_workouts](lib/group_workouts) · [lib/firebase_validations](lib/firebase_validations)

**Design tradeoff**: Participants can reconnect at different times. Distinguish a pending score from a confirmed result.

## Software development lifecycle

This is a proposed change and release process. The checks below are acceptance criteria, not a historical test report.

1. **Plan**: Record the affected user journey and a reproducible example of the current behavior. Use the acceptance scenario above as the starting point.
2. **Design**: Identify the boundary that changes in the diagram. Describe the input, expected result and failure behavior before changing the implementation.
3. **Build**: Keep the change and its fixture together. Update the linked reference if the observable behavior changes.
4. **Verify**: Run flutter analyze and flutter test. Repeat the join and reconnect scenario with test accounts before distributing a build.
5. **Release and maintain**: Record the revision, environment and observed results. Recheck the acceptance scenario after publication. If it regresses, restore the last verified revision and attach the failing example to the follow-up issue.

## Future enhancements

These proposals are outside the current release commitment.

* **Next**: Offer a preview of imported targets before a session starts.
* **Later**: Add a rematch option that creates a fresh scoreboard while preserving prior results.

## Reuse

The [MIT license](LICENSE) covers original contributions by Rupeshwar Rao. Other contributors retain their rights. Third-party code, course materials, datasets, media and dependencies remain subject to their respective terms.
