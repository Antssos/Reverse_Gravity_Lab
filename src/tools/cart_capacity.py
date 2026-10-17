"""Measure the bytes stored in a PICO-8 PNG code block."""
from pathlib import Path
import os
import sys

ROOT = Path(__file__).resolve().parents[2]


def load_codec(directory=None):
    directory = Path(directory or os.environ.get('SHRINKO8_DIR', ROOT / 'tmp/shrinko8')).resolve()
    if not (directory / 'pico_cart.py').is_file():
        raise RuntimeError('Shrinko8 sources required; set SHRINKO8_DIR or use --shrinko8-dir.')
    sys.path.insert(0, str(directory))
    from pico_cart import read_cart, write_cart, CartFormat
    return read_cart, write_cart, CartFormat


def measure(path, directory=None):
    read_cart, _, _ = load_codec(directory)
    from pico_compress import compress_code
    from pico_defs import k_code_size
    from utils import BinaryWriter, BytesIO
    cart = read_cart(str(path))
    output = BytesIO()
    compress_code(BinaryWriter(output), cart.code, force_compress=True, fail_on_error=False)
    size = len(output.getvalue())
    return {
        'characters': len(cart.code), 'character_limit': 65535,
        'compressed_bytes': size, 'compressed_limit': k_code_size,
        'compressed_over_limit': max(0, size - k_code_size),
        'compression': 'Shrinko8 PXA',
    }


def compressed_text_size(code):
    load_codec()
    from pico_defs import to_p8str
    from pico_compress import compress_code
    from utils import BinaryWriter, BytesIO
    output=BytesIO()
    compress_code(BinaryWriter(output),to_p8str(code),force_compress=True,fail_on_error=False)
    return len(output.getvalue())
