# metaGLOBES

metagenomic landscape of baby enteric systems

## What is metaGLOBES?

metaGLOBES is a database of open source, healthy infant gut metagenomic data from around the world.
The data include taxonomic read counts generated with sunbeam, functional capacity data generated with humann,
dietary intake generated with medi, and metagenome scale metabolic models generated with micom. 

## Getting Started

To install the metaGLOBES R package you can use the following code.

```
install.packages("devtools")
devtools::install_github("connor-reid-tiffany/metaGLOBES")
library(metaGLOBES)
```
Once installed, you can load smaller data sets using base R load.

```
datasets <- c("metadata","pathway_metadata","pathway","taxa_metadata","taxa_wide")
data(list = datasets, package = "metaGLOBES")
```
This will load each data set as a promise.

To get the bigger data sets in metaGLOBES, which includes tidy data for taxa and pathway counts and metagenome scale
metabolic models, use ```get_data()```. Below is a description of data returned for each parameter of get_data().

micom_manifests: found abundance fraction and taxa abundance fractions for the metabolic models.
micom_exchanges: metabolic exchanges. Metabolic exchange data tells you the net flux of a metabolite from each taxon.
micom_MES: metabolic exchange scores. Metabolic exchange scores describe how much a metabolite is exchanged between bacteria. higher MES = more sharing.
micom_interactions_summary" summary of pairiwse interactions between taxa, shown as net flux for co consumption, donation of metabolites, and reception of metabolites.
micom_growth_rates: predicted growth rates of each taxon in the metabolic models. 
tidy_taxa_counts: a tidy dataframe of bacterial read counts. includes metaGLOBES metadata
tidy_pathway_counts: a tidy dataframe of pathway read counts. includes metaGLOBES metadata and metacyc ontology metadata.

### Dependencies

metaGLOBES has two dependencies, httr and ZenodoManager. get_data also relies on the zenodo REST API. 
Unfortunately, bots are relentlessly scraping zenodo to train language models, which can sometimes
result in slow or even failed downloads. There is nothing I can do about this, and the only real fix
would be societal changes to limit the ability of AI companies to trawl data (or better yet, get them to
financially support repositories like zenodo, KEGG, Uniprot, NCBI etc.).

## Acknowledgements

This database was created with generous help from Dr. Sean Gibbons (NYU/ Institute of Systems Biology),
, Dr. Alex Carr (Institute for Systems Biology), and my advisor Dr. Joseph Zackular (Children's Hospital of Philadelphia, Center for Microbial Medicine).
Dr. Ceylan Tanes (Children's Hospital of Philadelphia) provided substantial, helpful advice, and the broader Center for Microbial Medicine community at CHOP provided critical feedback.
