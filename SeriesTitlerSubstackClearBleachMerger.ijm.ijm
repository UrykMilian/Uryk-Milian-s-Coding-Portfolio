
	

	
	
path = getDirectory("Select input folder");
	///remove when doing the iterative
	///Establish number for iterations
	rois = roiManager("count");
	
for (number = 1; number <=rois; number++){
	
	
roiManager("Select", number-1);
Roi.getPosition(channel, slice, frame);	
//Find total frames in movie
Stack.getDimensions(width, height, channels, slices, frames);
//Make Substack
run("Make Substack...", "slices="+slice+"-"+frames);
	Image.removeScale;
	//Establish names
	rename("D"+number+"_f"+slice);
	Name = getTitle();
	//Gaussian
run("Gaussian Blur...", "sigma=1 stack");
	//Duplicate so that the threshhold doesn't red it
run("Duplicate...", "title=kill1 duplicate" );
	//Now run the Bleach correction
run("Bleach Correction", "correction=[Exponential Fit]");
	rename("kill");
	//I would love to find a way to delete all of this
	selectWindow("kill");
	//run("Threshold...");

setAutoThreshold("Otsu dark 16-bit no-reset");
setOption("BlackBackground", true);
run("Convert to Mask", "method=Otsu background=Dark calculate black create");
	rename("MASK_"+Name);
	MaskName = getTitle();
run("Duplicate...", "title=gif duplicate" );
	//Analyze Particles
run("Analyze Particles...", "size=300-Infinity show=[Overlay Masks] display exclude clear overlay stack");
	rename("GIF_"+Name);
	GifName = getTitle();
	//kill windows
	close("Log");
	close("Log");
	close("y = a*exp(-bx) + c");
	close("kill1");
	close("kill");
	



///Bigness Checker
BigMin = 0.8 * getResult("Area", 1);
j = nResults-1;  // start from last row
while (j > 0) {
    // Safety check: row exists
    if (j > nResults) j = nResults; 

    A = getResult("Area", j);
    
    if (A < BigMin) {
        IJ.deleteRows(j, j);
    }
    j--;  // move to previous row
}
///
bad = 0;

updateResults();
n = nResults;
index = -1;
lowest = 0.01;
for (i = 1; i < n; i++) {   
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




if (index <n-2 && index != -1){
maj1 = getResult("Major", index+1);
min1 = getResult("Minor", index+1);
maj2 = getResult("Major", index+2);
min2 = getResult("Minor", index+2);
maj3 = getResult("Major", index+3);
min3 = getResult("Minor", index+3);
con1 = 2*abs(maj1-min1)/(maj1+min1);
con2 = 2*abs(maj2-min2)/(maj2+min2);
con3 = 2*abs(maj3-min3)/(maj3+min3);
lowestlist = newArray(lowest,con1,con2,con3);
	for (i=index; i<=n-4;i++){
		if (lowestlist[i-index]>lowestlist[i-index+1] || lowestlist[i-index]>lowestlist[i-index+2]|| lowestlist[i-index]>lowestlist[i-index+3]){
			maj = getResult("Major", i+4);
	    	min = getResult("Minor", i+4);
			lowestlist = Array.concat(lowestlist,2*abs(maj-min)/(maj+min));
		}else{
			index = i;
			break;
		}
	}
	IJ.deleteRows(index+1, n);
	
}else if(index == -1 || index == n-1 || index == n-2 || index == n){
	bad = 1;
print("\\Clear");
print("Probably bad data. Not spherical.");
close("Log");
index=nResults;
IJ.deleteRows(1,n);

}


updateResults();


///OK now i have to crop the Original tiff, the mask and the gif

selectWindow(Name);
rename("kill2");
run("Make Substack...", "slices=1-"+(index));
rename(Name);
close("kill2");

selectWindow(MaskName);
rename("kill3");
run("Make Substack...", "slices=1-"+(index));
rename(MaskName);
close("kill3");

selectWindow(GifName);
saveAs("Gif",path+GifName+".gif");
run("Make Substack...", "slices=1-"+(index));
rename(GifName+".gif");
close(GifName);




/////////Now to save everything
//Save D#_f# here
selectWindow(Name);
saveAs("Tiff",path+Name+".tif");

//Save MASK_D#_f# here
selectWindow(MaskName);
saveAs("Tiff",path+MaskName+".tif");

//Save Axes_D# here
selectWindow("Results");
AxesName = "Axes_D"+number;
saveAs("Results",path+AxesName+".csv");

//Save GIF_D#_f# here
selectWindow(GifName+".gif");
run("Analyze Particles...", "size=300-Infinity show=[Overlay Masks] display exclude clear overlay stack");
saveAs("Gif",path+GifName+".gif");

if(bad==1){
print("\\Clear");
print("Probably bad data. Not spherical.");
n = nResults;
IJ.deleteRows(1,n);
}


close(Name+".tif");
close(MaskName+".tif");

run("Clear Results");
}

//Save ROI set
roiManager("save", path+"ROIset.zip");	
	
	
