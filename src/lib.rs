//! Prepare, answered by Prepared: whoever starts a Claude session asks the Claude Harness Nexus for the settings file to start it with.

mod generated {
    pub mod signal;
}

pub use generated::signal::*;

/// The contract's authored Logos.
pub const LOGOS: &str = include_str!("../logos/signal.logos");
