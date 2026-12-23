# git-bulk-tools

Small PowerShell scripts for working with many git repositories at once.

| Script | What it does |
| --- | --- |
| `export-git-urls.ps1` | Saves the `origin` URL of each repository in the current folder's subfolders to `repos.txt`. |
| `clone-from-list.ps1` | Clones every URL listed in `repos.txt` into the current folder. |
| `git-pull-all.ps1` | Finds all repositories under a folder (recursively) and runs `git pull` in each. |

## Usage

Move your repositories to another machine:

```powershell
# Old machine: run in the folder that holds your repositories
.\export-git-urls.ps1

# New machine: copy repos.txt into the target folder, then run there
.\clone-from-list.ps1
```

Pull everything:

```powershell
.\git-pull-all.ps1 -RootPath D:\Projects
```

`-RootPath` defaults to the folder that contains the script.
