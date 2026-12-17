library(readxl)
library(tidyverse)
library(writexl)
library(janitor)

hpv <- read_xlsx("data/Final Data-Cleaned.xlsx")


hpv <- hpv |> 
  mutate(across(where(is.character), as.factor))


for (x in names(hpv)){
  
  xlabel <- str_replace_all(x, "_", " ")
  xlabel <- str_to_sentence(xlabel)
  print(xlabel)
  
  attr(hpv[[x]], 'label') <- xlabel
}



hpv <- hpv |> 
  clean_names()




write_rds(hpv, "data/hpv.rds")
