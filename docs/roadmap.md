# Roadmap

The roadmap is organized by observable JVM behavior rather than by code volume.

## Foundation

- [x] AI-native repository operating contract
- [x] Reproducible Gradle bootstrap
- [x] JUnit and JMH project foundation
- [x] GitHub issue, PR, and CI templates
- [ ] First human-authored hypothesis
- [ ] First local benchmark result

## Suggested labs

1. Autoboxing and allocation
2. JIT warm-up and compilation thresholds
3. Escape analysis and scalar replacement
4. Method inlining
5. Dead-code elimination and constant folding
6. Allocation rate and garbage-collection pressure
7. Collection iteration and cache locality
8. Synchronization and contention
9. False sharing
10. Thread-pool sizing
11. Service-level profiling with Spring Boot

Each new lab should be created from an issue and implemented as a complete vertical slice.
