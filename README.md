<p align="center">
  <img src="images/kiri-repo-logo_small.png" alt="Kiri Repository Package Logo" width="280">
</p>

# 桐 Kiri Package Repository

> **SEN Labs Official Package Repository for Haiku OS**  
> Hosted at [`https://kiri.sen-labs.org`](https://kiri.sen-labs.org)

**Kiri** (桐, inspired by traditional *Kiribako* wood craft boxes) provides native Haiku packages (`.hpkg`) for the SEN ecosystem and related open-source applications.

---

## 🚀 Quick Start for Haiku Users

Add the repository to your Haiku system with `pkgman`, then install what you need:

```bash
# add the repository for 64-bit Haiku
pkgman add-repo https://kiri.sen-labs.org/x86_64

# get the list of packages, and install some
pkgman refresh
pkgman install sen_core
```

`pkgman add-repo` checks the repository against its checksum (`repo.sha256`); packages that are installed from it are updated with `pkgman update`.
To remove the repository again: `pkgman drop-repo "SEN Labs Kiri (x86_64)"`.

### Packages

| Package | What it is |
|---------|------------|
| `sen_core` | the SEN server (relations between files, queries, the item in the Deskbar) and the command `sen`; brings `sen_oni` and `sen_ontology_core` |
| `akita` | the Tracker of SEN: the file manager with relations. Replaces Tracker at the next login (the command `akita` switches: `akita start`, `akita stop`) |
| `sen_oni` | the ontology installer: puts the MIME types of the ontology packages into the MIME database (`sen_oni --update`) |
| `sen_ontology_core` | the core ontology of SEN: relations, classifications, entities |
| `sen_ontology_books`, `sen_ontology_movies`, `sen_ontology_papers`, `sen_ontology_people`, `sen_ontology_sourcecode` | ontologies for these domains (they need `sen_ontology_core`) |
| `sen_ontology_creative_work` | the umbrella of the creative works: the relation Adaptation (a film based on a novel, a play, a game...) between works of any medium, and plays, theatrical productions, theater events, music compositions, radio plays and video games (needs `sen_ontology_core`; optional) |
| `sen_ontology_spatial` | places and locations, and the spatial relations between them: within, covered by, touches, overlaps, equal to, what is nearby a place, located near (needs `sen_ontology_core`) |
| `sen_ontology_temporal` | events, calendars and the times of things: start, end and duration (exact or fuzzy, in EDTF), the temporal relations between them (before, meets, overlaps, during, equals) and the relations of an event (attendees, place, series, description) (needs `sen_ontology_core`) |
| `sen_ontology_journal` | the journal: entries (logs, plans, reflections, sparks) and their templates in Markdown (needs `sen_ontology_core`; optional) |
| `sen_filetypes` | FileTypes with the fields for lists of values (`SEN:is_list`); `sen_core` needs it |
| `shoji` | the entity editor of SEN: a form for the attributes of a file, from a template for its type (people, papers, books, contacts) or generated from the type |
| `sen_plugins` | brings all the SENSEI plugins below (one installation for the whole set) |
| `generaluser_gs` | the GeneralUser GS SoundFont for the MIDI Kit (optional): SEN Flow plays with it by itself when it is installed, fuller than the small SoundFont of Haiku |
| `journal_fonts` | free fonts for the text of journal entries, under the SIL Open Font License (optional; the journal templates name some of them) |
| `sen_plugin_pdf_extractor`, `sen_plugin_markdown_extractor`, `sen_plugin_sourcecode_extractor`, `sen_plugin_mime_extractor` | extract the relations inside files: PDF bookmarks, Markdown links, includes/imports/modules of source code (C family, Go, Java, JavaScript/TypeScript, Python, Rust), the attributes of a MIME type; the source code plugin also identifies the language |
| `sen_plugin_document_reference_navigator`, `sen_plugin_text_reference_navigator`, `sen_plugin_reference_navigator`, `sen_plugin_relation_navigator`, `sen_plugin_authorship_navigator`, `sen_plugin_personal_relation_navigator` | open the target of a relation: a place in a PDF or a text, a reference, a relation file, the author of a book or paper, a person that someone knows (the first two replace `sen_plugin_pdf_navigator` and `sen_plugin_text_navigator`) |
| `sen_plugin_book_enricher` | looks up metadata of books online (OpenLibrary) and makes the authors |
| `sen_plugin_movie_enricher` | Akari: looks up movies at The Movie Database (needs a free API key, set in the settings window of SEN) and makes the director, the crew and the cast people with a Contribution to the movie. *This product uses the TMDB API but is not endorsed or certified by TMDB.* |
| `sen_plugin_paperboy` | identifies scientific papers (PDF, EPUB), looks up their metadata and open access copies (OpenAlex, arXiv, Semantic Scholar, DBLP, Unpaywall), extracts the papers they cite, and makes the authors people (ORCID, Wikidata) and their institutions institutions (the paper is linked to them, the authors are affiliated with them, with the dates and roles that ORCID has) |
| `sen_plugin_habibi` | Habibi (HArvesting BIBliographic Information): reads BibTeX bibliographies (`.bib`) and lists their works, grouped by conference, journal or year; a work that is opened becomes a reference (needs `sen_ontology_papers`, `sen_plugin_paperboy`) |
| `sen_plugin_work_navigator` | Hashi: finds the works that a movie or book is based on (Wikidata) and what was made from it, as Adaptation relations with their kind: film adaptation, stage adaptation, novelization, remake... (needs `sen_ontology_creative_work`, `sen_ontology_books`, `sen_ontology_movies`) |
| `sen_plugin_spatial_navigator` | works out the spatial relations between places when they are opened (GEOS; Wikidata for what contains a place) and lists what is nearby a place (OpenStreetMap, Overpass API: the server is chosen in the settings window of SEN) |
| `sen_plugin_temporal_navigator` | works out the temporal relations between events when they are opened (Allen's interval algebra: before and after, meets, overlaps, during and contains, equals), from their start, end and duration (needs `sen_ontology_temporal`) |
| `sen_plugin_calendar_extractor` | reads calendar files (iCalendar `.ics`, vCalendar `.vcs`): an invitation becomes an event with its attributes, named after its date and time, with its description as Markdown; a file with several events is a calendar; works out the attendees, the place, the series and the description of an event when they are opened; settings: Myself (needs `sen_ontology_temporal`, `sen_ontology_people`, `sen_ontology_spatial`) |
| `sen_plugin_place_enricher` | Spaces: looks up places and locations (OpenStreetMap Nominatim, Wikidata), by name, position or address; makes the places that contain them and finds the places near a position |
| `sen_plugin_person_enricher` | Robin: finds the photo, the profile, the accounts and the posts of a person from the links of its file (Libravatar and Gravatar by the hash of the e-mail address, GitHub, the Fediverse, Bluesky, the feed of a homepage); which services may be asked is set in the settings window of SEN |
| `sen_plugin_institution_enricher` | SEN Campus: looks an institution up in the Research Organization Registry (ROR) and OpenAlex: names, types, city and country, links, the number of works and citations, the topics as keywords, and the larger institution and the units with a Part Of relation (needs `sen_ontology_people`) |
| `sen_plugin_notes_enricher` | SEN Notes: the journal. **Add Journal Entry** in the SEN menu makes today's entry of the current context from a template; rules choose the template by time of day, context and place; font and background of each template are set in the settings (needs `sen_ontology_journal`) |
| `basho`, `basho_devel` | the location server: where this computer is, roughly (from its internet address, only if you allow it, and only as fine as you allow, for each program); a client class and the command `location`. It does not need SEN, which uses it |
| `toji` | a universal document reader for Haiku, extended for SEN |
| `mupdf1.28`, `mupdf1.28_devel` | the MuPDF library that Toji renders with (and its headers) |
| `qpdf`, `qpdf_devel` | the qpdf library (HaikuPorts has no recipe); the PDF extractor needs it |
| `plutobook`, `plutobook_devel` | the PlutoBook HTML rendering library (HaikuPorts has no recipe); Paperboy draws the previews of web publications with it |

More SEN packages come here as they are published. Look at what is there now with
`pkgman search -a` (all repositories) or on [kiri.sen-labs.org/x86_64/packages](https://kiri.sen-labs.org/x86_64/packages/).

---

## 🏛️ Repository Architecture & Layout

Kiri is structured to support multiple CPU architectures cleanly under distinct URL subpaths:

```text
https://kiri.sen-labs.org/
├── x86_64/              # 64-bit Haiku repository
│   ├── repo             # Binary repository index
│   ├── repo.sha256      # Checksum of the index, checked by pkgman add-repo
│   ├── repo.info        # Repository metadata
│   └── packages/        # .hpkg package files
└── docs/                # Architecture & deployment documentation
```

## 📚 Documentation

For detailed information on maintaining, building, and deploying the repository, see the documentation in docs/:
* [Repository Maintenance & Deployment Guide](docs/repository-guide.md)
* [Package Management Guidelines](docs/package-guidelines.md)

🛠️ Maintainer & Contact

* Publisher: [SEN Labs](https://sen-labs.org)
* License: MIT / Open Source
