"""M0 smoke test: the rwnd-sdk distribution installs and imports as `rwnd`."""

import rwnd


def test_import_name_and_version_come_from_rwnd_sdk() -> None:
    # Passing proves the import name (rwnd) and the PyPI name (rwnd-sdk) are
    # wired together: __version__ is read from rwnd-sdk's installed metadata.
    assert rwnd.__version__ == "0.0.1"
