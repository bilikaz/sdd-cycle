# Logging

**Rules.**

1. **Structured events, not sentences.** Log calls are `log.level(event, data?)`
   where `event` is dot-scoped snake_case (`anchor.unresolved`, `llm.heal`) and
   `data` is a flat object. Never interpolate values into the event string — sinks
   and tests need the fields, not a sentence to regex.
2. **Scoped children.** A component takes a logger and derives its scope via
   `child(scope)`; scopes join with dots (`review.post`). The join format is defined
   once and shared by every sink — essential duplication, not incidental.
3. **Logger is a port.** Components depend on the interface; sinks are adapters
   (console for humans/CI, in-memory for tests). Swapping or adding a sink touches
   only the logger folder.
4. **Raw streams get their own channel.** Live token/progress streams go through a
   dedicated `stream(chunk)` method that structured sinks may ignore — they must not
   pollute the event stream.
5. **Logs to stderr, payload to stdout** for CLI tools whose stdout is consumed
   (piped output, machine-read results).
6. **Tests assert on entries, not rendered text** — the in-memory sink records
   `{level, scope, event, data}`; assertions target those fields structurally.

## Observability failures

7. **Observability never fails the operation it observes.** Contain failures of optional logs, metrics
   and traces at their owning boundary. A mandatory action record is part of the operation, not optional
   telemetry: its failure follows the action's atomicity contract.
8. **An observability trail writes what it still knows.** Missing observer state is reported with the
   available context; it does not silently erase the record of the operation.

## Levels

9. **The level says whether the failure was predicted, and each level has one use.**

   | Level | Log it when | Why |
   |---|---|---|
   | `error` | Nobody planned for the failure, or a service the application calls is down. The call passes the thrown error when there is one. | Someone has to look. An `error` is what the project's error reporting receives; which reporter is plugged into the logger is the project's choice. |
   | `warn` | The code planned for the failure and dealt with it: a typed application error met in a catch, a request its client broke off, a start refused by its own check. | Nothing happened that the code did not expect. The log keeps the trail. |
   | `info` | An ordinary event worth finding later: a process starting, configuration resolved, a scheduled task's result. Never a failure. | It is what is read to work out what the system did and when. |
   | `debug` | Detail that helps only while one fault is hunted. | Always on, it would bury the rest. The level setting filters it out. |

10. **One catch, one decision.** Where a catch takes any error, the level depends on which one came: a typed
    application error or a request its client broke off is a `warn`; any other error, an outage of a service
    included, is an `error`. The level never depends on when or how often a failure happens: in a retry,
    a queue's loop or any other loop, the first time and the hundredth are treated the same. The logger
    decides: a catch hands the error to the logger's one call for a caught failure and writes no test of
    its own.
11. **A record that always takes one level against rule 10 states its reason** in a `@why` block at the call
    ([source comments](source-comments.md)).
12. **A failure that ends the process is reported once.** It is not lost because the process exits first, and
    it is not reported twice because the log record and the crash report repeat each other.
13. **The plan proposes the levels.** A task's implementation plan lists every log record the task adds or
    changes, with its level and the reason, so that a level is agreed before the code is written.
