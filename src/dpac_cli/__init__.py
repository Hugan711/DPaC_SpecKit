#!/usr/bin/env python3
# /// script
# requires-python = ">=3.11"
# dependencies = [
#     "typer",
#     "rich",
#     "platformdirs",
#     "readchar",
#     "httpx",
#     "pyyaml",
#     "jinja2",
# ]
# ///
"""
DPaC CLI - Data Pipeline as Code Specification Kit

Usage:
    uvx dpac-cli.py init <project-name>
    uvx dpac-cli.py init .
    uvx dpac-cli.py init --here

Or install globally:
    uv tool install --from dpac-cli.py dpac-cli
    dpac init <project-name>
    dpac init .
    dpac init --here
"""

import os
import subprocess
import sys
import zipfile
import tempfile
import shutil
import shlex
import json
from pathlib import Path
from typing import Optional, Tuple

import typer
import httpx
from rich.console import Console
from rich.panel import Panel
from rich.progress import Progress, SpinnerColumn, TextColumn
from rich.text import Text
from rich.live import Live
from rich.align import Align
from rich.table import Table

console = Console()

# ASCII Art Banner
BANNER = """
██████╗ ██████╗  █████╗  ██████╗    ███████╗██████╗ ███████╗ ██████╗██╗  ██╗██╗████████╗
██╔══██╗██╔══██╗██╔══██╗██╔════╝    ██╔════╝██╔══██╗██╔════╝██╔════╝██║ ██╔╝██║╚══██╔══╝
██║  ██║██████╔╝███████║██║         ███████╗██████╔╝█████╗  ██║     █████╔╝ ██║   ██║   
██║  ██║██╔═══╝ ██╔══██║██║         ╚════██║██╔═══╝ ██╔══╝  ██║     ██╔═██╗ ██║   ██║   
██████╔╝██║     ██║  ██║╚██████╗    ███████║██║     ███████╗╚██████╗██║  ██╗██║   ██║   
╚═════╝ ╚═╝     ╚═╝  ╚═╝ ╚═════╝    ╚══════╝╚═╝     ╚══════╝ ╚═════╝╚═╝  ╚═╝╚═╝   ╚═╝   
"""

TAGLINE = "Data Pipeline as Code - Specification Kit"

app = typer.Typer(
    name="dpac",
    help="Setup tool for Data Pipeline as Code spec-driven development projects",
    add_completion=False,
    invoke_without_command=True,
)

def show_banner():
    """Display the ASCII art banner."""
    console.print(Panel(
        Align.center(Text(BANNER, style="cyan bold") + "\n" + Text(TAGLINE, style="bright_blue")),
        border_style="cyan",
        padding=(1, 2)
    ))

@app.callback()
def callback(ctx: typer.Context):
    """Show banner when no subcommand is provided."""
    if ctx.invoked_subcommand is None:
        show_banner()
        console.print("\n[bold]Available commands:[/bold]")
        console.print("  [cyan]init[/cyan]  - Initialize a new DPaC project")
        console.print("  [cyan]check[/cyan] - Check that all required tools are installed")
        console.print("\nUse [cyan]dpac <command> --help[/cyan] for more information.")

@app.command()
def init(
    project_name: str = typer.Argument(".", help="Project name or '.' for current directory"),
    here: bool = typer.Option(False, "--here", help="Initialize in current directory"),
    ai_assistant: str = typer.Option(None, "--ai", help="AI assistant to configure (claude, cursor, etc.)"),
    no_git: bool = typer.Option(False, "--no-git", help="Skip git repository initialization"),
    script_type: str = typer.Option("auto", "--script", help="Script type to use (sh, ps, auto)"),
):
    """Initialize a new DPaC SpecKit project."""
    show_banner()
    
    if here or project_name == ".":
        project_path = Path.cwd()
    else:
        project_path = Path.cwd() / project_name
        project_path.mkdir(parents=True, exist_ok=True)
    
    console.print(f"\n[bold green]Initializing DPaC SpecKit project in:[/bold green] {project_path}")
    
    # Create basic project structure
    create_project_structure(project_path)
    
    console.print("\n[bold green]✅ DPaC SpecKit project initialized successfully![/bold green]")
    console.print("\n[bold]Next steps:[/bold]")
    console.print("  1. [cyan]/constitution[/cyan] - Define your data pipeline principles")
    console.print("  2. [cyan]/specify[/cyan] - Create your first pipeline specification")
    console.print("  3. [cyan]/plan[/cyan] - Generate implementation plan")
    console.print("  4. [cyan]/tasks[/cyan] - Break down into actionable tasks")
    console.print("  5. [cyan]/implement[/cyan] - Generate Airflow DAGs and code")

def create_project_structure(project_path: Path):
    """Create the DPaC SpecKit project structure."""
    
    # Create main directories
    dirs = [
        ".dpac",
        ".dpac/memory", 
        ".dpac/scripts",
        ".dpac/templates",
        ".dpac/templates/commands",
        ".dpac/templates/pipeline",
        "specs",
        "generated",
        "generated/dags", 
        "generated/libraries",
        "generated/contracts",
        "generated/tests",
    ]
    
    for dir_path in dirs:
        (project_path / dir_path).mkdir(parents=True, exist_ok=True)
    
    console.print("[dim]  ✓ Created project directory structure[/dim]")

@app.command()
def check():
    """Check that all required tools are installed."""
    show_banner()
    console.print("[bold]Checking for installed tools...[/bold]\n")
    
    tools = {
        "python": "Python 3.11+",
        "git": "Git version control",
        "airflow": "Apache Airflow (optional)",
    }
    
    for tool, description in tools.items():
        try:
            result = subprocess.run([tool, "--version"], 
                                  capture_output=True, text=True, timeout=5)
            if result.returncode == 0:
                console.print(f"  ✅ {description}")
            else:
                console.print(f"  ❌ {description}")
        except (subprocess.TimeoutExpired, FileNotFoundError):
            console.print(f"  ❌ {description}")
    
    console.print("\n[bold green]DPaC CLI is ready to use![/bold green]")

def main():
    app()

if __name__ == "__main__":
    main()
