#!/usr/bin/env python3
"""Verify pinned text and extract cited definitions. This is NOT a Lean checker."""
import argparse
import hashlib
import json
from pathlib import Path
import re
import sys
from urllib.request import urlopen


REV = '9924a353b78b2920c20fdf585ae0e302d6206451'
PIN = {
    'Challenge.lean': '7192667d9446d5714487fb3907e57df3184e74b949f0810ab0477fc7f0b54e1d',
    'comparator.json': 'ed38cb3f4b485b1110c11b77529d609d00f75b31283bc1e75ced2452e8e7b18e',
    'Results/Main.lean': '599bf0ba865b92d95304347f4a60b05341647eb760510a9b2c9b4d1a0bef1cca',
    'Results/All.lean': '5e06307a29007d5d3f038dfef0f72e837328d366117ba50e7fd69474e2d4022d',
    'lean-toolchain': 'd5edba4e4b8faad9c1baeadb265716d20d03be4d1a2647dc5e35b0c0325bea7b',
    'lake-manifest.json': '204a869a4f504fc120c8a0a5d3634062f7e1f058826c0095786987bf63ad762e',
}
MATHLIB = 'd13f23b723b8a846827a245b89c10fc7d3f11612'
NAME = 'Results.weights_zero_one_iff_abelian_varieties'


def require(predicate, message):
    if not predicate:
        raise SystemExit('FAIL: ' + message)


def checked_text(rel, root):
    if root is None:
        with urlopen(f'https://raw.githubusercontent.com/constantterm/gln/{REV}/{rel}',
                     timeout=45) as response:
            data = response.read(3_000_000)
    else:
        data = (root / rel).read_bytes()
    require(hashlib.sha256(data).hexdigest() == PIN[rel], 'different bytes: ' + rel)
    print('SHA-256 OK:', rel)
    return data.decode('utf-8')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    group = parser.add_mutually_exclusive_group(required=True)
    group.add_argument('--checkout', type=Path, help='local gln root, no network access')
    group.add_argument('--online', action='store_true', help='read six pinned raw GitHub files')
    parser.add_argument('--show', action='store_true', help='also print numbered source excerpts')
    args = parser.parse_args()
    print('Text-only audit; no proof is checked or executed.')
    files = {k: checked_text(k, args.checkout) for k in PIN}
    config = json.loads(files['comparator.json'])
    require(config['solution_module'] == 'Results.All', 'unexpected solution module')
    require(NAME in config['theorem_names'], 'theorem absent from configuration')
    require(set(config['permitted_axioms']) == {'propext', 'Classical.choice', 'Quot.sound'},
            'different permitted axioms')
    require('import Results.Main' in files['Results/All.lean'].splitlines(), 'wrong import')
    libs = json.loads(files['lake-manifest.json'])['packages']
    require(any(p['name'] == 'mathlib' and p['rev'] == MATHLIB for p in libs), 'mathlib revision')
    c = files['Challenge.lean'].splitlines()
    m = files['Results/Main.lean'].splitlines()
    def headline(rows):
        return ''.join(''.join(rows).split()).split(':=', 1)[0]
    require(headline(c[37685:37690]) == headline(m[210:215]), 'source headline differs')
    require('theorem ' + NAME.split('.')[-1] in c[37685], 'target name/location')
    require('theorem ' + NAME.split('.')[-1] in m[210], 'solution name/location')
    print('Entry, target, configuration, imports and Mathlib pin match.')
    source = Path(__file__).with_name('ES-WeightTwo.tex').read_text(encoding='utf-8')
    pairs = sorted(set((int(a), int(b)) for a, b in re.findall(r'\\src\{(\d+)\}\{(\d+)\}', source)))
    require(len(pairs) >= 20, 'missing manuscript references')
    for a, b in pairs:
        require(1 <= a <= b <= len(c), 'out-of-range citation')
    print(f'{len(pairs)} distinct line ranges from the manuscript are in bounds.')
    if args.show:
        for file, rows, intervals in [('Results/Main.lean', m, [(211, 221)]),
                                      ('Challenge.lean', c, pairs)]:
            for a, b in intervals:
                print(f'\n{file}  L{a}-L{b}')
                for i in range(a, b+1):
                    print(f'{i:5d}  {rows[i-1]}')
    print('Text audit complete. This does not validate terms, dependencies or semantics.')


if __name__ == '__main__':
    try:
        main()
    except OSError as exc:
        sys.exit('I/O error: ' + str(exc))
