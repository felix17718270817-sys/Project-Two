# Air Quality at RDU Airport

This project cleans daily CO, PM2.5, and ozone measurements and compares their annual ranges and monthly patterns. The source is the EPA air-quality monitor at Raleigh-Durham International Airport. The course CSVs contain data for 2018, 2019, and January through April 2020.

## Project files

- `Wang_Yufei_Project2.Rproj` opens the project in RStudio.
- `data/` contains the three original CSV files.
- `clean_air_quality.R` defines the function for cleaning one year of data.
- `project2_draft.Rmd` is the report source.
- `assets/report-template.docx` supplies the Word styles used when knitting the report.
- `Wang_Yufei_Project2.docx` is the final Word report.

## Reproduce the report

Open the `.Rproj` file in RStudio with R 4.1 or later. The report uses Pandoc, which ships with RStudio. Install the required packages once, then run the following from the project folder.

```r
install.packages(c("rmarkdown", "knitr", "dplyr", "tidyr", "ggplot2"))
rmarkdown::render("project2_draft.Rmd", output_file = "Air_Quality_at_RDU_Airport_rendered.docx")
```

The default ozone unit is `ppm`. To render with `ppb`, pass `params = list(o3_unit = "ppb")` to `rmarkdown::render()`.

Yufei Wang · November 22, 2026
