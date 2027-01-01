# htmseek-biomedical

**This gem is a plugin for [HTMseek](https://github.com/MadBomber/htmseek)**, a Rails application that reads documents into an [HTM](https://github.com/MadBomber/htm) memory and lets you search them. It adds the biomedical domain.

A collection of HTMseek has a domain, which says how its texts are read. With this plugin a collection can be *Biomedical*. Then:

- **What is named** in a text is a gene, a disease, a chemical, a variant, a species, a cell type, a cell line, a part of the body or a biological process. The types and the relations between them are a part of the [Biolink Model](https://biolink.github.io/biolink-model/); the profile is `config/domains/biomedical.yml`, the same file that HTM has under this name.
- **How two of them are related** is read from the sentence, by rules of medical English (`lib/htmseek/biomedical/relations.rb`): *treats*, *causes*, *is a biomarker for*, *is expressed in* and six more, with who was studied told apart from what was found.
- **MeSH**, the headings of the National Library of Medicine, is a vocabulary of the collection. MeSH, HGNC and the Gene Ontology are the lists that names are looked up in, where they have been loaded into the memory; the domain works without them.
- **The pages and the robots** that answer questions speak of medical articles, diseases and treatments (`lib/htmseek/biomedical/words.rb`).

It reads nothing itself and asks nothing of the network. A source brings the texts: [htmseek-pubmed](https://github.com/MadBomber/htmseek-pubmed) needs this plugin, and any other source can fill a biomedical collection.

What a biomedical collection looks like in HTMseek, for those who use it, is in [the manual of this plugin](docs/manual.md).

## Which HTMseek

HTMseek is an application and no gem, so this gem cannot name it as a dependency. Its version says which: the first two numbers are HTMseek's, so 0.4.x is for HTMseek 0.4, and HTMseek does not start with a plugin of another 0.x. The third number is this gem's own. Version 0.4.0 is built against HTMseek 0.4.0 on htm 0.4.1. It uses only what HTMseek's guide lists as public (`docs/writing-plugins/api.md` there), and `test/names_test.rb` holds it to that.

It needs Ruby 4.1 or later, as HTMseek does, and no other gem.

## Installing

HTMseek's own `Gemfile` names this gem, in its group `plugins`. So an installation of HTMseek has it after

```sh
bundle install
```

and there is nothing else to do: **Plugins** in HTMseek lists *Biomedical*, and a new collection can have it as its domain.

The released versions are on [rubygems.org](https://rubygems.org/gems/htmseek-biomedical), and [CHANGELOG.md](CHANGELOG.md) says what each brought. For one of them in place of this repository the line is `gem "htmseek-biomedical", "~> 0.4.0"`.

To run HTMseek without it, say so: `HTMSEEK_PLUGINS=plugins:-biomedical:-pubmed`. The word `plugins` stands for all that comes with HTMseek, and the PubMed plugin goes with it, since it does not start without this one. A collection whose domain is not installed is read as *General*. HTMseek's manual has the rest, under *Managing > Plugins*.

## Working on it

Clone it beside a checkout of HTMseek, and have HTMseek take the plugin from your folder and not from its bundle:

```sh
git clone https://github.com/MadBomber/htmseek.git
git clone https://github.com/MadBomber/htmseek-biomedical.git
cd htmseek
HTMSEEK_PLUGINS=plugins:../htmseek-biomedical bin/dev
```

`plugins` stands for all that comes with HTMseek, its folder `plugins/` and the plugin gems of its bundle. A plugin in a folder is taken before the gem of the same name, so this is HTMseek as it is, with the biomedical domain from your folder.

### Tests

The tests run inside HTMseek, with HTMseek's gems. They are HTMseek's own tasks, run in its folder and given this one:

```sh
cd ../htmseek
bin/rails "htmseek:test:plugin[../htmseek-biomedical]"                          # this plugin's own tests: the contract of a domain, and the names
bin/rails "htmseek:test:installed[../htmseek-biomedical]"                       # HTMseek's tests of this plugin as it is installed, with this folder in the place of the gem
bin/rubocop --config ../htmseek-biomedical/.rubocop.yml ../htmseek-biomedical   # HTMseek's RuboCop, in its style
```

In the owner's workspace the same three are `asgard test_check`, `asgard installed_check` and `asgard rubocop_check`, run in this folder; `HTMSEEK_APP` names the checkout of HTMseek for them, and without it `../htmseek` is taken. They are in `.loki`, which belongs to that workspace and needs its shared task files, so it does nothing elsewhere. There is no Rakefile.

There are two kinds, and both are needed before a change is merged:

- **This plugin's own** are in `test/` here. They hold the domain to what HTMseek asks of every domain (`Htmseek::Contracts::Domain`), and the profile to the one that HTM has. They load the application, because the contract asks HTM for the profile. On a development machine that asks no database; where the application loads all of its code at once, as under CI, it does.
- **Those of HTMseek with this plugin installed** are in `test/installed/`. Each file there begins with a guard: in a run of this plugin's own tests it is one skipped test, which says so, and it asks for no database. They are: what the rules of medical English make of the sentences that HTMseek's own tests read, what the robots are told word for word, and what the pages of a biomedical collection say. They may name parts of HTMseek that are not public, which this plugin's own tests may not. They need HTMseek's test database.

Set the database up once, as HTMseek's README says, with a service name of your own so that no real data is touched:

```sh
cd ../htmseek
export HTMSEEK_SERVICE_NAME=htmseekbio
RAILS_ENV=test bin/rails db:test:prepare htmseek:database htmseek:fixture:load
```

One file by itself, in HTMseek's folder:

```sh
cd ../htmseek
HTMSEEK_PLUGINS=test/fixtures/plugins:../htmseek-biomedical RUBYLIB=lib bin/rails test ../htmseek-biomedical/test/contracts_test.rb
```

No test asks the network, and none asks a language model.

CI checks HTMseek out at `develop` beside this repository, prepares its database and runs the same three commands. It runs for every pull request and every push to `main`, once a week, and when it is started by hand, then against any branch of HTMseek (`htmseek_ref`).

## Changing it

HTMseek's `Gemfile.lock` names one revision of this gem; `main` may be ahead of it. A change that needs a change of HTMseek too is proved by starting CI by hand against HTMseek's branch, and is merged here first. HTMseek's manual says how, under *Writing a plugin > The gem*.

Three things to know before a word is changed:

- **The robots were measured with these words.** `test/prompts.json` is what they are told in a biomedical collection with a PubMed source, letter for letter, and HTMseek's test compares it with what the words of this plugin make of HTMseek's instructions. Whoever changes a word in `words.rb` changes that file with it, and measures the crew again. A change of HTMseek's instructions needs the file changed here first.
- **The profile is HTM's.** `config/domains/biomedical.yml` is the file that the HTM gem has under the same name, so that a memory read with HTM's is not read anew. A test compares the two; change it in HTM first.
- **The version number does nothing by itself here.** HTMseek asks a source again for what it refused when the version of the source's plugin changes; this plugin has no source.

## What is in it that is not code

`test/prompts.json` holds the instructions of HTMseek's robots as they are worded for this domain, and the descriptions of their tools. It was written from HTMseek's own code and holds no text of any article, and nothing of anybody's collection.

The examples of questions in `words.rb` and of names in the profile (Down syndrome, leukemia, cytarabine) are examples.

## Releasing

A release is `asgard release` in the owner's workspace, on `main`: every quality gate, the package in `pkg/`, the tag `v<version>`, and the push to rubygems.org.
HTMseek's manual has the whole procedure and what HTMseek's `Gemfile` does afterwards, under *Writing a plugin > The gem*.

## Licence

MIT, see [LICENSE](LICENSE). The entity types and predicates of the profile are a subset of the Biolink Model, which is CC0.
