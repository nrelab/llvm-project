//! Stable, serialization-friendly protocol types shared by NRE build adapters.
//! Keep this crate independent of LLVM C++ internals.

use serde::{Deserialize, Serialize};

/// Schema version for persisted and streamed build events.
pub const PROTOCOL_VERSION: u32 = 1;

/// A stable identifier for one compiler invocation.
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct InvocationId(pub String);

/// Compiler identity without assuming a particular compiler implementation.
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct CompilerIdentity {
    pub name: String,
    pub version: String,
    pub target: Option<String>,
}

/// Event emitted by a compiler/build adapter.
#[derive(Debug, Clone, PartialEq, Serialize, Deserialize)]
#[serde(tag = "kind", rename_all = "snake_case")]
pub enum BuildEvent {
    InvocationStarted {
        id: InvocationId,
        compiler: CompilerIdentity,
    },
    InvocationFinished {
        id: InvocationId,
        exit_code: i32,
        duration_ms: u64,
    },
    Diagnostic {
        id: InvocationId,
        severity: String,
        message: String,
        file: Option<String>,
        line: Option<u32>,
        column: Option<u32>,
    },
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn event_round_trips_json() {
        let event = BuildEvent::InvocationFinished {
            id: InvocationId("compile-001".into()),
            exit_code: 0,
            duration_ms: 42,
        };
        let encoded = serde_json::to_string(&event).expect("serialize");
        let decoded: BuildEvent = serde_json::from_str(&encoded).expect("deserialize");
        assert_eq!(event, decoded);
    }
}
