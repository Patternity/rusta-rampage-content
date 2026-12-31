# The Morning After
Candidate content-only patch for the current Rusta Rampage content format (public v12, schema 2, engine 0.3.0 minimum).

- Copy assets/drawings/bodies/hungover_santa.rhai into the canonical content source.
- Register the contents of gameplay/body.json as bodies.hungover_santa in gameplay/moods.json.
- Insert gameplay/event.json as a new entry in gameplay/season.json events, before the winter event. This must not replace or discard existing events.
- Use the existing Santa decoration (santa) as the trophy, after confirming it supports event reward acquisition.
- Phase changes use normalized mood.rage and matching HP thresholds. All configured attacks are present in existing packs. The game supplies its standard face overlay.
- The dates use the existing MM-DD schema. Confirm inclusive same-day ranges and first-match/overlap behavior with winter (December 15 through January 15). If the engine cannot select the one-day event deterministically, resolve using the existing event-selection mechanism, or do not publish. The MM-DD format alone cannot restrict the event to 2027; remove the event from the next signed pack if this is a one-off.
- Run the existing content validator and a local smoke test for all three phases, date boundaries and winter behavior. Check face alignment and attack timings. The preview is a separate vector mockup, not an engine screenshot.
- Use the existing content-publishing/signing tool, preserving the stable free engine compatibility range. Do not edit the generated signed repository by hand, change the public key, disable signatures, or start a full release build.
- The private source repository was unavailable to the author; nothing has been published and the Rhai script has not been run in the actual game.
