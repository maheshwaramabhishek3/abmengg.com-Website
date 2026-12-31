import { readFile, writeFile } from 'node:fs/promises';
import { fileURLToPath } from 'node:url';
import sharp from 'sharp';

const iconSource = await readFile(new URL('../src/assets/new-logo-2025.png', import.meta.url));
const sizes = [16, 32, 48];
const images = await Promise.all(
	sizes.map((size) =>
		sharp(iconSource)
			.resize(size, size, { fit: 'contain', background: '#ffffff' })
			.flatten({ background: '#ffffff' })
			.png()
			.toBuffer(),
	),
);

const directory = Buffer.alloc(6 + sizes.length * 16);
directory.writeUInt16LE(0, 0);
directory.writeUInt16LE(1, 2);
directory.writeUInt16LE(sizes.length, 4);

let imageOffset = directory.length;
for (const [index, image] of images.entries()) {
	const entryOffset = 6 + index * 16;
	directory[entryOffset] = sizes[index];
	directory[entryOffset + 1] = sizes[index];
	directory.writeUInt16LE(1, entryOffset + 4);
	directory.writeUInt16LE(32, entryOffset + 6);
	directory.writeUInt32LE(image.length, entryOffset + 8);
	directory.writeUInt32LE(imageOffset, entryOffset + 12);
	imageOffset += image.length;
}

await writeFile(
	fileURLToPath(new URL('../public/favicon.ico', import.meta.url)),
	Buffer.concat([directory, ...images]),
);
await sharp(iconSource)
	.resize(180, 180, { fit: 'contain', background: '#ffffff' })
	.flatten({ background: '#ffffff' })
	.png()
	.toFile(fileURLToPath(new URL('../public/apple-touch-icon.png', import.meta.url)));

console.log('Generated logo-based 16, 32, and 48 px favicon.ico entries and a 180 px Apple touch icon.');
