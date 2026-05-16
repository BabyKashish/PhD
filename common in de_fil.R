setwd("/Users/manishkumar/Desktop/gene expression/")

id1=read.csv("fil_Gse20186.csv")
rownames(id1)= id1$Symbol
id1= t(id1)
write.csv(id1,"T__Gse20186.csv")


id2=read.csv("fil_Gse20295.csv")
rownames(id2)= id2$Symbol
id2= t(id2)
write.csv(id2,"T__Gse20295.csv")

id3=read.csv("fil_Gse20333.csv")
id3=id3 %>%
  group_by(Symbol) %>%
  summarise_if(is.numeric, mean)
rownames(id3)= id3$Symbol
id3= t(id3)
write.csv(id3,"T__Gse20333.csv")

id4=read.csv("fil_Gse24378.csv")
rownames(id4)= id4$Symbol
id4= t(id4)
write.csv(id4,"T__Gse24378.csv")

id5=read.csv("fil_Gse42966.csv")
id5=id5 %>%
  group_by(Symbol) %>%
  summarise_if(is.numeric, mean)
rownames(id5)= id5$Symbol
id6= t(id5)
write.csv(id5,"T__Gse42966.csv")

id6=read.csv("fil_Gse43490.csv")
rownames(id6)= id6$Symbol
id6= t(id6)
write.csv(id6,"T__Gse43490.csv")

id7=read.csv("fil_Gse8397.csv")
rownames(id7)= id7$Symbol
id7= t(id7)
write.csv(id7,"T__Gse8397.csv")

