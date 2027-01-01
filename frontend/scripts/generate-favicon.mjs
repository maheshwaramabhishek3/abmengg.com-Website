import { readFile, writeFile } from 'node:fs/promises';
import { fileURLToPath } from 'node:url';
import sharp from 'sharp';

const iconSource = await readFile(new URL('../src/assets/favicon-source.jpg', import.meta.url));
const sizes = [16, 32, 48, 64, 128, 256];
const sourceCrop = { left: 55, top: 70, width: 1490, height: 1490 };
const circleMask = (size) =>
	Buffer.from(
		`<svg width="${size}" height="${size}" viewBox="0 0 ${size} ${size}"><circle cx="${size / 2}" cy="${size / 2}" r="${size / 2}" fill="#fff"/></svg>`,
	);
const renderIcon = (size) =>
	sharp(iconSource)
		.extract(sourceCrop)
		.resize(size, size, { fit: 'contain', background: '#ffffff' })
		.flatten({ background: '#ffffff' })
		.composite([{ input: circleMask(size), blend: 'dest-in' }])
		.png();
const images = await Promise.all(
	sizes.map((size) => renderIcon(size).toBuffer()),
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
await renderIcon(180).toFile(fileURLToPath(new URL('../public/apple-touch-icon.png', import.meta.url)));

console.log('Generated circular white-background logo favicons from 16 to 256 px plus a 180 px Apple touch icon.');
