#!/usr/bin/env node

/**
 * Generate D2 Design Tokens for Docusaurus
 * 
 * Generates docs/diagrams/shared/design-tokens.d2 from theme-config.json
 * 
 * Usage:
 *   pnpm run d2:theme:light
 *   pnpm run d2:theme:dark
 *   node scripts/generate-d2-theme.js --theme catppuccin-mocha
 */

const fs = require('fs');
const path = require('path');

// Theme configuration
const themesConfig = require('./theme-config.json');

function generateD2Theme(themeName, theme) {
  const varsString = Object.entries(theme.colors)
    .map(([key, value]) => `  ${key}: "${value}"`)
    .join('\n');

  const d2Content = `# design-tokens.d2
# Auto-generated from theme-config.json
# Theme: ${theme.label}
# Generated: ${new Date().toISOString()}
# 
# DO NOT EDIT MANUALLY
# To regenerate, run: pnpm run d2:theme:${themeName}

vars: {
${varsString}

  # === SPACING ===
  pad-xs: "4"
  pad-sm: "8"
  pad-md: "12"
  pad-lg: "16"
  pad-xl: "24"
  
  # === BORDERS ===
  border-radius-sm: "4"
  border-radius-md: "6"
  border-radius-lg: "8"
  
  border-weight: "1px"
  border-weight-thick: "2px"
  
  border-color: "\${neutral-300}"
  border-color-primary: "\${primary}"
  border-color-danger: "\${danger}"
  
  # === BORDER STYLES ===
  border-solid: "1px solid \${border-color}"
  border-solid-primary: "2px solid \${border-color-primary}"
  border-dashed: "2px dashed \${border-color}"
  
  # === TYPOGRAPHY ===
  font-size-xs: "11px"
  font-size-sm: "12px"
  font-size-base: "14px"
  font-size-lg: "16px"
  font-size-xl: "20px"
}`;

  return d2Content;
}

function main() {
  const args = process.argv.slice(2);
  const themeIndex = args.indexOf('--theme');
  const themeName = themeIndex !== -1 ? args[themeIndex + 1] : 'light';

  if (!themesConfig[themeName]) {
    console.error(`❌ Theme "${themeName}" not found in theme-config.json`);
    console.log('Available themes:', Object.keys(themesConfig).join(', '));
    process.exit(1);
  }

  const theme = themesConfig[themeName];
  const d2Content = generateD2Theme(themeName, theme);
  
  // Output to docs/diagrams/shared/design-tokens.d2
  const designTokensPath = path.join(
    __dirname,
    '../docs/diagrams/shared/design-tokens.d2'
  );

  // dir must exist
  const dir = path.dirname(designTokensPath);
  if (!fs.existsSync(dir)) {
    fs.mkdirSync(dir, { recursive: true });
  }

  fs.writeFileSync(designTokensPath, d2Content);
  console.log(`✅ Generated design-tokens.d2`);
  console.log(`   Theme: ${theme.label}`);
  console.log(`   File: ${designTokensPath}`);
}

main();