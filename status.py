import sys
path, sid, status, notes = sys.argv[1:5]
lines = open(path).read().split('\n')
for i, l in enumerate(lines):
    if l.startswith(f'| {sid} '):
        cells = l.split(' | ')
        # | ID | scenario | expected | status | notes |
        cells[3] = status.ljust(len(cells[3]))
        cells[4] = notes.replace('|', '\\|') + ' |'
        lines[i] = ' | '.join(cells[:5])
        break
else:
    sys.exit(f'row {sid} not found')
open(path, 'w').write('\n'.join(lines))
