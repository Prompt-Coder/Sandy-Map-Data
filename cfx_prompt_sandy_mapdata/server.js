const fs = require('fs');
const path = require('path');

const resourceName = GetCurrentResourceName();
const resourcePath = GetResourcePath(resourceName);
const resourceStreamPath = path.join(resourcePath, 'stream_enhanced');

const walk = (dir) => fs.readdirSync(dir, { withFileTypes: true }).flatMap((file) => file.isDirectory() ? walk(path.join(dir, file.name)) : path.join(dir, file.name));

const resources = [];
// Enhanced: RegisterResourceAsset only accepts 'stream/' paths, so nothing is re-registered here.
const streamFiles = [];

for (const streamFile of streamFiles) {
	const relativePath = path.relative(resourcePath, streamFile);
	const baseName = path.basename(streamFile);
	const cacheString = RegisterResourceAsset(resourceName, relativePath);

	resources.push({
		fileName: baseName,
		cacheString,
	});
}

const resourcesDto = JSON.stringify(resources);

onNet('requestVertexHubResources/cfx_prompt_sandy_mapdata', () => {
	emitNet('registerVertexHubResources/cfx_prompt_sandy_mapdata', source, resourcesDto);
});
