# PactSplit Build Rules 
- Keep pure math in p/bpsplit and stateful realm logic in r/pactsplit. 
- Validate basis points sum to 10000 with zero duplicate addresses. 
- Guard against int64 overflow and never silently drop ugnot or remainders. 
- Only touch files requested for the current step; verify with gno fmt, gno lint, and gno test.
