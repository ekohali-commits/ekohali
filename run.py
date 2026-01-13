import sys
import os

# Add the directory containing the 'myvideodownload' package to sys.path
# This assumes the structure:
# Root/
#   run.py
#   MyVideoDownload/
#     myvideodownload/
#       __init__.py
folder = os.path.join(os.path.dirname(__file__), "MyVideoDownload")
if folder not in sys.path:
    sys.path.insert(0, folder)

from myvideodownload.ui import run_app

if __name__ == "__main__":
    sys.exit(run_app())
