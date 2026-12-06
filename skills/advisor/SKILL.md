---
name: advisor
description: Use only when the user explicitly invokes advisor for one fresh, independent second opinion on a question or decision.
disable-model-invocation: true
---

# Advisor

Identify the question the user wants answered. Start one fresh advisor with independent context and a model capable of the reasoning the decision requires. If the available advisor would inherit this conversation or you cannot obtain an independent response, tell the user.

Write a standalone brief in your own words. Give the advisor the goal, constraints, relevant evidence on all sides, uncertainties, and the question to decide. Include primary sources it needs to check. Leave out your recommendation, your reasoning toward it, other agents’ verdicts, and copied conversation history.

Ask the advisor to challenge assumptions, give its own conclusion and reasons, and identify evidence that could change its mind. Wait for its answer. Report its view first, then explain where you agree or disagree and why. If it changed your mind, say what changed it. Leave the decision and any follow-up action with the user.
