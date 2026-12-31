// @ts-check
import { defineConfig } from 'astro/config';
import { env } from 'node:process';

export default defineConfig({
	site: env.SITE_URL ?? 'https://abmengg.com',
	base: env.BASE_PATH ?? '/',
	output: 'static',
	trailingSlash: 'always',
});
