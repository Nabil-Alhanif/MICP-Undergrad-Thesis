#!/usr/bin/env python3
"""Generate the three stages of the experimental design as CSV files."""

from __future__ import annotations

import argparse
from pathlib import Path

import pandas as pd
from pyDOE3 import ccdesign, fullfact


def build_designs() -> tuple[pd.DataFrame, pd.DataFrame, pd.DataFrame]:
    """Build and randomize the three experimental stages."""
    # Stage 1: 3 cultures x 3 media, with 3 replicates in randomized blocks.
    stage_1 = pd.DataFrame(fullfact([3, 3]), columns=["culture", "medium"]).astype(int)
    stage_1 = pd.concat(
        [stage_1.assign(rep=replicate) for replicate in range(3)],
        ignore_index=True,
    )
    stage_1 = pd.concat(
        [
            block.sample(frac=1, random_state=1)
            for _, block in stage_1.groupby("rep", sort=True)
        ],
        ignore_index=True,
    )

    # Stage 2: face-centred CCD at each stabiliser level.
    coded = ccdesign(2, center=(3, 0), face="faced")
    concentration = lambda value: 10 ** (-1 + value)
    stage_2 = pd.DataFrame(
        {
            "Ca": concentration(coded[:, 0]),
            "urea": concentration(coded[:, 1]),
        }
    )
    stage_2 = pd.concat(
        [stage_2.assign(stabiliser=level) for level in ("no", "yes")],
        ignore_index=True,
    )
    stage_2 = stage_2.sample(frac=1, random_state=2)

    # Stage 3: 3 cultures x 2 fibres x 2 methods.
    stage_3 = pd.DataFrame(
        fullfact([3, 2, 2]),
        columns=["culture", "fibre", "method"],
    ).astype(int)

    return stage_1, stage_2, stage_3


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--output-dir",
        type=Path,
        default=Path("Experimental Design"),
        help="Directory for the generated stage CSV files",
    )
    args = parser.parse_args()

    args.output_dir.mkdir(parents=True, exist_ok=True)
    for number, design in enumerate(build_designs(), start=1):
        output_path = args.output_dir / f"stage_{number}.csv"
        design.to_csv(output_path, index=False)
        print(f"Saved {output_path}")


if __name__ == "__main__":
    main()
