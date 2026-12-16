# Writing for Paddler

Write to the engineer using the product. Use “you” for instructions and “we” for engineering choices. Name the component that takes each action. Prefer a short example over a list of benefits.

## Vocabulary

- The **balancer** receives requests through the **inference service** and routes them to agents.
- An **agent** runs a copy of the model with llama.cpp. One **slot** handles one request at a time.
- The balancer and its agents form a **cluster**. Adding agents increases concurrency. Each agent needs enough memory for a copy of the model.
- Requests wait in the **queue**. Use **Buffered requests** when quoting the Dashboard. Preserve exact CLI, metric, UI and API names.
- Administrators use the **management service** to set the **desired state**. Agents connect to that service. Distinguish acceptance, loading and readiness.

## Examples and structure

Use sentence case and lead with the reader's goal. Name the prerequisites, show the steps, describe the expected result and link to a recovery path. Write about intended behavior. Report suspected bugs separately.

Start with the Qwen3 chat example and two slots on one machine. For scaling, use two named agents with four slots each. Keep inference on 8061 and management on 8060. Use 8062 for the optional web admin panel and 8070 for OpenAI compatibility. Explain any change in model, mode, address or process.

Keep one authoritative reference for fields and defaults. Link to it from task guides. Match examples to the documented release, keep historical release notes intact and preserve published article paths when reordering collections.
