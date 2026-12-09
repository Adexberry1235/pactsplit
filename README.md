# PactSplit

Split validation, pact tracking, and settlement accounting on Gno.land for Gnome Tavern.

PactSplit separates deterministic basis-point split math from pact state and markdown views so payout rules stay auditable and easy to test.

## Architecture

- `p/bpsplit`: Pure package handling split validation (non-empty, valid basis points, total summing to 10,000 bps) and integer payout/remainder calculation.
- `p/pactcore`: Core store for creating pacts, toggling active status, previewing payouts, recording settlements, and rendering markdown views for `/`, `/pact/<id>`, and `/settlement/<id>`.
- `r/pactsplit`: Realm package files (`pactsplit.gno`, `pactsplit_test.gno`) and module config (`gno.mod`, `gnomod.toml`).

## Test Commands

Run from `C:\Users\HP\pactsplit`:

```cmd
gno test -root-dir C:\Users\HP\gno -v .\p\bpsplit
gno test -root-dir C:\Users\HP\gno -v .\p\pactcore