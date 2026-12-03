# bioinformatics-portfolio
Bioinformatics coursework portfolio - William Gottschalk
William Gottschalk
BIOL 2406 — Introduction to Bioinformatics
Fall 2026

This repository documents the bioinformatics skills I developed during my
introductory bioinformatics course, including:

- Unix command line navigation and cluster computing
- Quality control and trimming of sequencing data
- Read alignment and mapping
- Differential gene expression analysis
- Phylogenetic analysis


The following contains scripts,
summary results, and documentation of the methods used.


DGE Module

The purpose of this module is to show the DGE workflow carried out across R and Explore 
All batch scripts are labled with .sh. Starting from prefetch.sh to quality.sh to indexstar.sh to mapstar.sh to subread.sh. They can all be found at the following
	/courses/BIOL2406.202710/students/gottschalk.w/bioinformatics-portfolio/DGE_Module/batch_scripts
Each script has hashmarked and all data was taken from the GEO databse.
An R markdown script is added with shows the workflow to make heatmaps and PCA plots with the data.
	/courses/BIOL2406.202710/students/gottschalk.w/bioinformatics-portfolio/DGE_Module/R_scripts
The resulting Heatmaps from the two trials are added
	/courses/BIOL2406.202710/students/gottschalk.w/bioinformatics-portfolio/DGE_Module/Heatmaps
In the Northeastern HPC bash commands were used with the following

GNU bash, version 5.1.8(1)-release (x86_64-redhat-linux-gnu)
Copyright (C) 2020 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>

This is free software; you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.

