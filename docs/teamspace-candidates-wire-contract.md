# Teamspace candidates: public wire contract (Sprint 926 S7)

After an owner posts paid work, the owner's team page (`/teamspace/OWNER-PROFILE/TEAM`)
takes applications: any signed-in dhnt account applies there or proposes a meeting, and
the owner lists the candidates, each with a link to that person's own page, to pick whom
to follow up. The hub implements this contract (S8); the sandbox fake in yoke
`pkg/fleet/cloudboxfake` implements it for tests. CLI: `bashy group open|apply|candidates`.

| Call | Caller | Body / result |
|---|---|---|
| `PUT /api/v1/groups/{team}/hiring` | the owner | `{"open": true\|false}` -> `{"group", "hiring"}` |
| `POST /api/v1/teamspace/{profile}/{team}/candidates` | any signed-in account but the owner | `{"message": 1-2000 chars, "meet": "" or an https link}` -> 201 `{"team", "candidate"}`; 404 while the team is closed |
| `GET /api/v1/groups/{team}/candidates` | the owner | `{"group", "hiring", "candidates": [{"profile_id", "name", "email", "page_url", "message", "meet", "at"}]}` |
| `GET /teamspace/{profile}/{team}` | a signed-in viewer | open team: the team card and the way to apply or propose a meeting; the owner sees the candidates' page links |

Rules:

- One entry per applicant per team. Applying again replaces the message and the meeting link.
- Applying shares the applicant's email and page link with the owner, and only with the owner.
- A closed team refuses applications and keeps its list.
- Anonymous viewers are asked to sign in.
- Meeting links are https only.

Assertion: `shapeware/paid-work` A-11 (`TestTeamspaceCandidatesApplyAndOwnerPicks`).
