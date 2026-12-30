"""Check relative imports, asset paths, native metadata and stale identifiers."""
from pathlib import Path
import re
import json
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parent.parent
issues = []
for f in ROOT.rglob('*.dart'):
    for imp in re.findall(r"^import\s+['\"]([^'\"]+)['\"]", f.read_text(), re.M):
        if imp.startswith('package:grab_job_search/'):
            target = ROOT / 'lib' / imp.split('/', 1)[1]
        elif imp.startswith(('package:', 'dart:')):
            continue
        else:
            target = f.parent / imp
        if not target.is_file():
            issues.append(f'{f.relative_to(ROOT)}: missing import {imp}')
for pattern in ['*.xml', '*.plist', '*.storyboard', '*.xcscheme', '*.xcworkspacedata', '*.svg']:
    for f in ROOT.rglob(pattern):
        if 'build' in f.parts or 'Pods' in f.parts:
            continue
        try:
            ET.parse(f)
        except Exception as error:
            issues.append(f'{f}: {error}')
for f in ROOT.rglob('*.json'):
    if 'build' in f.parts or 'Pods' in f.parts:
        continue
    try:
        json.loads(f.read_text())
    except Exception as error:
        issues.append(f'{f}: {error}')
for name in ['app_icon.png', 'mark.png', 'mark.svg', 'logo_lockup.png']:
    if not (ROOT / 'assets/branding' / name).exists():
        issues.append('Missing brand asset: ' + name)
for style in ['Regular', 'Medium', 'SemiBold', 'Bold']:
    if not (ROOT / 'assets/fonts' / f'Inter-{style}.ttf').exists():
        issues.append('Missing Inter font: ' + style)
for f in (ROOT/'lib').rglob('*.dart'):
    if re.search(r'hrmaster\.co\.uk|com\.hrmaster|com\.faitmaison|AIza[A-Za-z0-9_-]{25}', f.read_text(), re.I):
        issues.append('Old identifier or credentials: ' + str(f))
pbx = (ROOT/'ios/Runner.xcodeproj/project.pbxproj').read_text()
ids = set(re.findall(r'^\s*([A-F0-9]{24})\s*(?:/\*.*?\*/\s*)?=\s*\{', pbx, re.M))
refs = set(re.findall(r'\b[A-F0-9]{24}\b', pbx))
if refs - ids:
    issues.append('Unresolved Xcode identifiers: ' + str(refs - ids))
if issues:
    raise SystemExit('\n'.join(issues))
print('PASS: relative imports, native XML/JSON, brand assets, fonts, old-ID scan, Xcode references.')
print('This does not compile or run Flutter. Run flutter analyze and flutter test separately.')
