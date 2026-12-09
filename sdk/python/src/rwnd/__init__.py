"""rwnd: Python SDK for the rwnd durable execution runtime."""

from importlib.metadata import version

# Read from the installed package's metadata, so pyproject.toml stays the one
# place the version is written.
__version__: str = version("rwnd-sdk")
