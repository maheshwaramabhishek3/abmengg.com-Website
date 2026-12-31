import { readFile, stat } from 'node:fs/promises';
import { join } from 'node:path';
import { fileURLToPath } from 'node:url';
import sharp from 'sharp';

const frontendRoot = fileURLToPath(new URL('../', import.meta.url));
const photoPath = join(frontendRoot, 'src', 'assets', 'surveying-site.jpg');
const logoPath = join(frontendRoot, 'src', 'assets', 'new-logo-2025.png');
const overlayPath = join(frontendRoot, 'src', 'assets', 'social-card.svg');
const outputPath = join(frontendRoot, 'public', 'social-card.jpg');

const photo = await sharp(photoPath)
	.rotate()
	.resize(1200, 630, { fit: 'cover', position: 'right' })
	.toBuffer();
const logo = await sharp(logoPath)
	.resize(96, 96, { fit: 'contain' })
	.png()
	.toBuffer();

await sharp(photo)
	.composite([
		{ input: await readFile(overlayPath), left: 0, top: 0 },
		{ input: logo, left: 72, top: 66 },
	])
	.jpeg({ quality: 88, mozjpeg: true })
	.toFile(outputPath);

const metadata = await sharp(outputPath).metadata();
if (metadata.width !== 1200 || metadata.height !== 630 || metadata.format !== 'jpeg') {
	throw new Error('Social card must be a 1200x630 JPEG.');
}

const { size } = await stat(outputPath);
console.log(`Generated public/social-card.jpg (${(size / 1024).toFixed(1)} KB).`);
