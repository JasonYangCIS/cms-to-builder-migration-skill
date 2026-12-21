# Post-migration tracker (template)

The migration plan covers moving content. Most migrations also leave follow-up work that is not content: site code, launch tasks, cleanup, and things you chose to lose. This tracker keeps them in one place so they are not forgotten after the last gate.

The agent copies this file to `migration-workspace/post-migration.md` and fills it in as the work goes. Add items whenever one comes up, not only at the end. When the migration is done, you can move it somewhere your team will see it (for example a `docs/` folder in your app repo) or turn the rows into tickets. Check it for customer details before you commit it.

| Item | Why it is open | Owner | Status | Due or trigger |
| --- | --- | --- | --- | --- |
|  |  |  | open |  |

## Categories to check

- **Site code:** routes, templates, registered components, layouts, preview setup, or starter pages that still need work in the app. Anything the pilot needed that you patched by hand.
- **Launch and cutover:** publishing, same-URL winners, redirects, sitemap, canonical tags, cache invalidation, and the order they happen in.
- **Cleanup:** test models, test entries, stray drafts, old drafts left by recreating entries as published, fixtures, and uploaded test assets. Some tools cannot delete, so list what needs the editor UI.
- **Accepted losses:** what you chose not to migrate or let degrade (fields dropped, rich text simplified, version history), with the person who accepted it.
- **Checks on the deployed site:** things that can only be checked live, such as how pages render, editor behavior, links, images, redirects, and crawl errors.
- **Access:** keys and tokens to revoke, roles to remove, and who does it. Credential cleanup is a manual item.
- **Old CMS:** decommissioning, archiving, and who still has access.
- **Monitoring:** who watches 404s, traffic, and errors in the first days, and for how long.
