#!/usr/bin/env python3
"""Compare trainer party generation with the reference."""
import sys

from verify_native_routine import main

if __name__ == "__main__":
    sys.argv.extend(("--routine", "TrainerData_BuildParty"))
    main()
