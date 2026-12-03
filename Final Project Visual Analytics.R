# Loading and cleaning my data
data(airquality)
aq <- airquality
aq$Date <- as.Date(sprintf("1973-%02d-%02d", aq$Month, aq$Day))

# Exporting data as a Tableau ready  (Ended up not using it)
write.csv(aq, "airquality_tableau.csv", row.names = FALSE, na = "")

# 
aggregate(Ozone ~ Month, data = aq, FUN = mean)
aggregate(Ozone ~ Month, data = aq, FUN = length)

# Creating time-series plot of airquality in New York
ggplot(aq, aes(x = Date, y = Ozone)) +
  geom_line(color = "lightblue", linewidth = 0.7) +
  geom_point(color = "steelblue", size = 1.3, na.rm = TRUE) +
  scale_x_date(date_breaks = "1 month", date_labels = "%b") +
  labs(
    title = "Daily Air Quality New York",
    x = "Date",
    y = "Ozone (Parts Per Billion)"
  ) + theme_minimal()


# Creating the Pearson correlation equation and plotting it to view correlation of heat to ozone readings.

# Getting all the pairs without Null values to get an accurate correlation analysis.
complete_pair <- aq[complete.cases(aq[c("Temp","Ozone")]),]

cor_temp_ozone <- cor(complete_pair$Temp, complete_pair$Ozone,method = "pearson")

# With this correlation, you can see that there is some form of a positive relationship between high Ozone readings and a higher outdoor temperature.
cor_temp_ozone

# Graphing the correlation analysis between Temp and Ozone
ggplot(complete_pair, aes(x = Temp, y = Ozone)) +
  geom_point(color = "steelblue", alpha = 0.7) + 
  geom_smooth(method = "lm", formula = y ~ x, se = FALSE, color = "brown", alpha = 0.5, linewidth = 0.2) +
  labs(
    title = "Max Temp and Ozone Daily New York",
    x = "Maximum Temperature Daily",
    y = "Maximum Ozone Reading Daily"
  ) + theme_minimal()

