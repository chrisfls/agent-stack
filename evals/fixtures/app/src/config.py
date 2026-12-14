"""Load the service's settings from config.ini and the environment."""
import configparser
import os

DEFAULTS = {"timeout": 10.0, "upload_url": "http://localhost:8080/upload"}


def parse_config(path="config.ini"):
    """Return the settings as a dict."""
    settings = dict(DEFAULTS)
    if "APP_TIMEOUT" in os.environ:
        settings["timeout"] = float(os.environ["APP_TIMEOUT"])
    parser = configparser.ConfigParser()
    if parser.read(path):
        section = parser["app"]
        settings["timeout"] = section.getfloat("timeout", settings["timeout"])
        settings["upload_url"] = section.get("upload_url", settings["upload_url"])
    return settings
