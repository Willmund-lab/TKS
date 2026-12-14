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


**graphs**
> The individual plot panels (17 PDFs: betalain and fluorescence plots, protoplast viability and transfection efficiency, and promoter-ratio plots) that were assembled into the figures. PDFs were edited using Affinity.


**Hairy roots**
> Figure-ready photographs of hairy roots expressing RUBY under the endogenous (Figure 6) and UBQ (Figure 7) promoters.

**jpg**
>JPG renderings of Figure 1 to 7 and Figure S1-S9.

**Leaf infiltration**
> Figure-ready leaf photographs and fluorescence images, one subfolder per figure panel set (strain comparison, old versus new method, NahG-p19 comparison, mStayGold/mScarlet3 fluorescence, endogenous promoters, UBQ promoter fluorescence, and the Lactuca serriola leaves).

**pdf**
> The assembled main figures (Figure 1 to 7) and supplementary figures S1 to S6 as vector PDFs.

**Protoplast**
> Plots for each protoplast optimisation step (DNA amount, protoplast density, PEG concentration, incubation time), the promoter and 3'UTR part-measurement plots, FDA viability plots, single-protoplast channel images, and the raw confocal images with their ImageJ ROI sets.

**raw**
> Unprocessed leaf-infiltration photographs (JPG), zipped by experiment and day.


**Transcriptomics**
> The Figure 4 PDF, the quality-control plots (PCA, UMAP, hierarchical clustering) and two supplementary transcriptome figures.

## Protocols
**Method S1 Leaf Infiltration**
> Detailed protocol of the leaf infiltration protocol adapted from [Zhang et al., 2020](https://doi.org/10.1016/j.xplc.2020.100028)

**Method S2 Protoplast**
> Detailed protocol of the protoplast preparation and transfection

**Method S3 Non-sterile Hairy Roots**
> Detailed protocol of the non-sterile hairy root protocols (CDB and eCDB) adapted from [Cao, Xie, Song, Lu, et al., 2023](https://doi.org/10.1016/j.xinn.2022.100345) and [Cao, Xie, Song, Zhao, et al., 2023](https://doi.org/10.59717/j.xinn-life.2023.100040)

**Method S4**
> Further details of the methods that were not included in Material and Methods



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