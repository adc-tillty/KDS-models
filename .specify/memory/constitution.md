<!-- Sync Impact Report
  Version change: 0.0.0 → 1.0.0 (initial ratification)
  Added principles:
    - I. Unidirectional Data Flow
    - II. Single Source of Truth
    - III. Mandatory Layered Architecture
    - IV. Separation of Concerns
    - V. Dependency Injection
    - VI. Test Discipline
  Added sections:
    - Architecture Enforcement (layer rules, naming, dependency matrix)
    - Development Workflow
  Templates requiring updates:
    - .specify/templates/plan-template.md ✅ updated
    - .specify/templates/spec-template.md ✅ no changes needed
    - .specify/templates/tasks-template.md ✅ updated
    - .specify/templates/agent-file-template.md ✅ no changes needed (populated per-feature)
    - .specify/templates/checklist-template.md ✅ no changes needed
  Follow-up TODOs: none
-->

# Kitchen Display System Constitution

## Core Principles

### I. Unidirectional Data Flow

Data flows strictly downward through layers; events flow upward.

- User input occurs in Views and is forwarded to ViewModels via callbacks (Commands)
- ViewModels invoke UseCases or Repositories to mutate/fetch data
- Data changes propagate back to Views through reactive state (Riverpod providers)
- Views MUST NOT call Repositories or Services directly
- ViewModels MUST NOT call Services directly; they go through Repositories (or UseCases that use Repositories)

```
User Action → View → ViewModel → UseCase/Repository → Service
                                        ↓
State Update ← View ← ViewModel ← Repository ← Service Response
```

### II. Single Source of Truth

Every piece of domain data has exactly one authoritative owner.

- Repositories are the single source of truth for domain model data
- ViewModels are the single source of truth for UI state derived from that data
- Services are the single source of truth for raw external data access
- Duplication of truth across layers is forbidden; derived state MUST reference the authoritative source
- When multiple ViewModels need the same data, they MUST share the same Repository instance (via Riverpod providers)

### III. Mandatory Layered Architecture

All features MUST implement the full three-layer architecture without exception.

**UI Layer:**
- **View** (Widget): Renders UI, delegates all logic to its ViewModel
- **ViewModel** (StateNotifier/Notifier): Holds UI state, exposes Commands, transforms domain data for display

**Domain Layer:**
- **UseCase**: Encapsulates business logic that spans multiple Repositories or requires complex orchestration
- **Models**: Domain entities representing business concepts (NOT raw API DTOs)
- **Repository interfaces**: Abstract contracts defining data access; declared here, implemented in Data layer

**Data Layer:**
- **Repository implementations**: Concrete classes implementing domain-layer interfaces; coordinate one or more Services; handle caching, retry, error mapping
- **Service**: One service per external data source; responsible for raw I/O and deserialization only

Every feature MUST have all three layers present. Even simple features MUST define at minimum: a View, a ViewModel, a Model, a Repository interface + implementation, and a Service.

### IV. Separation of Concerns

Each class has exactly one responsibility; no layer bleeds into another.

- Views contain ONLY: widget composition, layout logic, animation, simple conditional visibility
- ViewModels contain ONLY: UI state management, data transformation for display, Command methods
- UseCases contain ONLY: cross-repository business logic, complex orchestration
- Repositories contain ONLY: data coordination, caching, error handling, model mapping
- Services contain ONLY: raw external data access and deserialization
- Navigation logic lives in the UI layer (Views or a Router), never in ViewModels or below

### V. Dependency Injection

All dependencies MUST be injected; no layer may instantiate its own dependencies.

- Use Riverpod providers for dependency injection throughout the app
- Services are provided as singleton or family providers
- Repositories receive Services via constructor injection (wired through Riverpod)
- UseCases receive Repositories via constructor injection
- ViewModels receive UseCases and/or Repositories via constructor injection
- Views receive ViewModels via Riverpod (ref.watch / ref.read)
- Concrete classes MUST depend on abstractions (Repository interfaces) from the Domain layer

**Dependency matrix (allowed references):**

| Component       | May depend on                          |
|-----------------|----------------------------------------|
| View            | ViewModel (via Riverpod)               |
| ViewModel       | UseCase, Repository interface, Model   |
| UseCase         | Repository interface, Model            |
| Repository impl | Service, Model                         |
| Service         | External packages, platform APIs only  |
| Model           | Nothing (pure data)                    |

**Forbidden:**
- Repository-to-Repository dependencies
- Service-to-Repository dependencies
- Any upward dependency (lower layer referencing upper layer)
- Circular dependencies of any kind

### VI. Test Discipline

All business logic MUST have corresponding tests.

- Unit tests are required for: ViewModels, UseCases, Repositories, Services
- Widget tests are required for Views with conditional rendering logic
- Integration tests are required for critical user journeys
- Dependencies MUST be mockable (guaranteed by Principle V: DI via interfaces)
- Tests MUST NOT depend on concrete Service implementations; mock at the Repository interface boundary
- Test files mirror source structure: `test/` parallels `lib/`

## Architecture Enforcement

### Directory Structure

```
lib/
├── features/
│   └── {feature_name}/
│       ├── ui/
│       │   ├── {feature}_view.dart
│       │   └── {feature}_view_model.dart
│       ├── domain/
│       │   ├── models/
│       │   │   └── {entity}.dart
│       │   ├── use_cases/
│       │   │   └── {action}_use_case.dart
│       │   └── repositories/
│       │       └── {entity}_repository.dart  (abstract interface)
│       └── data/
│           ├── repositories/
│           │   └── {entity}_repository_impl.dart
│           └── services/
│               └── {entity}_service.dart
├── core/
│   ├── models/        (shared domain models)
│   ├── services/      (shared services, e.g., auth, http client)
│   └── providers/     (shared Riverpod providers)
└── app.dart
```

### Naming Conventions

| Component            | Pattern                        | Example                    |
|----------------------|--------------------------------|----------------------------|
| View                 | `{Feature}View`                | `OrderQueueView`           |
| ViewModel            | `{Feature}ViewModel`           | `OrderQueueViewModel`      |
| Model                | `{Entity}`                     | `Order`, `MenuItem`        |
| UseCase              | `{Action}UseCase`              | `BumpOrderUseCase`         |
| Repository interface | `{Entity}Repository`           | `OrderRepository`          |
| Repository impl      | `{Entity}RepositoryImpl`       | `OrderRepositoryImpl`      |
| Service              | `{Entity}Service`              | `OrderService`             |
| Provider             | `{entity}{Type}Provider`       | `orderRepositoryProvider`  |

## Development Workflow

### Feature Development Process

1. Define domain Models first
2. Define Repository interface in the Domain layer
3. Implement Service (raw data access)
4. Implement Repository (using Service)
5. Implement UseCase (if cross-repository logic needed)
6. Implement ViewModel (using Repository/UseCase)
7. Implement View (using ViewModel)
8. Write tests for each component

### Code Review Gates

- All PRs MUST pass architecture compliance: correct layer separation, no forbidden dependencies
- All PRs MUST include tests for new business logic
- All PRs MUST follow the naming conventions above

## Governance

- This constitution supersedes all ad-hoc practices and personal preferences
- Amendments require: documented rationale, review of impact on existing code, migration plan for breaking changes
- All PRs and code reviews MUST verify compliance with these principles
- Violations MUST be resolved before merge; no "fix later" exceptions
- Use CLAUDE.md for runtime development guidance that supplements (but does not contradict) this constitution

**Version**: 1.0.0 | **Ratified**: 2026-03-05 | **Last Amended**: 2026-03-05
