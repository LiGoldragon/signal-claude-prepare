//! Prepare, answered by Prepared: whoever starts a Claude session asks the Claude Harness Nexus for the settings file to start it with.

mod generated {
    pub mod signal;
}

pub use generated::signal::*;

/// The contract's authored Ethos.
pub const ETHOS: &str = include_str!("../ethos/signal.ethos");
