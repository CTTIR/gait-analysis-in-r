ref <- c(.8,.9,1,1.1,1.2,1.3)
measured <- ref+c(-.1,.1,-.05,.05,-.15,.15)
d <- measured-ref
out <- data.frame(Person=1:6, Mean=(ref+measured)/2, Difference=d)
print(mean(d)+c(-1,1)*1.96*sd(d))
stopifnot(abs(mean(d))<1e-12,abs(mean(abs(d))-.10)<1e-12)
print(out)
write.csv(out,"D5.csv",row.names=FALSE)
