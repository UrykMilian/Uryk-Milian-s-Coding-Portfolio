Image.removeScale;
run("Gaussian Blur...", "sigma=1 stack");
run("Bleach Correction", "correction=[Exponential Fit]");
setAutoThreshold("Otsu dark 16-bit no-reset");
//run("Threshold...");
setOption("BlackBackground", true);
run("Convert to Mask", "method=Otsu background=Dark calculate black create");
run("Duplicate...", "duplicate");
run("Analyze Particles...", "size=300-Infinity show=[Overlay Masks] display exclude clear overlay stack");

n = nResults; // total rows
index = n;
lowest = 0.01;
for (i = 1; i <= n; i++) {   
    maj = getResult("Major", i);
    min = getResult("Minor", i);
    // Condition: Loops through normally until 2*abs(maj-min)/(maj+min)<.01
    con = 2*abs(maj-min)/(maj+min);
    if (con<0.01) {
    	index = i;
        lowest = con;
        break;
    }
}
maj1 = getResult("Major", index+1);
min1 = getResult("Minor", index+1);
maj2 = getResult("Major", index+2);
min2 = getResult("Minor", index+2);
con1 = 2*abs(maj1-min1)/(maj1+min1);
con2 = 2*abs(maj2-min2)/(maj2+min2);
lowestlist = newArray(lowest,con1,con2);

for (i=index; i<=n-3;i++){
	if (lowestlist[i-index]>lowestlist[i-index+1] || lowestlist[i-index]>lowestlist[i-index+2]){
		maj = getResult("Major", i+3);
    	min = getResult("Minor", i+3);
		lowestlist = Array.concat(lowestlist,2*abs(maj-min)/(maj+min));
	}else{
		index = i;
		break;
	}
}


IJ.deleteRows(index+1, n);

updateResults();
