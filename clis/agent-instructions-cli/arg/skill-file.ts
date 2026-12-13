import { Effect, FileSystem, Schema } from "effect";
import { Argument, CliError } from "effect/cli";
import { parseDocument } from "yaml";

const Frontmatter = Schema.Struct({
	description: Schema.String,
});

export { SkillFileArgument, readSkill };

const SkillFileArgument = Argument.String("file").pipe(
	Argument.withSchema(Schema.NonEmptyString),
	Argument.withDescription("Path to the skill file to check"),
);

const readSkill = (file: string) =>
	Effect.gen(function* () {
		const fs = yield* FileSystem.FileSystem;
		const source = yield* fs.readFileString(file, "utf8").pipe(
			Effect.mapError(
				(cause) =>
					new CliError.UserError({
						cause,
						userMessage: `Could not read ${file}`,
					}),
			),
		);

		return yield* Effect.try({
			try: () => {
				const match = /^---[ \t]*\r?\n([\s\S]*?)\r?\n---[ \t]*(?:\r?\n|$)/u.exec(source);
				if (!match) {
					throw new Error("Expected YAML frontmatter at the start of the file");
				}

				const document = parseDocument(match[1], { prettyErrors: true });

				if (document.errors.length > 0) {
					throw document.errors[0];
				}

				const frontmatter = Schema.decodeUnknownSync(Frontmatter)(document.toJS());

				return {
					body: source.slice(match[0].length),
					description: frontmatter.description,
				};
			},
			catch: (cause) =>
				new CliError.UserError({
					cause,
					userMessage: `Could not parse skill frontmatter in ${file}`,
				}),
		});
	});
