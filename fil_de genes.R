setwd("E:\\oxidative phosphorylation\\oxphos\\gene expression")

de_Gse20186=as.data.frame(read.csv("DE_gse20186.csv")[,1])
colnames(de_Gse20186)="Entrez.Gene"

de_Gse20295=as.data.frame(read.csv("DE_gse20295.csv")[,2])
colnames(de_Gse20295)="Entrez.Gene"

de_Gse20333=as.data.frame(read.csv("DE_Gse20333.csv")[,1])
colnames(de_Gse20333)="Entrez.Gene"

de_Gse24378=as.data.frame(read.csv("DE_Gse24378.csv")[,1])
colnames(de_Gse24378)="Entrez.Gene"

de_Gse42966=as.data.frame(read.csv("DE_Gse42966.csv")[,1])
colnames(de_Gse42966)="Entrez.Gene"

de_Gse43490=as.data.frame(read.csv("DE_Gse43490.csv")[,1])
colnames(de_Gse43490)="Entrez.Gene"

de_Gse8397=as.data.frame(read.csv("DE_Gse8397.csv")[,1])
colnames(de_Gse8397)="Entrez.Gene"

Gse20295=read.csv("Gse20295_exp.txt")
Gse20186=read.csv("Gse20186_pl96_exp.txt")
Gse20333=read.csv("Gse20333_exp.txt")
Gse24378=read.csv("Gse24378_exp.txt")
Gse42966=read.csv("Gse42966_exp.txt")
Gse43490=read.csv("Gse43490_exp.txt")
Gse8397=read.csv("Gse8397_gpl96_exp.txt")
head(Gse20186)



fil_Gse20186= merge(Gse20186, de_Gse20186, by= "Entrez.Gene" )
fil_Gse20186= na.omit(fil_Gse20186)
length(unique(fil_Gse20186$Symbol.y))
write.csv(fil_Gse20186,"fil_Gse20186.csv")

fil_Gse20295= merge(Gse20295, de_Gse20295, by= "Entrez.Gene" )
fil_Gse20295= na.omit(fil_Gse20295)
write.csv(fil_Gse20295,"fil_Gse20295.csv")

fil_Gse20333= merge(Gse20333, de_Gse20333, by= "Entrez.Gene" )
fil_Gse20333= na.omit(fil_Gse20333)
write.csv(fil_Gse20333,"fil_Gse20333.csv")

fil_Gse24378= merge(Gse24378, de_Gse24378, by= "Entrez.Gene" )
fil_Gse24378= na.omit(fil_Gse24378)
write.csv(fil_Gse24378,"fil_Gse24378.csv")

fil_Gse42966= merge(Gse42966, de_Gse42966, by= "Entrez.Gene" )
fil_Gse42966= na.omit(fil_Gse42966)
write.csv(fil_Gse42966,"fil_Gse42966.csv")

fil_Gse43490= merge(Gse43490, de_Gse43490, by= "Entrez.Gene" )
fil_Gse43490= na.omit(fil_Gse43490)
write.csv(fil_Gse43490,"fil_Gse43490.csv")

fil_Gse8397= merge(Gse8397, de_Gse8397, by= "Entrez.Gene" )
fil_Gse8397= na.omit(fil_Gse8397)
write.csv(fil_Gse8397,"fil_Gse8397.csv")

#############################################################################
# fil_Gse20186= read.csv("fil_Gse20186.csv")
# library(dplyr)
# fil_Gse20186=fil_Gse20186 %>%
#   na_if("") %>%
#   na.omit
# write.csv(fil_Gse20186,"fil_Gse20186.csv", row.names = F)
# 
# fil_Gse20295= read.csv("fil_Gse20295.csv")
# fil_Gse20295=fil_Gse20295 %>%
#   na_if("") %>%
#   na.omit
# write.csv(fil_Gse20295,"fil_Gse20295.csv", row.names = F)
# 
# fil_Gse20333= read.csv("fil_Gse20333.csv")
# fil_Gse20333=fil_Gse20333 %>%
#   na_if("") %>%
#   na.omit
# write.csv(fil_Gse20333,"fil_Gse20333.csv", row.names = F)
# 
# fil_Gse24378= read.csv("fil_Gse24378.csv")
# fil_Gse24378=fil_Gse24378 %>%
#   na_if("") %>%
#   na.omit
# write.csv(fil_Gse24378,"fil_Gse24378.csv", row.names = F)
# 
# fil_Gse42966= read.csv("fil_Gse42966.csv")
# fil_Gse42966=fil_Gse42966 %>%
#   na_if("") %>%
#   na.omit
# write.csv(fil_Gse42966,"fil_Gse42966.csv", row.names = F)
# 
# fil_Gse43490= read.csv("fil_Gse43490.csv")
# fil_Gse43490=fil_Gse43490 %>%
#   na_if("") %>%
#   na.omit
# write.csv(fil_Gse43490,"fil_Gse43490.csv", row.names = F)
# 
# fil_Gse8397= read.csv("fil_Gse8397.csv")
# fil_Gse8397=fil_Gse8397 %>%
#   na_if("") %>%
#   na.omit
# write.csv(fil_Gse8397,"fil_Gse8397.csv", row.names = F)
# 
# 
# 
# fil_Gse24378[!(is.na)]
# library(dplyr)
# fil_Gse24378=fil_Gse24378 %>%
#   # recode empty strings "" by NAs
#   na_if("") %>%
#   # remove NAs
#   na.omit
# 
# 
# 
