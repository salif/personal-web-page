#!/usr/bin/env -S just --justfile

set shell := ["fish", "-c"]
this := just_executable() + " -f " + quote(source_file())

_:
    @{{ this }} --list --unsorted

update-theme:
    git submodule update --remote themes/linkita
    git submodule summary
    zola check --skip-external-links; and git add themes/linkita

serve:
    zola serve
