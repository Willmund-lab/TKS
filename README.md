[![DOI](https://img.shields.io/badge/bioRxiv-2026-B31B1B)](https://www.biorxiv.org/content/10.64898/2026.12.05.771388v1)
# Building the experimental foundations for rubber dandelion as a plant model system

![Graphical Abstract](Figures/jpg/Figure_1.jpg)


# Overview:
## Constructs
All plasmid sequences used in this study in genbank format. <br> <br>

*Note*: This is the same file that is provided in Data S1.

## Data
Contains underlying data that was used to generate Figures or raw data that is too big to be submitted.

### Leaf infiltration
 **Agro Strain Comparison**  
  > __Data used in Figure 2 a,b:__ *Betalain_measurements_Agro_Strain_Comparison.xlsx* <br>
  __Jupyter notebook:__ Agro_Strain_Comp_Betalain_calc.ipynb

  **Endogenous Promoters TKS**  
  > __Data used in Figure 6 a,b:__ *Betalain_measurements_endogenous_promoters_tks.xlsx* <br>
  __Jupyter notebook:__ Endogenous_Promoters_TKS_Betalain_calc.ipynb

  **Lactuca**  
  > __Data used in Figure S8:__ *Lactuca_measurement.xlsx* <br>
  __Jupyter notebook:__ Lactuca_Betalain_calc.ipynb

  **Method Comparison**  
  > __Data used in Figure 2 c,d:__ *Method_Comparison_measurement.xlsx* <br>
  __Jupyter notebook:__ Method_Comparison_Betalain_calc.ipynb

  **NahG-P19 Comparison**
  > __Data used in Figure 2 e,f:__ *NahG-P19_Comparison_measurement.xlsx* <br>
  __Jupyter notebook:__ NahG-P19_Comparison_Betalain_calc.ipynb

  **UBQ Promoter Fluorescence**  
  > __Data used in Figure 7 c:__ *Fluorescence_UBQ_measurement.xlsx* <br>
  __Jupyter notebook:__ UBQ_Fluorescence_calc.ipynb

  **Whole Leaf Fluorescence**  
  > __Data used in Figure 2 h:__ *Fluorescence_measurement.xlsx* <br>
  __Jupyter notebook:__ Fluorescence_calc.ipynb

### Protoplast
**FDA Stain**  
  > __Data used in Figure 3 a,b:__ *FDA_stain.xlsx* <br>
  __Jupyter notebook:__ FDA_Stain_calc.ipynb

**Fluorescence**  
  > __Data used in Figure 3 i:__ *Transformation_Efficiency.xlsx* <br> 
  > __Data used in Figure S1:__ *Fluorescence_Protoplast.xlsx* <br>
  __Jupyter notebook:__ Fluorescence_Protoplast_calc.ipynb

#### Toolbox 
  >
  >**Promoter-5'UTR**  
  >>__Data used in Figure 5 a:__ *Promoter-5'UTR_Protoplast_measurement.xlsx* <br>
  >>__Jupyter notebook:__ Promoter-5'UTR_Ratio_calc.ipynb
  >
  >**3'UTR**  
  >>__Data used in Figure 5 b:__ *3'UTR_Protoplast_measurement.xlsx* <br>
  >>__Jupyter notebook:__ 3'UTR_Ratio_calc.ipynb


#### Transfection Optimization 
  >
  >**DNA Concentration**
  >> __Data used in Figure 3 c:__ *DNA_Concentration_measurement.xlsx* <br>
  >>__Jupyter notebook:__ DNA_Concentartion_calc.ipynb
  >
  >**Incubation Time**
  >> __Data used in Figure 3 f:__ *Incubation_Time_measurement.xlsx* <br>
  >>__Jupyter notebook:__ Incubation_Time_calc.ipynb
  >
  >**PEG Concentration**
  >> __Data used in Figure 3 e:__ *PEG_Concentration_measurement.xlsx* <br>
  >>__Jupyter notebook:__ PEG_Concentration_calc.ipynb
  >
  >**Protoplast Concentration**
  >>__Data used in Figure 3 d:__ *Protoplast_Concentration_measurement.xlsx* <br>
  >>__Jupyter notebook:__ Protoplast_Concentration_calc.ipynb

**UBQ Luciferase**
  > __Data used in Figure 7 a:__ *UBQ_Protoplast_measurement.xlsx* <br>
  __Jupyter notebook:__ UQB_Ratio_calc.ipynb


### Transcriptomics
**analysis**
> Downstream R and Python analysis of the quantifications: the DESeq2 quality-control report (DESeq2_analysis.Rmd and its rendered .html), the sample metadata (meta.csv), the transcript-to-gene table (tx2gene_geneid.txt), mapping.ipynb for looking up related protein records in the genome annotation, and plotting_figures.ipynb, which selects the stably expressed genes by mean and variance and draws the transcriptome figures.

**annotation_transfer**
>AlphaFold 3 structure predictions for 24 proteins (five models, confidence summaries and MSAs per protein under AF3/results/, with the top model converted to PDB under AF3/pdb/), used for annotation transfer.

**DGE**
> Differential-expression output for 12 tissue and stage groups plus pooled leaf and root groups: gene lists per group (reports/*.xlsx), interactive MD-plot reports (MA_reports/), and the annotation files they rely on (external/: genome GFF and eggNOG-mapper annotations).

**external**
>The genome-annotation protein FASTA (GWHBCHF00000000.Protein.faa) used for ID lookups in analysis/mapping.ipynb.

**pipeline**
>Nextflow (DSL2) workflow (main.nf, nextflow.config, multiqc_config.yaml, and modules/ for SRA download, Falco QC before and after trimming, fastp, Salmon and MultiQC) with containerised tools, plus results/ holding per-sample QC reports, trimmed-read statistics and Salmon quantifications for the 36 public RNA-seq runs (CRR258985 to CRR259020).

**processed_data**
>Intermediate tables produced by the analysis: the gene-by-sample count matrix (counts.csv), PCA and UMAP coordinates with sample metadata, and per-gene mean and standard deviation of VST- and rlog-transformed expression.

## Figures
![TKS plant showing betalain accumulation](Figures/Tks_RUBY_pot.jpg)

Figures/Leaf infiltration:
Figures/Protoplast:
Figures/Hairy roots:
All images that were used for Figure generation

Figures/jpg: Figures in jpg format (smaller in size; compression)
Figures/pdf: Figures in pdf format (as used in the manuscript)

Figures/raw: Raw images of everything

Figures/Transcriptomics: graphs used in Figure 4; Figure S1/S2




## Citation
Cite [this work](https://doi.org/10.64898/2026.12.05.771388)
```bibtex
@article{Burgis2026,
  title     = {Building the experimental foundations for rubber dandelion as a
                 plant model system},
  ISSN      = {2055-0278},
  url       = {https://doi.org/10.64898/2026.12.05.771388},
  DOI       = {10.64898/2026.12.05.771388},
  journal   = {bioRxiv},
  institution = {biorxiv},
  author    = {Burgis, Michael and Schmitt, Anne and Wagner, Merle and
                 Brinkmann, Cedric and Engelsdorf, Timo and Brophy, Jennifer and
                 Willmund, Felix and Inckemann, Ren\'{e}},
  year      = {2026},
  month     = dec 
}