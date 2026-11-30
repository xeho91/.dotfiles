import { Console, Effect } from "effect";
import { Argument, CliError, Command } from "effect/cli";
import { getEncoding } from "js-tiktoken";

import { readSkill, SkillFileArgument } from "../arg/skill-file.ts";
import { TOKEN_ENCODING } from "../arg/token-encoding.ts";

export { checkBodyCmd };

const MAX_LINES = 500;
const MAX_TOKENS = 5_000;

const TokenEncodingArgument = Argument.Literals("encoding", Object.values(TOKEN_ENCODING)).pipe(
	Argument.withDefault(TOKEN_ENCODING.O200K_BASE),
	Argument.withDescription("Token encoding to use"),
);

const checkBodyCmd = Command.make(
	"check-body",
	{
		file: SkillFileArgument,
		"token-encoding": TokenEncodingArgument,
	},
	({ file, "token-encoding": tokenEncoding }) =>
		Effect.gen(function* () {
			const { body } = yield* readSkill(file);
			const { report, exceeded } = yield* Effect.try({
				try: () => {
					const tokenizer = getEncoding(tokenEncoding);
					const lines = body.split(/\r\n|\n|\r/);
					if (lines.at(-1) === "" && lines.length > 1) {
						lines.pop();
					}

					const lineCount = body.length === 0 ? 0 : lines.length;
					const tokenCount = tokenizer.encode(body).length;
					const exceeded = [
						lineCount >= MAX_LINES ? `${MAX_LINES} lines` : undefined,
						tokenCount >= MAX_TOKENS ? `${MAX_TOKENS} tokens` : undefined,
					].filter((limit) => limit !== undefined);

					return {
						exceeded,
						report: [
							`file: ${file}`,
							`section: body`,
							`token encoding: ${tokenEncoding}`,
							`lines: ${lineCount}`,
							`words: ${body.trim() === "" ? 0 : body.trim().split(/\s+/u).length}`,
							`characters: ${Array.from(body).length}`,
							`bytes: ${Buffer.byteLength(body, "utf8")}`,
							`tokens: ${tokenCount}`,
							`size: ${exceeded.length === 0 ? "pass" : "fail"}`,
						].join("\n"),
					};
				},
				catch: (cause) =>
					new CliError.UserError({
						cause,
						userMessage: `Could not check skill body in ${file}`,
					}),
			});

			yield* Console.log(report);

			if (exceeded.length > 0) {
				const message = `Size limit reached: ${exceeded.join(", ")}`;

				return yield* Effect.fail(
					new CliError.UserError({
						cause: new Error(message),
						userMessage: message,
					}),
				);
			}
		}),
).pipe(Command.withDescription("Check the Markdown body, excluding YAML frontmatter"));
