left <- c(0,1.04,2.14,3.14,4.22)
right <- c(.50,1.58,2.62,3.70)
r <- right-head(left,-1)
l <- tail(left,-1)-right
out <- data.frame(Cycle=1:4, Right=r, Left=l, Stride=diff(left))
stopifnot(all(r>0),all(l>0),max(abs(r+l-diff(left)))<1e-10)
print(out)
write.csv(out,"D3.csv",row.names=FALSE)
