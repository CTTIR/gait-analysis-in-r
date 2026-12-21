x <- datasets::gait
stopifnot(all(x[,19,] == x[,26,]))
full <- apply(x, c(1,3), mean)
reduced <- apply(x[,-26,], c(1,3), mean)
phase <- as.numeric(dimnames(x)[[1]]) * 100
delta <- full - reduced
result <- data.frame(Joint = colnames(full),
                     Maximum = apply(abs(delta), 2, max),
                     CyclePercent = phase[apply(abs(delta), 2, which.max)])
write.csv(result, "results.csv", row.names = FALSE)
print(result)
png("comparison.png", width = 1680, height = 870, res = 175,
    bg = "#f4f7f8", pointsize = 12)
par(mar = c(4, 5, 3, 1), las = 1, fg = "#355670",
    col.lab = "#153451", col.axis = "#355670", col.main = "#153451",
    bty = "l", mgp = c(2.8, .75, 0))
ink <- c("#126577", "#be5429", "#5847a3")
par(mfrow = c(1,2), mar = c(4,4,3,1))
matplot(x[,,1], x[,,2], type = "l", lty = 1, col = "#1f67762a",
        xlab = "Hip (degrees)", ylab = "Knee (degrees)", main = "Joint trajectories")
lines(full, col = ink[1], lwd = 3)
points(full[1,,drop=FALSE], pch = 19, col = ink[2])
matplot(phase, delta, ylim = c(-.35, .39), type = "l", lwd = 3, lty = 1, col = ink,
        main = "Effect of the repeated curve", xlab = "Cycle (%)", ylab = "Degrees")
abline(h = 0, lty = 3)
legend("topleft", colnames(full), col = ink[1:2], lwd = 2, bty = "n")
invisible(dev.off())
