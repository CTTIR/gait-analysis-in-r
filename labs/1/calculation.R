camera <- c(1,6,11,16,21)
device <- c(1.040,6.047,11.049,16.055,21.060)
slope <- diff(device[c(1,5)]) / diff(camera[c(1,5)])
corrected <- device[1] + slope*(camera-camera[1])
out <- data.frame(Seconds=camera, OffsetMS=1000*(device-camera),
  ResidualMS=round(1000*(device-corrected),5))
stopifnot(max(abs(out$ResidualMS))==2,abs(slope-1.001)<1e-10)
print(out)
write.csv(out,"D1.csv",row.names=FALSE)
