# Observation protocol

Decision responses use schema `sts2-cli.observation.v1` and include:

- `observation_mode`: the information policy used for the response.
- `observation_checksum`: SHA-256 of canonical JSON for the complete response,
  excluding the checksum field itself.

The checksum detects action-replay divergence. Replays must also pin the
unpatched game DLL hash because observations from different game builds are not
expected to match.

## Human mode

`human` is the default. It exposes information available through the game UI.
Combat observations include the contents of the draw, discard, and exhaust
piles. The draw-pile array is sorted by visible card data rather than engine
order, preventing its JSON order from leaking the next draw.

The hand remains ordered and indexed because hand position is visible and is
used to select cards.

## Authoritative mode

`authoritative` includes the complete human projection and adds
`authoritative_piles`, whose arrays preserve the engine's internal pile order.
This mode is intended for deterministic debugging, replay validation, and
privileged training experiments. It must not be used for human-information
evaluations.

Choose a mode when starting or loading a run:

```json
{"cmd":"start_run","character":"Ironclad","seed":"example","observation_mode":"human"}
```

```json
{"cmd":"load_save","path":"run.json","observation_mode":"authoritative"}
```
