# Changelog

## 0.1.0 (not released)

- The biomedical plugin of HTMseek as a gem of its own. Until now it was the folder `plugins/biomedical` of the application; its history is kept here.
- What it does is unchanged: the domain of collections of medical texts, with its profile, its reading of relations, the MeSH vocabulary and its words.
- `Htmseek::Biomedical::VERSION`.
- `test/names_test.rb`: the plugin and its tests name nothing of the application that is not public.
- `test/relations_test.rb` moved to the application (`test/plugins/installed/biomedical`): it reads the sentences of the application's own tests, and needs its database. HTMseek's task `htmseek:test:installed` runs it with this folder.
- `docs/manual.md`: what the plugin adds to HTMseek, for those who use it. It is in the package.
