---
id: 5247a039da74
kind: feature
title: 'Guide: a small business gets its website from zero to online, same recipe as the selling guide'
seq: 1798146323
status: todo
priority: p2
labels:
    - contracting
created: 2026-12-30T10:54:57.000254Z
sprint: 1008
sprint_id: 13d8389c-5dae-5ef3-ba8b-ba3a4af3893d
sprint_title: The store and contract work, from the first item to the paid job
---

Owner, 2026-12-30: 'Next will be help build business website using similar recipes.' After the selling guide 7cf970537838 has been used by the first real people, not before. Same steps: nothing installed, short questions, page shown, public link, being found, changes by talking, optional contractor, upkeep. Reuse examples/site, shaping/website, professional, artisan, storefront; take over only what proved good in the selling guide. Prior art to record first. Different from a sale: the site must stay reachable when the owner's computer is off, and an own domain name; find the simplest legitimate way for both.

Owner, 2026-12-30: hosting as options in the guide: at home (no hosting), own server at DigitalOcean or AWS, free hosting such as Vercel. Looked up the same day: Vercel Hobby (free) excludes business sites and GitHub Pages excludes online shops (third-party comparisons; check the terms at the source before building); Cloudflare Pages and Netlify free seem to allow business use. Exists: examples/site publish-pages (GitHub Pages) and outpost; satellite-provision for AWS Lightsail (verified) and DigitalOcean (unverified). Start with one free host for a plain site and the home computer; add others when somebody needs them.

Owner, 2026-12-30: for founders without a site or who already have one. dhnt is used mainly to MAINTAIN the site, with sprints and bidding. So two entries: (a) no site: build it, then upkeep; (b) existing site: leave it where it is, connect its source, first look (what is broken, slow, outdated), then upkeep: a wish becomes a small sprint with a price range, contractors or own agents bid, change shown, approved, live, can be undone, paid. Hosting is only an option. (b) needs the source: a repository works; closed builders (Wix, Squarespace) without code export only partly, say so honestly at the start. Exists: examples/shaping/website (existing static site stays where it is), examples/paid-work, the loop test 0b282335b419, which proves the same upkeep round on a store.

Owner, 2026-12-30: GitHub is always assumed for now (this replaces the point about closed builders). When the live site is on another host, a deploy is needed; dhnt is the dev and staging place. So: source on GitHub; change shown on dhnt (staging) from the pull request; the owner approves; merge; live. Simplest deploy: hosts that follow the repository (Vercel, Netlify, Cloudflare Pages, GitHub Pages) publish by themselves after the merge, so nothing to build; an own server needs one deploy command, with a yes each time. Undo = revert commit, same way. Staging must use test data and test payment keys, never the live ones.

Name, owner 2026-12-30: "sprint bidding" for the feature (asked as a question; Rilke agreed and uses it unless the owner says otherwise). For founders with a plain line: "say what you want changed, get bids, pay when it works". Deploy to DigitalOcean is a last step of the same round, untested so far.

Names, second question of the owner 2026-12-30: both terms, each with its own meaning: "sprint contracting" = the whole way from wish to payment, also without bids; "sprint bidding" = the step with several offers. Used like this unless the owner says otherwise.

DECIDED by the owner, 2026-12-30: the one name is "sprint bidding", for the whole feature; direct work for a known person is sprint bidding with one bidder. "Sprint contracting" is not used.
