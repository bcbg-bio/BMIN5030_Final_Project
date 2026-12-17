from pathlib import Path
import os
import subprocess

# Project root: save this script in the BMIN5030_Final_Project folder
project = Path(__file__).resolve().parent

# Python in the project environment and the MAGeCK program used in the previous test
python = project / ".venv/bin/python"
mageck_source = Path("/tmp/mageck-original/liulab-mageck-c491c3874dca")
mageck = mageck_source / "bin/mageck"

# sgRNA library and folder containing the FASTQ files
library = project / "data/raw/broadgpp-brunello-library-corrected.txt"
raw_folder = project / "data/raw"

# All test-run outputs will be saved here
output_folder = project / "data/FASTQ_sgRNA_Count/test"

# MAGeCK sample labels and their corresponding FASTQ run IDs
samples = [
    ("PTC231_sorted_rep1", "SRR10959079"),
    ("PTC231_sorted_rep2", "SRR10959080"),
    ("PTC35_sorted_rep1", "SRR10959081"),
    ("PTC35_sorted_rep2", "SRR10959082"),
    ("PTC231_unsorted_rep1", "SRR10959083"),
    ("PTC231_unsorted_rep2", "SRR10959084"),
    ("PTC35_unsorted_rep1", "SRR10959085"),
    ("PTC35_unsorted_rep2", "SRR10959086"),
]

# Check that Python, MAGeCK, the library, and all FASTQ files exist
required_files = [python, mageck, library]

for label, sra_id in samples:
    fastq = raw_folder / f"{sra_id}.fastq.gz"
    required_files.append(fastq)

missing_files = [str(path) for path in required_files if not path.exists()]

# Stop before running if any required file is missing
if missing_files:
    print("The following files could not be found. Please check their locations:")
    for path in missing_files:
        print(f"  {path}")
    raise SystemExit(1)

# Set the Python module path required by MAGeCK
environment = os.environ.copy()
previous_pythonpath = environment.get("PYTHONPATH", "")
environment["PYTHONPATH"] = str(mageck_source)

# Preserve any existing PYTHONPATH
if previous_pythonpath:
    environment["PYTHONPATH"] += os.pathsep + previous_pythonpath

# Create the test output folder if it does not already exist
output_folder.mkdir(parents=True, exist_ok=True)

# Run a test count for each FASTQ file
for label, sra_id in samples:
    fastq = raw_folder / f"{sra_id}.fastq.gz"

    # Give each sample a unique output prefix to avoid overwriting results
    output_prefix = output_folder / f"{label}_test"

    # Build the MAGeCK count command
    command = [
        str(python),
        str(mageck),
        "count",
        "-l", str(library),
        "--fastq", str(fastq),
        "--sample-label", label,
        "--test-run",
        "-n", str(output_prefix),
    ]

    print(f"\nStarting test run: {label} ({sra_id})")
    print("No trim position is specified; MAGeCK will detect it for this FASTQ.")

    # Run MAGeCK for this sample; stop and show the error if it fails
    subprocess.run(
        command,
        cwd=project,
        env=environment,
        check=True,
    )

print("\nTest runs for all eight FASTQ files are complete.")