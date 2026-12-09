$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$nl = [Environment]::NewLine

function Invoke-SnapshotGit {
    & git @args
    if ($LASTEXITCODE -ne 0) {
        throw "Git failed while preparing a grammar snapshot (exit code $LASTEXITCODE)."
    }
}

$destination = Join-Path $root '.local/dev-extension'
New-Item -ItemType Directory -Force -Path $destination | Out-Null
# Keep the public manifest intact and stage a separate extension for local grammars.
foreach ($path in @('Cargo.toml', 'Cargo.lock', 'server-release.json', 'LICENSE', 'src', 'tools', 'languages', 'snippets')) {
    Copy-Item -LiteralPath (Join-Path $root $path) -Destination $destination -Recurse -Force
}
$manifestPath = Join-Path $destination 'extension.toml'
$manifest = ([System.IO.File]::ReadAllText((Join-Path $root 'extension.toml')) -split '(?m)^\[grammars\.', 2)[0].TrimEnd()
foreach ($language in @('stack', 'xml')) {
    $grammarName = if ($language -eq 'xml') { 'stack_xml' } else { $language }
    $source = Join-Path $root "tree-sitter/$language"
    $repo = Join-Path $root ".local/$language-grammar.git"
    $checkout = Join-Path $destination "grammars/$grammarName"
    if (!(Test-Path -LiteralPath (Join-Path $repo 'HEAD'))) {
        Invoke-SnapshotGit init --quiet --bare $repo
    }
    $snapshot = @('-C', $source, "--git-dir=$repo", "--work-tree=$source")
    $paths = if ($language -eq 'stack') { @('grammar.js', 'src', 'test') } else { @('common', 'xml', 'dtd', 'test', 'tree-sitter.json', 'LICENSE') }
    $exclude = @(':(glob,exclude)**/*.obj', ':(glob,exclude)**/*.lib', ':(glob,exclude)**/*.exp', ':(glob,exclude)**/*.wasm')
    Invoke-SnapshotGit @snapshot -c core.autocrlf=false add --all -- @paths @exclude
    $tree = Invoke-SnapshotGit @snapshot write-tree
    $rev = & git @snapshot rev-parse --verify --quiet HEAD
    if ($LASTEXITCODE -ne 0 -or (Invoke-SnapshotGit @snapshot rev-parse 'HEAD^{tree}') -ne $tree) {
        $parent = if ($rev) { @('-p', $rev) } else { @() }
        $rev = Invoke-SnapshotGit @snapshot -c 'user.name=Local grammar snapshot' -c 'user.email=local@example.invalid' commit-tree $tree @parent -m "Snapshot $language grammar"
        Invoke-SnapshotGit @snapshot update-ref HEAD $rev
    }

    $uri = [System.UriBuilder]::new('file', '', -1, $repo.Replace('\', '/')).Uri.AbsoluteUri
    $manifest += $nl + $nl + "[grammars.$grammarName]" + $nl
    $manifest += ('repository = "{0}"' -f $uri) + $nl + ('rev = "{0}"' -f $rev)
    if ($language -eq 'xml') { $manifest += $nl + 'path = "xml"' }

    # Zed refuses to reuse a checkout cloned from a different repository.
    $origin = if (Test-Path -LiteralPath (Join-Path $checkout '.git')) {
        & git -C $checkout config --get remote.origin.url
    } else { $null }
    if ((Test-Path -LiteralPath $checkout) -and $origin -ne $uri) {
        $backup = Join-Path $root (".local/previous-$language-grammar-" + [guid]::NewGuid().ToString('N'))
        $compiled = Join-Path $destination "grammars/$grammarName.wasm"
        # Verify all move targets remain inside this extension checkout.
        foreach ($target in @($checkout, $backup, $compiled)) {
            $absolute = [System.IO.Path]::GetFullPath($target)
            if (!$absolute.StartsWith($root + [System.IO.Path]::DirectorySeparatorChar, [System.StringComparison]::OrdinalIgnoreCase)) {
                throw "Unexpected grammar migration path: $absolute"
            }
        }
        Move-Item -LiteralPath $checkout -Destination $backup
        if (Test-Path -LiteralPath $compiled) {
            Move-Item -LiteralPath $compiled -Destination ($backup + '.wasm')
        }
        Write-Output "Moved previous grammar directory to: $backup"
    }
}

[System.IO.File]::WriteAllText($manifestPath, $manifest + $nl)
Write-Output "Install dev extension from: $destination"
