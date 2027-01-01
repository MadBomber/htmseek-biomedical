# Changelog

## 0.4.0 (not released)

- The domain gives no `offers` and its words no `hub` any more: no page of HTMseek has read them since its overview went, and HTMseek takes both out of its plugin API (MadBomber/htmseek#67). Nothing looks or answers differently.
- `test/prompts.json`: the skeptic has a line of its own for remarks, as HTMseek now tells it (MadBomber/htmseek#64). Measured with the real model, see there.
- The number follows HTMseek's: a plugin has the first two numbers of the HTMseek it is made for, 0.4, which HTMseek has from the htm gem that it is built on. HTMseek does not start with a plugin of another 0.x. The third number is the plugin's own. There was no 0.1.0 to 0.3.x of this gem.
- The biomedical plugin of HTMseek as a gem of its own. Until now it was the folder `plugins/biomedical` of the application; its history is kept here.
- What it does is unchanged: the domain of collections of medical texts, with its profile, its reading of relations, the MeSH vocabulary and its words.
- `Htmseek::Biomedical::VERSION`.
- `test/names_test.rb`: the plugin and its tests name nothing of the application that is not public.
- `test/relations_test.rb` moved to the application (`test/plugins/installed/biomedical`): it reads the sentences of the application's own tests, and needs its database. HTMseek's task `htmseek:test:installed` runs it with this folder.
- `docs/manual.md`: what the plugin adds to HTMseek, for those who use it. It is in the package.
- `test/installed/`: the tests of HTMseek with this plugin installed, which were in HTMseek (`test/plugins/installed/biomedical`). They are skipped when the plugin is tested on its own.
