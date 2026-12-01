# Exploratory Transcriptomic Analysis of Liver Tissue in Obesity and Type 2 Diabetes

Student computational biotechnology project | GSE15653

## Objective
Compare liver transcriptomes of 9 obese diabetic subjects and 5 lean controls using public microarray data.

## Workflow
GEO2R (limma) → exploratory heatmap → moderated t-statistic ranking → WebGestalt KEGG GSEA.

## Results
- 22,283 probes; zero at adjusted P < 0.05; minimum adjusted P = 0.0744.
- 12,502 ranked symbols, 11,966 mapped Entrez IDs.
- Ten of the 20 reported pathways met FDR ≤ 0.05; all positive NES. Carbon metabolism NES 2.315, FDR 0.002439.

![Pathways](figures/pathway_summary.png)

![Exploratory heatmap](figures/GSE15653_exploratory_heatmap.png)

## Files
- `data/`: series matrix, full GEO2R table, ranked list, heatmap values.
- `figures/`: original GEO2R screenshots and derived visualizations.
- `scripts/`: user-saved plot script and AI-assisted reconstructed comparison script (not executed in R).
- `webgestalt/`: original job archive and enrichment table.

## Reproduction
Use GEO2R GSE15653, diabetic GSM391702–391710 then control GSM391693–391697; exclude GSM391698–391701. Upload the supplied ranked gene file to WebGestalt GSEA, human gene symbol, KEGG, size 5–2000, 1000 permutations, top 10 each direction. The existing ranking excludes ambiguous symbols and selects maximum absolute t for duplicate genes.

## Limitations
Exploratory comparison, not causal or clinical; obesity and diabetes confounded, small sample, no independent validation. Pathway results not equivalent to measured pathway activity.

## Sources
- https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE15653
- https://www.webgestalt.org/
- https://www.kegg.jp/

## Contribution
Student performed online analyses and collected outputs; AI assistance was used for data organization, exploratory figures, script reconstruction and writing. Review and understand all material before presenting.
