"""Generate localized text files, validate the release folder and build a local preview."""
import csv
import json
from pathlib import Path
import re
import subprocess
import zipfile

here = Path(__file__).resolve().parent
base = here.parents[1] / 'screenshots' / 'store-p0'
upload = base / 'upload'
with (here / 'metadata.psv').open(encoding='utf-8') as fp:
    rows = list(csv.DictReader(fp, delimiter='|'))
locales = {r['locale'] for r in rows}
assert len(rows) == len(locales) == 23
assert {d.name for d in (upload / 'screenshots').iterdir() if d.is_dir()} == locales
names = ['label', 'additives', 'calories', 'day', 'processing', 'duels']
dimensions = {1320: 2868, 1206: 2622}
files = []
for row in rows:
    code = row['locale']
    assert 0 < len(row['name']) <= 30 and 0 < len(row['subtitle']) <= 30, code
    keywords = row['keywords']
    terms = keywords.casefold().split(',')
    assert len(keywords.encode()) <= 100 and len(terms) == len(set(terms)), code
    assert all(len(term) >= 2 and term.strip() == term for term in terms), code
    if code == 'ja':
        assert row['name'] == '配料探偵 - 原材料とカロリーをチェック'
    meta = upload / 'metadata' / code
    meta.mkdir(parents=True, exist_ok=True)
    for field in ('name', 'subtitle', 'keywords'):
        path = meta / (field + '.txt')
        path.write_text(row[field], encoding='utf-8')
        files.append(path)
    folder = upload / 'screenshots' / code
    images = [folder / f'{w}-{i:02d}-{name}.jpg'
              for w in dimensions for i, name in enumerate(names, 1)]
    assert set(images) == set(folder.glob('*.jpg')), code
    props = subprocess.check_output(['sips', '-g', 'pixelWidth', '-g', 'pixelHeight', '-g', 'format', '-g', 'profile', '-g', 'hasAlpha', *images], text=True)
    for image in images:
        width = int(image.name.split('-')[0])
        block = props.split(str(image)+'\n', 1)[1].split('\n/', 1)[0]
        for field, expected in [('pixelWidth', width), ('pixelHeight', dimensions[width]),
                                ('format', 'jpeg'), ('hasAlpha', 'no'), ('profile', 'sRGB')]:
            assert re.search(rf'{field}: {expected}', block), image
    files.extend(images)
with (upload / 'metadata.csv').open('w', encoding='utf-8-sig', newline='') as fp:
    writer = csv.DictWriter(fp, fieldnames=rows[0].keys())
    writer.writeheader()
    writer.writerows(rows)
(upload / 'index.html').write_text((here / 'preview.html').read_text().replace(
    '/*DATA*/', json.dumps(rows, ensure_ascii=False)), encoding='utf-8')
files.extend([upload/'metadata.csv', upload/'index.html'])
bundle = base / 'IngredientDetective-AppStore.zip'
with zipfile.ZipFile(bundle, 'w', compression=zipfile.ZIP_STORED) as z:
    for path in sorted(files):
        z.write(path, path.relative_to(upload))
with zipfile.ZipFile(bundle) as z:
    assert z.testzip() is None and len(z.namelist()) == 347
print('Verified 23 locales, 69 text fields, 276 JPEGs, CSV, preview and ZIP.')
