"""The invoicing command line."""
import argparse
import sys

from src.config import parse_config
from src.csv_export import export_orders


def main(argv=None):
    parser = argparse.ArgumentParser(prog="invoicing")
    sub = parser.add_subparsers(dest="command", required=True)
    export = sub.add_parser("export-orders", help="write orders as CSV to stdout")
    export.add_argument("--config", default="config.ini")
    args = parser.parse_args(argv)
    settings = parse_config(args.config)
    if args.command == "export-orders":
        export_orders([], sys.stdout)
    return 0
