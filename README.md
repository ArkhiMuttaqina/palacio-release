<p align="center">
  <img src="assets/wordmark.png" alt="Palacio" width="360">
</p>

**Project Palacio is a palace for your agentic harness.**

Build, manage, and orchestrate AI agents in one cohesive environment. Simple by default, powerful by design, and flexible by nature. Start with what just works, dive deep when you need control, and shape the system without boundaries. Powerful orchestration, effortless experience.

One place to chat with an agent, let it split work with helpers, and watch every step it takes. No separate runtime to set up.

---

## 🚧 Status: coming soon

No download yet. The first release is in progress; this repo will hold it once it ships.

## 🏗️ Where the build is at

The release build is compiling on an **Intel Atom dual-core with 2 GB of RAM**. That is not a bit, it is the actual machine. It works, it is just not in a hurry, so the first release is still a while out.

## 🍄 Meet Mozo

**Mozo is the harness behind Palacio, written from scratch.**

It has one job: running your agents reliably and visibly. It ships inside Palacio itself, so there is nothing extra to install, wire up, or keep in sync.

### Spawn time, same BYOK provider

| Harness | Time to spawn an agent |
| --- | --- |
| Mozo (built into Palacio) | mostly 1-3 seconds |
| Other CLIs under Palacio | 1-15 seconds |
| Paperclip, Openbot, Multica, and similar | can take longer |

Mozo ships inside Palacio, so there is no separate CLI process to start.

## ✨ What ships first

- 💬 **Just chat**: talk to your agent the way you would talk to a teammate
- 🌳 **Delegation**: one agent can split a task and hand pieces to helpers, or to a whole swarm
- 🔍 **Full visibility**: every step, tool call, and failure on the record, in order
- 🛑 **Stop on demand**: a run going sideways? Stop it and keep the transcript
- ⚖️ **Guardrails**: risky actions wait for your approval; the run holds its place until you decide

## 🦀 Built on Rust

Rust keeps the runtime small and the footprint low. The trade-off is build time, which is the whole story of the section above.

## 📦 Releases

Nothing yet. Watch this repo to get notified when the first release lands.

## 📄 License

Palacio is closed source and licensed to one person; an organization needs a separate written agreement. See [LICENSE](LICENSE).

---

*Built on Rust, patience, and a very slow compiler.*
