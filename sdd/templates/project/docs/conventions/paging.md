# Paging

**Rule.** A list is paged by page number and limit. Another paging mechanism is put to the user as a question;
it is never swapped in silently.

## Rules

1. **Page and limit is the default.** A list that can outgrow one answer takes `page` and `limit` and answers
   with the items, `page`, `limit`, `pages` and `total`. This holds for console lists, API endpoints and tools a
   model calls alike.
2. **The store's offset limit is accepted.** A store that refuses an offset beyond a fixed window, or slows down
   on deep pages, is no reason to change the mechanism. Lists here are read from the first pages, and a narrower
   filter reaches the rest.
3. **Shifting pages are accepted.** A row added or removed between two page reads can repeat or skip an item.
   The reader lists again; no snapshot, lock or continuation token is built for it
   ([realistic-failures](realistic-failures.md)).
4. **A different mechanism is a question, never a change.** Whoever finds a reason for cursors, scroll
   snapshots, keyset paging or continuation tokens — while planning, building or reviewing — states the reason
   and the list sizes that make it real, and asks the user. Until the user approves it, it changes no plan, no
   document and no code, the same as an unsettled protection under
   [realistic-failures](realistic-failures.md) rule 12.
5. **A review raises it as a question too.** A finding that page and limit cannot cover a list names the size at
   which it fails and how ordinary use reaches that size. Whoever disposes of it carries it to the user rather
   than replacing the mechanism.

## Why

Page and limit is the mechanism every list here already uses, every reader understands, and a person or a model
can drive without holding state. Cursors and snapshots bring signing, expiry, restart paths and tests for each,
and they solve sizes these lists do not reach. Whether a list will ever reach such a size is a judgement about
the business that belongs to the user.

## How to apply

| Situation | Verdict |
|---|---|
| A new list endpoint or tool | `page` and `limit`, default and maximum limit stated in its contract |
| The store caps offset reads at a fixed number of results | Accepted — rule 2 |
| A reader deletes rows while walking the pages | Accepted — the reader lists again (rule 3) |
| A reviewer finds page 201 would exceed the store's window | A question for the user, with the size named — rule 5 |
| A full export of every row for a job, never shown as a list | Not a paged list; the job reads as its store allows |
