# Bug-fix patch — 12 November 2026

Apply this patch to the supplied Snucky_104 project, retaining its assets and other files. Save format/version is unchanged.

## Fixed

- Ambient traffic recovery now tests enabled, rotated collision hulls rather than fixed horizontal/vertical center-distance thresholds. This detects angled overlaps and avoids marking physically separate cars as overlapping. Existing rules preventing visible relocation remain in place.
- A cargo delivery lost during hospitalization is now persisted as failed. Saving waits for the streamed world rebuild so closing/reloading cannot restore the stale delivery.

Regression coverage was added for rotated traffic hulls, physically separated rotated neighbors, disabled hulls, and the actual cargo save after hospital respawn. The new traffic regression is included in the existing release runner.

## Verification and limits

Godot 4.6.3 on Linux was used. The traffic regression fails on the original overlap detector and passes with this patch. The existing six-location City 7 live test observed 3,600 samples, zero penetrations, and a longest stop of 18.2 seconds. The running game was also checked with graphics enabled for cargo offers, acceptance, loading, delivery, and hospitalization; the saved active delivery was empty after the hospital transition.

The exact City 7 pile-up in the supplied video was not reproduced, and the ambient-traffic change is not claimed to resolve that specific City 7 incident. An affected save and repeatable steps would help investigate it. Android hardware and the project's declared Godot 4.7 version were not tested. This is a focused bug-fix pass, not a guarantee that the entire game is bug-free.

## Release-check caveat

The full release checker is not green: repeated sweeps report intermittent ObjectDB/resource-in-use errors at process shutdown in different suites, despite passing gameplay assertions. The first sweep passed 35/37 suites; later sweeps with the new regression also retained shutdown-only failures. Isolated verbose reruns and the five focused cargo/traffic fixture reruns passed their gameplay assertions. A test-teardown-only experiment did not consistently remove the diagnostics and was reverted; strict error detection was not weakened. These shutdown diagnostics remain unresolved.
