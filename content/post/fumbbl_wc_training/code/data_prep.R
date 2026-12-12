if (fullrun){
  df_matches <- read.csv(file  = "data/df_matches.csv")
  df_mbt <- read.csv(file  = "data/df_mbt.csv")
  wc_matches <- df_matches %>%
    filter(league == 18934) %>% pull(match_id) # WC27 training league / group
  rm(df_matches)
  df_mbt <- df_mbt %>% filter(match_id %in% wc_matches)
  saveRDS(df_mbt, "data/wc_mbt.rds")
} else {
  wc_mbt <- readRDS("data/wc_mbt.rds")
}

    # Dates used
  # 8/5/26 wc1.2 # very little games most people still focussed on EB26
  # 27/7/26 wc2.1 # team_id 1295907	
  # 28/10/26 wc3.0 # team_id 1315267
  # 11/12/26 data dump
  
  # add WC versions 
  wc_mbt <- wc_mbt %>%
    mutate(wc_version = "wc1.0") %>%
    mutate(wc_version = if_else(team_id > 1295907 & team_id < 1315267, "wc2.1", wc_version)) %>%
    mutate(wc_version = if_else(team_id > 1315267, "wc3.0", wc_version))
  # drop first iteration of ruleset
  wc_mbt <- wc_mbt %>%
    filter(wc_version != "wc1.0")
