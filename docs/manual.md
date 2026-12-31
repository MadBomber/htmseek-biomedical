# Biomedical in HTMseek: manual

This plugin adds one domain, **Biomedical**, that a collection can be read as. In such a collection HTMseek looks for genes, diseases, chemicals and six more kinds of name, calls the documents "medical articles", knows the MeSH headings as a vocabulary, and tells the robots of Ask that they write for a medical researcher.

It is not a source: it brings no documents, no form on the Sources page and no settings. It asks nothing of the network.

HTMseek's manual is the folder `docs/` of [its repository](https://github.com/MadBomber/htmseek); the pages named here are pages of it.

## What it needs

- Nothing outside HTMseek: no program, no key, no network access.
- No other plugin. The PubMed plugin needs this one, so the two are left out together (see [Without the plugin](#without-the-plugin)).
- For MeSH headings to become tags, the MeSH vocabulary has to be imported once into the database. That is done outside this plugin; see HTMseek's manual, the page *MeSH headings*.

## Choosing it for a collection

On **Collections**, the form for a new collection has the field **Read its documents as**. With this plugin its list has **Biomedical** beside **General**. The form opens with *General* chosen.

The form says of the field: "Says which kinds of names are looked for in the documents, and how they are related. It is chosen for good." So choose Biomedical when you make the collection. The domain cannot be changed afterwards.

Any source can fill a biomedical collection. What a source brings and how it is attached is in HTMseek's manual, the page *Sources*, and in the manual of that source.

## Kinds of names

In a biomedical collection the models are asked for these nine kinds of name, and for no others.

| Kind, as the pages call it | In the plural | What it is, with the profile's example | Colour |
|---|---|---|---|
| Disease | Diseases | a disease, syndrome, symptom or abnormal finding in a patient, such as Down syndrome | 1 |
| Chemical | Chemicals | a drug, metabolite, reagent or other substance, such as cytarabine | 2 |
| Gene | Genes | a gene or its protein product, by symbol or name, such as HMGN1 | 3 |
| Biological process | Biological processes | a process or pathway in a cell or organism, such as apoptosis | 4 |
| Anatomy | Anatomy | an organ, tissue or other part of the body, such as atrioventricular canal | 5 |
| Cell type | Cell types | a kind of cell in the body, such as cardiomyocyte | 6 |
| Variant | Variants | a specific change in a DNA or protein sequence, such as p.Val600Glu | 7 |
| Species | Species | an organism or group of organisms, by common or scientific name, such as Mus musculus | 8 |
| Cell line | Cell lines | a named line of cultured cells, such as HEK293 | none |

A General collection has five other kinds instead: People, Organizations, Places, Products and Events.

Where you meet the kinds:

- **Search**, in the column beside the results: the names in the texts are counted in one group for each kind, under its plural (**Diseases**, **Chemicals**, and so on), in the order of the table.
- **Graph**: a name that documents share is drawn in the colour of its kind, and the line below the picture names the kinds.

**Colours.** The plugin names no colour. Each of the first eight kinds has a place, 1 to 8, in the palette of eight colours that every theme has. So a disease has the first colour of your theme, whichever theme you chose, and the same kind has the same colour on every page. *Cell line* has no place, so it has no colour of its own.

The plugin brings no theme of its own.

## The words on the pages

A biomedical collection calls its documents **medical articles**. A General collection says "documents" in the same places. Some of the sentences that change:

- the start page: "… medical articles in *the collection's name*. Search, then narrow until you have what you need.", the link **All medical articles**, and the chart **Medical articles by year**
- above the results of a search: "… of … medical articles"
- in **Ask**: "The crew reads the whole collection, … medical articles."
- in the **Graph** tab: "Shared by these medical articles"

**Searches to try.** While nothing narrows the search, a line beginning **Try** offers these five, each a button that searches for it:

- obstructive sleep apnea in children
- does exercise help people think more clearly
- myeloid leukemia of Down syndrome
- caregivers under stress
- muscle strength in the last 5 years

They are examples that come with the plugin. They are not made from your collection, so one of them may find nothing in yours.

**Questions to start from.** In **Ask**, under the heading **Questions to start from**, you find two sorts:

- Questions made from your own documents, in two forms: **What treats …?** and **Which genes are linked to …?**, each with the name of a disease. A disease is offered when at least two of the documents that are asked name it and also name something that could be the answer: a chemical for the first form, a gene for the second. (One is enough when only one document is asked.) Up to three diseases are offered for each form, those of the most such documents first, and each says how many there are.
- While the search is not narrowed, six questions that come with the plugin, such as "Which drugs are studied in leukemia?" and "Which genes on chromosome 21 are linked to disease?". Like the searches above they are examples and do not depend on your collection.

In the list of the robots beside the question, the *Cataloguer* "looks up diseases, drugs and genes".

## What the robots are told

The robots of **Ask** are small models that follow instructions. In a biomedical collection the words of those instructions come from this plugin:

- They write for "a medical researcher", and questions are "about medicine".
- Two texts are about the same thing when they are about the same disease. What is done in them is called a treatment.
- A question may name a disease, a gene, a drug or a treatment, and may ask for all drugs, genes, diseases or treatments. The kind *Chemical* also stands for drugs, and *Biological process* also for treatments and procedures.
- The words "patient" and "patients" are in nearly every medical text, so they do not count when two texts are compared.
- A number that is part of a name is not taken for a number of the study: "trisomy 21", "chromosome 21", "phase 2", "grade 2", "type 2", "COVID-19".
- A last sentence about a trial's registration or a copyright is not taken for the conclusion of an article.

The plugin calls no model itself and adds no step to the reading of a document. The models still do the same work for each document as in any collection; only what they are asked to look for differs. How long a reading takes is in HTMseek's manual, the page *Sources*.

## MeSH headings and reference lists

**MeSH** is the vocabulary of a biomedical collection: the headings of the National Library of Medicine. The plugin tells HTMseek what to call them and where a heading is explained. So in a biomedical collection:

- a tag that is a MeSH heading is called a **MeSH heading**, and its drawer has **Place in the MeSH tree** and a part **In MeSH** with the heading's code; the code is a link to the heading's record at `meshb.nlm.nih.gov`, which opens in a new tab
- the drawer of a document lists its **MeSH headings** apart from its other tags
- the column of Search counts headings in a group called **MeSH**, once documents have some

The plugin does not fetch headings and does not hold the vocabulary:

- Which headings an article has is asked of PubMed by the PubMed plugin, for documents of a PubMed source in a biomedical collection. See that plugin's manual.
- The vocabulary itself is imported once, as HTMseek's manual says, on the page *MeSH headings*. Without it everything else works.

**Reference lists.** The profile names three published lists that names can be looked up in: **MeSH**, **HGNC genes** and **Gene Ontology**. The plugin brings none of them and loads none. It gives them their titles, which the Plugins page and the Memory view use when such a list is stored in the database. The profile says that gene symbols keep their capitals (CAT is a gene), and that names from MeSH and the Gene Ontology are compared without regard to capitals.

**Headings that group nothing.** The profile lists ten MeSH headings that indexers put on most articles and that tell no article from another: Humans, Animals, Male, Female, Infant, Child, Adolescent, Adult, Middle Aged, Aged.

## Relations in the profile

The profile that a biomedical collection is read with names ten ways in which two names can be related, and which kinds each may join:

| Relation | From | To |
|---|---|---|
| associated with | gene | disease |
| expressed in | gene | anatomy, cell type |
| regulates | gene, chemical | gene, biological process |
| interacts with | gene, chemical | gene, chemical |
| treats | chemical | disease |
| predisposes to | chemical | disease |
| biomarker for | gene, chemical | disease |
| has phenotype | disease | disease |
| causes | gene, variant, chemical | disease |
| part of | anatomy, biological process | anatomy, biological process |

The kinds and relations are a part of the Biolink Model. The profile is the same file that HTM has under the name `biomedical`.

## On the other pages

- **Plugins**: under **Domains** there is a card **Biomedical** (`htmseek-biomedical`). It says how many collections picked it ("picked by 2 collections", or "not picked yet"), and names its vocabulary, its kinds of name and its reference lists.
- **Collections**: the list shows the domain of each collection.
- **Memory**, in the findings about the health of the memory: where propositions have a date of their own, the sentence gives the plugin's example, "such as the day a trial was registered".

## Without the plugin

To run HTMseek without it, leave out the PubMed plugin as well:

```sh
HTMSEEK_PLUGINS=plugins:-biomedical:-pubmed
```

With `-biomedical` alone HTMseek does not start, and says: "htmseek-pubmed needs the plugin biomedical, which is not installed. Install htmseek-biomedical (docs/managing/plugins.md says how), or take htmseek-pubmed out."

What then happens to a biomedical collection:

- Nothing is deleted. Its documents, names, tags and headings stay as they are, and it can still be searched.
- It is read as General until the plugin is back. The pages say "documents", the five kinds of General are asked for when a document is read, and the examples and questions of this manual are gone.
- The **Collections** page says in its row: "General. The plugin of its domain, biomedical, is missing".
- The **Plugins** page says at the top: "The plugin of the domain biomedical is not installed: *the collection's name* is read as General." It also says why the plugin is not loaded: "htmseek-biomedical is installed and not loaded: HTMSEEK_PLUGINS leaves it out (-biomedical). Its sources are not read."
- Nothing is recorded as read with another domain. When the plugin is loaded again, the collection is biomedical as before.
- **Biomedical** is no longer in the list of the form for a new collection.

What holds for every plugin that is left out is in HTMseek's manual, the page *Plugins*.

## Known gaps

- **The rules for relations show nowhere.** The plugin holds rules of medical English that read from a sentence how two names are related ("treated with", "caused by", "is a biomarker for" and others), and that tell who was studied from what was found. At this state of HTMseek no page shows what these rules read. The plugin says of them: "When the rules were written, 103 were read by hand and 89 were right; most of the others had the direction reversed."
- **No settings.** Nothing of the domain can be changed on the Settings page: not the kinds, not the words, not the examples.
- **No theme.** The colours are those of the theme you chose.
- **Cell line has no colour of its own**, and the robots of Ask are not told of it as a kind to ask for.
- **The examples are fixed.** They were written about one field of medicine (Down syndrome, leukemia, exercise) and are the same in every biomedical collection.
- **No list is loaded.** MeSH, HGNC and the Gene Ontology are named, not brought.
- **A domain is for good.** A collection that was made as General cannot be made Biomedical later, and the other way round.
