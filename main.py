from importlib.util import module_from_spec, spec_from_file_location
from pathlib import Path
import sys

BACKEND_DIR = Path(__file__).resolve().parent / "backend"

if str(BACKEND_DIR) not in sys.path:
    sys.path.insert(0, str(BACKEND_DIR))

spec = spec_from_file_location("backend_app", BACKEND_DIR / "main.py")
if spec is None or spec.loader is None:
    raise RuntimeError("Unable to load backend app")

backend_app = module_from_spec(spec)
spec.loader.exec_module(backend_app)

app = backend_app.app
