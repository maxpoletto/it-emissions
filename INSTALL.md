# Publishing the IT emissions calculator on poletto.org

Use sibling checkouts of `it-emissions` and `system`. Run the publishing
commands from `it-emissions` on the Mac. The first build installs the locked
npm dependencies. Node 26 is recommended for reproducing the paper and
browser tests. Local preview also uses Python 3.

## Routine updates

| Command | Result |
| --- | --- |
| `make preview` | Build and serve <http://127.0.0.1:8000/it-emissions/>. Set `PORT` to change the port. |
| `make deploy-staging` | Build and upload the standalone page to <https://stage.poletto.org/it-emissions/>. |
| `make deploy-status` | Show the staging, production and previous production release hashes. |
| `make deploy-prod` | Verify and promote the current staging release to <https://poletto.org/it-emissions/> without rebuilding. |
| `make rollback` | Swap production and the previous release. Staging stays put. |
| `make prune-check` | List unreferenced releases on the server without removing them. |
| `make prune` | Run the same cleanup that follows staging and promotion. |

Successful staging uploads and promotions keep only the releases linked
by `staging`, `production` and `previous`. Rollback goes back one release.

Test a saved configuration and a fresh page on staging before promoting.
Check the staging hash again if someone else may have deployed since your
review. Rollback needs two distinct production releases.

`make build` uses the existing `maxp` standalone presentation and writes
`app/site/it-emissions/index.html`. Only that file is published. The UZH
CMS build, paper and host site styles are independent of this release.

## First rollout

1. In `~/src/system/ansible`, run `make personal-check`, review the diff
   and run `make personal`. This creates `/var/www/it-emissions` and maps the
   two poletto.org routes to separate staging and production releases.
2. In `~/src/it-emissions`, run `make deploy-staging` and test the authenticated
   preview. Then run `make deploy-prod` and verify the public URL.
3. In `~/src/system/ansible`, review `make maxpdotnet-check` and apply
   `make maxpdotnet` to redirect existing maxp.net calculator bookmarks.
   Test a bookmark with its original `?config=` query. The paper PDF keeps
   its original URL.
4. Publish the updated maxp.net homepage once the public calculator is
   available. The poletto.org homepage can stay unchanged.

Routine updates need no Ansible run or Apache reload.
