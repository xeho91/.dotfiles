import type { TiktokenEncoding } from "js-tiktoken";

export { TOKEN_ENCODING };

const TOKEN_ENCODING = {
	GPT2: "gpt2",
	R50K_BASE: "r50k_base",
	P50K_BASE: "p50k_base",
	P50K_EDIT: "p50k_edit",
	CLI100K_BASE: "cl100k_base",
	O200K_BASE: "o200k_base",
} as const satisfies Record<string, TiktokenEncoding>;
