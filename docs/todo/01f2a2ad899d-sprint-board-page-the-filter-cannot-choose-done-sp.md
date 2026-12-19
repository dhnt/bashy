---
id: 01f2a2ad899d
kind: bug
title: 'Sprint board page: the filter cannot choose done sprints'
seq: 4890
status: done
priority: p2
created: 2026-12-19T15:09:07.136405Z
closed: 2026-12-19T16:51:30.491528Z
---

Owner, 2026-12-19: Sprint 933 had ended and could not be found on the sprint board page; the filter has no way to choose "done".

Reproduced by reading yoke head (`pkg/webconsole/artifact/board.js`): the filter bar's facets, the column facet included, are derived from the sprints the page has loaded (`FACETS`, `facetValues`). Finished sprints are loaded only when "include history" is ticked (`state.all`, `?all=1`). So on the default page the column facet offers backlog and doing only, and nothing in the filter says that done exists or how to get it. The CLI has it: `bashy sprint board --column done`.

Root cause: product defect in the page. The column facet lists what is loaded, and done is never loaded by default.

Wanted: a person can filter the board to done sprints from the filter bar itself. The column facet always offers "done"; choosing it loads the history if it is not loaded, and the choice survives a reload and a shared link the way the other filter choices do. How is the worker's to decide; keep it the smallest change, in the existing filter code, with no second filter and no new server field unless one is needed.

Must keep working: the default page still loads without history; "include history" still works on its own; the other facets, the text search and "Reset filters" are unchanged; a saved filter from before the change still restores.

Tests: extend `pkg/webconsole/board_filter_dom_test.go`. No browser test on the dev box.

Delivery: yoke only, one commit, trailers `Adhoc: sprint board filter cannot choose done` and `Agent: NAME`. No pull request and no topic branch pushed; leave the commit for review by claude-fable5.2, who merges and bumps the pins.
