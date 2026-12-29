# Upgrades

## 0.4.0 — Logos

The Prepare declaration and checker now use Logos Zero 55.0.0. Rust
consumers of the declaration constant must use `LOGOS` in place of `ETHOS`.
There is no Signal shape, archive, or greeting change from 0.3.0.

## 0.3.0 — Prepare on the shared Harness contract

Prepare takes Harness Nexus Library 1.3.1 and its shared Signal, Datom Codec
and Protos pins. The library still supplies `FilePath`; Prepare does not
import Flow directly.

The authored contract still takes `Prepare` and answers with
`Prepared(Option<FilePath>)`. Ethos Zero 54.0.0 generates a namespace digest
that includes the Harness library's digest. The previous release did not
supply a digest or a greeting. On a transport that greets, use the matched
contract at both ends. The legacy Claude Prepare socket itself uses
length-prefixed rkyv archives, without a greeting.

The new Prepare greeting is `-9039892436877130897`, equal to the Prepare
namespace digest. Independently built old and new probes emitted identical
length-prefixed bytes for `Prepare`, `Prepared(None)`, and
`Prepared(Some(FilePath))`, and each read the other's frames.
