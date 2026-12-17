I approached the data by first trying to understand the data presented to me before running multiple tests
PCA plots were made using the cell lines and treatments as the interests. This was done to see if the experimental treatment given,
which I could only assume was the experimental variable, showed variance more so than just between our cell lines when it came to gene expression.
The treatment showed to be more of a cause for variance than cell lines based on the groupings in the PCA plot.
With that information in mind a heat map was made to highlight what particular genes were overexpressed or being suppressed by the treatment.
Genes with lower than 10 reads were excluded from the analysis for better quality data. 
Quality data was farther trimmed by lowering the pvalue for relvance to .005 for futher quality data and lowering the number of false positives.




