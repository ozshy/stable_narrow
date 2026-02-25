# stable_survey_2026_MM_DD 
setwd("~/Papers/stable_narrow/stable_narrow_R_Derive")

# packages used
library(ggplot2); theme_set(theme_bw())
#library(latex2exp)# LaTeX in ggplot
#library(xtable)# export data frames to LaTeX tables

#Start Figure 1: USD only stable coins####
dir()
#Data on Fiat-Backed Stable coins
stable1.df = read.csv("fiat_stablecoins_market_cap_2017_2025.csv")
(stable2.df=stable1.df)
#
ggplot(stable2.df, aes(x = End.of.year, y=USD.stablecoins)) +geom_col(fill="cyan") +geom_text(aes(label = paste0("$",round(USD.stablecoins,2), "b")), size = 6, vjust=-0.45)  +theme(axis.text.x = element_text(size = 14, color = "black"), axis.text.y = element_text(size = 16, color = "black"), text = element_text(size = 20)) +scale_y_continuous(breaks = seq(0, 310, 50)) +scale_x_continuous(breaks = seq(2017, 2025, 1)) +xlab("End of year") +ylab("Fiat-backed USD stablecoins market cap")

#End Figure 1: USD only stable coins####

#Start Figure 2: Non-USD only stable coins####
names(stable2.df)
dim(stable2.df)
(stable2_non_us.df = stable2.df[5:9,])
#
ggplot(stable2_non_us.df, aes(x = End.of.year, y=Other.stablecoins)) +geom_col(fill="cyan") +geom_text(aes(label = paste0("$",round(Other.stablecoins,2), "b")), size = 6, vjust=-0.45)  +theme(axis.text.x = element_text(size = 14, color = "black"), axis.text.y = element_text(size = 16, color = "black"), text = element_text(size = 20)) +scale_y_continuous(breaks = seq(0, 310, 50)) +scale_x_continuous(breaks = seq(2021, 2025, 1)) +xlab("End of year") +ylab("Fiat-backed  Other (non-USD) stablecoins market cap")

#End Figure 2: Non-USD only stable coins####


