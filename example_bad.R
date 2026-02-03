library(readxl)
library(reshape2)
library(vegan)
library(stats)
tbl_abiotic_biotic_forage_length <- read_excel("tbl_abiotic_biotic_forage_length.xlsx")
factors              = tbl_abiotic_biotic_forage[,c(2:5,8,10,11)]
site_sp_gr           = tbl_abiotic_biotic_forage_length[,c(2,13,57,60)]
site_sp_mat          = dcast(site_sp_gr,Reference+gr~spp_code,value.var = "CPUE",fun.aggregate = sum, drop=TRUE)
factor_unique          = dcast(factors,Reference+Bay+Zone+Grid+Season+Stratum+Year~., drop=TRUE)

forage_dist          = vegdist(site_sp_mat[,3:58],method ="bray")
grp                  = as.factor(site_sp_mat[,2])

rm(site_sp_gr,site_sp_mat,tbl_abiotic_biotic_forage_length)

memory.limit(384000)

Rprof(filename = "Rprof2.out", append = FALSE, interval = 2,
      memory.profiling = TRUE, gc.profiling = FALSE, 
      line.profiling = TRUE, numfiles = 100L, bufsize = 10000L)
forage_gear_manova   = adonis_edit(forage_dist~grp,perm=3,method="bray",sqrt.dist = TRUE,parallel=1,mem = 256000)
memory.size()
gc()
Rprof(NULL)
save.image()

edit(adonis2)
edit(anova)
edit(adonis)
edit(vegan:::getPermuteMatrix)
write.csv(site_sp_mat,file="site_sp_mat.csv")
write.csv(grp,file="grp.csv")
gc()
length(grp)
rhs.frame <- model.frame(grp~NULL,drop.unused.levels = TRUE)
rhs = model.matrix(grp~NULL,rhs.frame)
grps = attr(rhs,"assign")

op.c <- options()$contrasts
options(contrasts = c("contr.sum", "contr.poly"))
rhs <- model.matrix(grp~NULL, rhs.frame)
options(contrasts = op.c)
nrow(qrhs)

rm(forage_dist)


edit(vegdist)

forage_dist = wrap(forage_dist)
forage_dist = as.matrix(forage_dist)
nrow(forage_dist)
