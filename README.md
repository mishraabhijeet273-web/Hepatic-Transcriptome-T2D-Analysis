# Exploratory Transcriptomic Analysis of Liver Tissue in Obesity and Type 2 Diabetes

Student computational biotechnology project | GSE15653

## Objective
Compare liver transcriptomes of 9 obese diabetic subjects and 5 lean controls using public microarray data.

## Workflow
GEO2R (limma) → exploratory heatmap → moderated t-statistic ranking → WebGestalt KEGG GSEA.

## Results
- 22,283 probes; zero at adjusted P < 0.05; minimum adjusted P = 0.0744.
- 12,502 ranked symbols, 11,966 mapped Entrez IDs.
- 10 of the 20 reported pathways met FDR ≤ 0.05; all positive NES. Carbon metabolism NES 2.315, FDR 0.002439.

![Pathways](pathway_summary.png)

![Exploratory heatmap](GSE15653_exploratory_heatmap.png)

## Files
- GEO2R differential expression results and original dataset.
- Ranked gene list and pathway enrichment results.
- Volcano plot, heatmap, UMAP and pathway visualizations.
- Original R plotting scripts and reconstructed analysis script.
- Research report and original WebGestalt results.

## Reproduction
Use GEO2R GSE15653, diabetic GSM391702–391710 then control GSM391693–391697; exclude GSM391698–391701. Upload the supplied ranked gene file to WebGestalt GSEA, human gene symbol, KEGG, size 5–2000, 1000 permutations, top 10 each direction. The existing ranking excludes ambiguous symbols and selects maximum absolute t for duplicate genes.

## Limitations
Exploratory comparison, not causal or clinical; obesity and diabetes confounded, small sample, no independent validation. Pathway results not equivalent to measured pathway activity.

## Sources
- https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE15653
- https://www.webgestalt.org/
- https://www.kegg.jp/

## Contribution
I performed the online transcriptomic and pathway enrichment analyses using GEO2R and WebGestalt, collected the results and explored their biological relevance.

AI tools supported data organization, visualization, script reconstruction and scientific documentation.
