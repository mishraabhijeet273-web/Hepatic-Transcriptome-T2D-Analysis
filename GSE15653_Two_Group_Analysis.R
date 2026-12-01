# GSE15653: reconstructed two-group differential expression workflow
# Independent reconstruction; not the original GEO2R-generated analysis script.
# Requires R packages GEOquery, Biobase, limma.
# Contrast: obese diabetic liver minus lean control liver.
library(GEOquery)
library(Biobase)
library(limma)

gsets <- getGEO("GSE15653", GSEMatrix=TRUE, getGPL=FALSE)
idx <- if (length(gsets)>1) grep("GPL96", names(gsets)) else 1L
stopifnot(length(idx)==1L)
ex <- exprs(gsets[[idx]])
diabetic <- paste0("GSM", 391702:391710)
control <- paste0("GSM", 391693:391697)
ids <- c(diabetic, control)
stopifnot(all(ids %in% colnames(ex)))

# Automatic log2 transformation rule from uploaded GEO2R plotting script.
qx <- as.numeric(quantile(ex, c(0, .25, .5, .75, .99, 1), na.rm=TRUE))
if (qx[5]>100 || (qx[6]-qx[1]>50 && qx[2]>0)) {
  ex[ex<=0] <- NA_real_
  ex <- log2(ex)
}
ex <- ex[, ids, drop=FALSE]
group <- factor(c(rep("diabetic", 9), rep("control", 5)),
                levels=c("diabetic", "control"))
design <- model.matrix(~0 + group)
colnames(design) <- levels(group)
fit <- lmFit(ex, design)
contrast <- makeContrasts(diabetic-control, levels=design)
fit <- eBayes(contrasts.fit(fit, contrast))
results <- topTable(fit, number=Inf, adjust.method="BH", sort.by="P")
results <- data.frame(ID=rownames(results), results, row.names=NULL)
write.table(results, "GSE15653_reconstructed_results.tsv",
            sep="\t", quote=FALSE, row.names=FALSE)
write.table(data.frame(Sample=ids, Group=group), "GSE15653_sample_groups.tsv",
            sep="\t", quote=FALSE, row.names=FALSE)
capture.output(sessionInfo(), file="GSE15653_session_info.txt")
cat("Tested probes:", nrow(results), "\n")
cat("Adjusted P < 0.05:", sum(results$adj.P.Val < 0.05, na.rm=TRUE), "\n")
# Compare the exported probe IDs, logFC, t and adjusted P values with
# the original GEO2R download before claiming exact reproducibility.
