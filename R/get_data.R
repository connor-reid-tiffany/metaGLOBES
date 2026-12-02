#' get_data
#'
#' Get larger metaGLOBES data from zenodo repository directly into your R environment
#'
#'  @param data_type A string of which data you want to retrieve. One of the following: micom_manifests, micom_exchanges, micom_MES, micom_interactions, micom_interactions_summary, micom_growth_rates, tidy_taxa_counts, tidy_pathway_counts
#'
#' @return A data frame
#' @importFrom zen4R ZenodoManager
#' @importFrom readr read_csv
#'
#' @examples
#' micom_manifests <- get_data(data_type = "micom_manifests")
#' @export
get_data <- function(data_type){
#Initialize the Zenodo manager
zenodo <- ZenodoManager$new(logger = "INFO")
#get metaGLOBES record
rec <- zenodo$getRecordByDOI("https://doi.org/10.5281/zenodo.22709562")
#Extract the metadata for the files attached to the record
files <- rec$listFiles()
#get the correct download link
download_url <- switch(data_type,
                   micom_manifests = files[files$filename=="manifests_micom_genus_metaGLOBESv1.csv",]$download,
                   micom_exchanges = files[files$filename=="exchanges_genus_micom_metaGLOBESv1.csv",]$download,
                   micom_MES = files[files$filename=="MES_metaGLOBESv1.csv",]$download,
                   micom_interactions = files[files$filename=="interactions_micom_genus_metaGLOBESv1.csv",]$download,
                   micom_interactions_summary = files[files$filename=="interactions_summary_micom_genus_metaGLOBESv1.csv",]$download,
                   micom_growth_rates = files[files$filename=="micom_genus_growth_rates_metaGLOBESv1.csv",]$download,
                   tidy_taxa_counts = files[files$filename=="filtered_tidy_metaglobes_taxa.csv",]$download,
                   tidy_pathway_counts = files[files$filename=="tidy_pathway_data_metaglobes.csv",]$download)
#Read the URL stream into an R data frame
df <- read_csv(download_url)

return(df)
}
