//! Toolchain manifest primitives. Discovery and process execution are intentionally
//! not implemented until platform-specific behavior has contract tests.

use serde::Deserialize;

/// Minimal subset used to validate that a release is pinned to upstream.
#[derive(Debug, Deserialize)]
pub struct Manifest {
    pub schema_version: u32,
    pub upstream: Upstream,
}

#[derive(Debug, Deserialize)]
pub struct Upstream {
    pub repository: String,
    pub branch: String,
    pub commit: String,
}

impl Manifest {
    /// Reject placeholder commits; release automation must never ship an unpinned fork.
    pub fn validate_release_pin(&self) -> Result<(), &'static str> {
        if self.schema_version != 1 {
            return Err("unsupported manifest schema");
        }
        if self.upstream.commit.len() != 40
            || !self.upstream.commit.bytes().all(|byte| byte.is_ascii_hexdigit())
        {
            return Err("upstream.commit must be a 40-character hexadecimal SHA");
        }
        Ok(())
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn scaffold_manifest_is_not_release_pinned() {
        let manifest: Manifest =
            toml::from_str(include_str!("../../../../manifest/toolchain.toml"))
                .expect("manifest parses");
        assert!(manifest.validate_release_pin().is_err());
    }
}
