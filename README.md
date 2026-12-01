# rwnd

Self-hostable durable execution runtime for AI agents. Every workflow step is journaled to a crash-safe write-ahead log before the workflow moves on, so a crashed run resumes at the interrupted step instead of starting over: completed LLM calls aren't paid for twice, and tool side effects aren't repeated. It runs as one binary with a data directory, and ships a Python SDK.

## License
Apache-2.0.
