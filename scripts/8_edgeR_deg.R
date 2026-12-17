#!/usr/bin/env Rscript
# Environment: Local macOS (R v3.6.3, edgeR v3.28.1)
# Prerequisite: Run after 7_prepDE.sh in the same directory.

library(edgeR)

dat = read.csv("gene_count_matrix.csv", row.names = 1)
dat = dat[, paste0("data_", 1:18)]

group.effect = factor(c(
  "limb.int", "limb.blast", "skin.int", "skin.inj",
  "limb.int", "limb.blast", "skin.int", "skin.inj",
  "limb.int", "limb.blast", "skin.int", "skin.inj",
  "limb.int", "limb.blast", "limb.int", "limb.blast",
  "skin.int", "skin.inj"
))
group.pair = factor(c(1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 8, 9, 9))

limb.idx = c(1, 2, 5, 6, 9, 10, 13, 14, 15, 16)
skin.idx = c(3, 4, 7, 8, 11, 12, 17, 18)

limb.dat = dat[limb.idx]
skin.dat = dat[skin.idx]

limb.grp = factor(group.effect[limb.idx])
skin.grp = factor(group.effect[skin.idx])

limb.pair = factor(group.pair[limb.idx])
skin.pair = factor(group.pair[skin.idx])

# 1. Pooled limb (intact vs. blastema)
D1 = DGEList(limb.dat)
D1 = calcNormFactors(D1)
design1 = model.matrix(~limb.grp)
D1 = estimateDisp(D1, design1)

fit1 = glmQLFit(D1, design1)
lrt1 = glmQLFTest(fit1)

top0.limb = topTags(lrt1, p.value = 0.01, n = 50000)
write.table(top0.limb, "p_value_0.01_top.pooled.limb.txt", sep = "\t", quote = FALSE)

# 2. Pooled skin (intact vs. injured)
D2 = DGEList(skin.dat)
D2 = calcNormFactors(D2)
design2 = model.matrix(~skin.grp)
D2 = estimateDisp(D2, design2)

fit2 = glmQLFit(D2, design2)
lrt2 = glmQLFTest(fit2)

top0.skin = topTags(lrt2, p.value = 0.01, n = 50000)
write.table(top0.skin, "p_value_0.01_top.pooled.skin.txt", sep = "\t", quote = FALSE)

# 3. Paired limb (intact vs. blastema)
D3 = DGEList(limb.dat)
D3 = calcNormFactors(D3)
design3 = model.matrix(~limb.pair + limb.grp)
D3 = estimateDisp(D3, design3)

fit3 = glmQLFit(D3, design3)
lrt3 = glmQLFTest(fit3)

top0.limb = topTags(lrt3, p.value = 0.01, n = 50000)
write.table(top0.limb, "p_value_0.01_top.paired.limb.txt", sep = "\t", quote = FALSE)

# 4. Paired skin (intact vs. injured)
D4 = DGEList(skin.dat)
D4 = calcNormFactors(D4)
design4 = model.matrix(~skin.pair + skin.grp)
D4 = estimateDisp(D4, design4)

fit4 = glmQLFit(D4, design4)
lrt4 = glmQLFTest(fit4)

top0.skin = topTags(lrt4, p.value = 0.01, n = 50000)
write.table(top0.skin, "p_value_0.01_top.paired.skin.txt", sep = "\t", quote = FALSE)