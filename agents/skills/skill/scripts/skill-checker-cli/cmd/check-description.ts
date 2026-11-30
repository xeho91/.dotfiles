import { getEncoding } from "js-tiktoken";
import { Console, Effect } from "effect";
import { CliError, Command } from "effect/cli";

import { TOKEN_ENCODING } from "../arg/token-encoding.ts";
import { readSkill, SkillFileArgument } from "../arg/skill-file.ts";

export { checkDescriptionCmd };

const MAX_DESCRIPTION_CHARACTERS = 1_024;
const MAX_DESCRIPTION_TOKENS = 500;

const checkDescriptionCmd = Command.make(
	"check-description",
	{ file: SkillFileArgument },
	({ file }) =>
		Effect.gen(function* () {
			const { description } = yield* readSkill(file);
			const characterCount = Array.from(description).length;
			const tokenCount = getEncoding(TOKEN_ENCODING.O200K_BASE).encode(description).length;
			const passed =
				description.trim().length > 0 &&
				characterCount < MAX_DESCRIPTION_CHARACTERS &&
				tokenCount <= MAX_DESCRIPTION_TOKENS;

			yield* Console.log(
				[
					`file: ${file}`,
					`description characters: ${characterCount}`,
					`description tokens (${TOKEN_ENCODING.O200K_BASE}): ${tokenCount}`,
					`description: ${passed ? "pass" : "fail"}`,
				].join("\n"),
			);

			if (!passed) {
				const message =
					`Description must be non-empty, fewer than ${MAX_DESCRIPTION_CHARACTERS} characters, ` +
					`and no more than ${MAX_DESCRIPTION_TOKENS} tokens (${TOKEN_ENCODING.O200K_BASE}).`;

				return yield* Effect.fail(
					new CliError.UserError({
						cause: new Error(message),
						userMessage: message,
					}),
				);
			}
		}),
).pipe(Command.withDescription("Check the description field in a skill's YAML frontmatter"));
