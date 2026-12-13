#!/usr/bin/env node

import packageJson from "./package.json" with { type: "json" };

import { NodeRuntime, NodeServices } from "@effect/platform-node";
import { Effect } from "effect";
import { Command } from "effect/cli";

import { checkBodyCmd } from "./cmd/check-body.ts";
import { checkDescriptionCmd } from "./cmd/check-description.ts";

NodeRuntime.runMain(
	Command.run(
		Command.make("agent-instructions-cli").pipe(
			Command.withSubcommands([checkDescriptionCmd, checkBodyCmd]),
			Command.withDescription("Run deterministic checks on an agent skill"),
		),
		{ version: packageJson.version },
	).pipe(Effect.provide(NodeServices.layer)),
);
