import type { AssistantMessage } from "@earendil-works/pi-ai";
import type { ExtensionAPI } from "@earendil-works/pi-coding-agent";

type State = "DONE" | "FAILED_ERROR" | "FAILED_LENGTH" | "FAILED_ABORTED" | "QUIET" | "RUNNING";

const QUIET_MS = Number(process.env.PI_DELEGATE_QUIET ?? 180) * 1000;
const CHECK_IN_MS = 600_000;

export default function (pi: ExtensionAPI) {
  let lastMessage: AssistantMessage | undefined;
  let calls: string[] = [];
  const runningTools = new Map<string, string>();
  let lastActivity = 0;
  let lastReport = 0;
  let timer: ReturnType<typeof setInterval> | undefined;

  const report = (state: State, text: string) => pi.appendEntry("delegate", { state, text });
  const touch = () => {
    lastActivity = Date.now();
  };
  const tick = () => {
    const now = Date.now();
    const quiet = now - Math.max(lastActivity, lastReport) >= QUIET_MS;
    if (!quiet && now - lastReport < CHECK_IN_MS) return;
    lastReport = now;

    const source = [...runningTools.values()].join(", ") || "the model";
    const seconds = Math.round((now - lastActivity) / 1000);
    report(
      quiet ? "QUIET" : "RUNNING",
      [`last output ${seconds}s ago, waiting for: ${source}`, `tool calls: ${calls.length}, latest:`, ...calls.slice(-3)].join("\n"),
    );
  };

  pi.on("agent_start", () => {
    touch();
    if (timer) return;
    lastMessage = undefined;
    calls = [];
    lastReport = lastActivity;
    timer = setInterval(tick, 1000);
  });
  pi.on("message_update", touch);
  pi.on("message_end", (event) => {
    if (event.message.role === "assistant") lastMessage = event.message;
  });
  pi.on("tool_execution_start", (event) => {
    const call = `${event.toolName} ${JSON.stringify(event.args)}`.slice(0, 160);
    calls.push(call);
    runningTools.set(event.toolCallId, call);
  });
  pi.on("tool_execution_update", touch);
  pi.on("tool_execution_end", (event) => {
    touch();
    runningTools.delete(event.toolCallId);
  });
  pi.on("agent_settled", (event) => {
    clearInterval(timer);
    timer = undefined;

    let state: State = "FAILED_ERROR";
    if (event.aborted) state = "FAILED_ABORTED";
    else if (lastMessage?.stopReason === "stop") state = "DONE";
    else if (lastMessage?.stopReason === "length") state = "FAILED_LENGTH";

    const text = lastMessage?.content.filter((part) => part.type === "text").map((part) => part.text) ?? [];
    report(state, [lastMessage?.errorMessage, ...text].filter(Boolean).join("\n"));
  });
}
