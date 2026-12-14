# V's voice lines

How the AudioXL takes under `src/red4ext/plugins/AudioXL/sounds/Cyberbane` are made. Everything comes out of the
player's own install; nothing here is shipped but the finished OGGs.

Needs WolvenKit CLI 9.1.0 (with .NET 10), vgmstream-cli and ffmpeg.

1. **Pull the game's English words and voice maps** into an empty folder, then serialize them to JSON. Keep the base
   game and Phantom Liberty apart, since both have files with the same names:

   ```
   WolvenKit.CLI extract <game>\archive\pc\content\lang_en_text.archive  -o raw -r "subtitles.*\.json$"
   WolvenKit.CLI extract <game>\archive\pc\ep1\lang_en_text.archive      -o raw -r "subtitles.*\.json$"
   WolvenKit.CLI extract <game>\archive\pc\content\lang_en_voice.archive -o raw -r "voiceovermap.*\.json$"
   WolvenKit.CLI extract <game>\archive\pc\ep1\lang_en_voice.archive     -o raw -r "voiceovermap.*\.json$"
   WolvenKit.CLI convert serialize raw\base -o json_base
   WolvenKit.CLI convert serialize raw\ep1  -o json_ep1
   ```

2. **Index V's lines:** `python -I tools/voice/build_index.py json_base json_ep1 -o vlines.json`. About 18,000 lines,
   each with the female and male words and both takes.

3. **Match.** For an option V has no voice for, look through `vlines.json` for something V really says that means the
   same thing. Change the option's English text to those words (the tag in brackets can carry the rest, slots
   included), and list the key for translators in the changelog.

4. **Make the OGGs:** write `name|female take|male take` lines into a list and run
   `tools/voice/make_takes.ps1 -List takes.txt -Work <temp> -Out <sounds folder>`. It prints each take's length.

5. **Wire it:** a row per voice in `sounds.json`, and a line in `CBTalkVoiceForV` (Reactions/TalkVoice.reds) with the
   length the script printed.
