phase <- seq(0,1,by=.125)
angle <- 20+15*sin(2*pi*phase)
out <- data.frame(Percent=100*phase, FirstMS=1000*phase,
                  SecondMS=1200*phase, First=angle, Second=angle+5)
peak <- which.max(angle)
stopifnot(out$SecondMS[peak]-out$FirstMS[peak]==50,
          max(abs(out$Second-out$First-5))<1e-12)
print(out)
write.csv(out,"D4.csv",row.names=FALSE)
