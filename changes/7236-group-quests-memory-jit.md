---
section: contributors
---
- The group quests memory test turns LuaJIT's JIT off before it reads: with
  it on, the reading was the JIT's traces, and the test failed in some of
  its runs under an interpreter the addon tests accept (#7236).
