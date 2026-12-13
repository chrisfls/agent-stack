from src.config import parse_config


def test_defaults(tmp_path):
    assert parse_config(tmp_path / "missing.ini")["timeout"] == 10.0


def test_timeout_from_file(tmp_path):
    path = tmp_path / "config.ini"
    path.write_text("[app]\ntimeout = 5\n")
    assert parse_config(path)["timeout"] == 5.0


def test_environment_overrides_file(tmp_path, monkeypatch):
    path = tmp_path / "config.ini"
    path.write_text("[app]\ntimeout = 5\n")
    monkeypatch.setenv("APP_TIMEOUT", "30")
    assert parse_config(path)["timeout"] == 30.0
