setwd("/Users/manishkumar/Desktop/gene expression/")
id1=read.csv("Gse20186_pl96_exp.txt")
id1 %>%
  group_by(Symbol.y) %>%
  summarise_if(is.numeric, mean)
id1= na.omit(id1)

id2= read.csv("Gse20295_exp.txt")
id2 %>%
  group_by(Symbol.y) %>%
  summarise_if(is.numeric, mean)
id2= na.omit(id2)


id3= read.csv("Gse20333_exp.txt")
id3 %>%
  group_by(Symbol.y) %>%
  summarise_if(is.numeric, mean)
id3= na.omit(id3)


id4 = read.csv("Gse24378_exp.txt")
id4$Symbol.y= id5$Symbol.y
id4 %>%
  group_by(Symbol.y) %>%
  summarise_if(is.numeric, mean)
id4= na.omit(id4)

id5= read.csv("Gse42966_exp.txt")
id5 %>%
  group_by(Symbol.y) %>%
  summarise_if(is.numeric, mean)
id5= na.omit(id5)

id6= read.csv("Gse43490_exp.txt")
id6 %>%
  group_by(Symbol.y) %>%
  summarise_if(is.numeric, mean)
id6= na.omit(id6)

id7=read.csv("Gse8397_gpl96_exp.txt")
id7 %>%
  group_by(Symbol.y) %>%
  summarise_if(is.numeric, mean)
id7= na.omit(id7)





head(id1)
mer= merge(id1,id2,by="Symbol.y")
mer1= merge(mer,id3,by="Symbol.y")
mer2= merge(mer1,id4,by="Symbol.y")
mer3= merge(mer2,id5,by="Symbol.y")
mer4= merge(mer3,id6,by="Symbol.y")
mer5= merge(mer4,id7,by="Symbol.y")

cols.dont.want = c("Entrez.Gene.x", "Entrez.Gene.y", "Entrez.Gene.x", "Entrez.Gene.y", "Entrez.Gene")
data <- mer5[, ! names(mer5) %in% cols.dont.want, drop = F]
data1=data %>%
  group_by(Symbol.y) %>%
  summarise_if(is.numeric, mean)
rownames(data1)= data1$Symbol.y

write.csv(data1,"common_cmbined_normalised_data.csv")
cmbn=read.csv("common_cmbined_normalised_data.csv")

data1=cmbn %>%
  group_by(Symbol.y) %>%
  summarise_if(is.numeric, mean)
rownames(data1)=data1$Symbol.y
dat2= t(data1)
write.csv(dat2,"T_common_cmbined_normalised_data.csv")
##############################################################








