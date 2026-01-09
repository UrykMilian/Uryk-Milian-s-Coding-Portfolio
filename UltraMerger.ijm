	/*
 * This is the name of the original image, so we can refer back to it
 */
 
	  id = getImageID();
	  Stack.getDimensions(width, height, channels, slices, frames);
	  if(slices>frames){run("Stack to Hyperstack...", "order=xyczt(default) channels=1 slices=1 frames="+slices+" display=Grayscale");}
	  id = getImageID();
	  Stack.getDimensions(width, height, channels, slices, frames);
/*
 * This opens the Dialog Box for inputs
 */
	  ResultsPrefix = "Axes_D";
	  n = 1;
	  tau =floor(frames/6)+1;
	  minpart = 300;
	  firstROI = 1;
	  roicount = roiManager("count");
	  lastROI = roicount;
	  Bleach = false;
	  
	  //Files to Show
	  showoriginal = false;
	  showmask = false;
	  showgif = false;
	  //Files to Save
	  saveoriginal = true;
	  savemask = false;
	  savegif = true;
	  
	  //cutimages = false;
	  
	  radiuspercenterror = 1;
	  
	  
	  //Number of Subdivisions
	  subdivs = 6;
	  assigntitle = "ROI ";
	  assign = "";
	  for (i = 0; i < roicount; i++) {
	  	assigntitle +=toString(i+1)+" ";
	  	assign += "1, ";
	  }


	  width=512; height=768;
	  Dialog.create("MegaMerger Settings");
	  
	  Dialog.addString("Results Prefix", ResultsPrefix );
	  Dialog.addNumber("Start Count at", n);
	  Dialog.addMessage("Maximum Tau");
	  Dialog.addNumber("Approximation", tau);
	  Dialog.addNumber("Min Particle Size", minpart);
	  Dialog.addNumber("First ROI", firstROI);
	  Dialog.addNumber("Last ROI", roicount);
	  Dialog.addCheckbox("Bleach Correction?", Bleach);
	  Dialog.addMessage("Images to Show:")
	  Dialog.addCheckboxGroup(1, 3, newArray("Original", "Mask", "GIF"), newArray(showoriginal,showmask,showgif));
	  Dialog.addMessage("Images to Save:")
	  Dialog.addCheckboxGroup(1, 3, newArray("Original", "Mask", "GIF"), newArray(saveoriginal,savemask,savegif));
	 // Dialog.addMessage("Cut Images to");
	 // Dialog.addCheckbox("Last Measured Frame?", cutimages);
	  Dialog.addNumber("Radius Error (%):", radiuspercenterror);
	  Dialog.addNumber("Subdivisions:", subdivs);;
	  Dialog.addMessage(assigntitle);
	  Dialog.addString("Assigner",assign ,30);
	  Dialog.show();
	  ResultsPrefix = Dialog.getString();
	  n = Dialog.getNumber();
	  tau = Dialog.getNumber();;
	  minpart = Dialog.getNumber();;;
	  firstROI = Dialog.getNumber();;;;
	  lastROI = Dialog.getNumber();;;;;
	  Bleach = Dialog.getCheckbox();
	  maxframes = 6*tau;
	  //Files to Show
	  showoriginal = Dialog.getCheckbox();
	  showmask = Dialog.getCheckbox();
	  showgif = Dialog.getCheckbox();
	  //Files to Save
	  saveoriginal = Dialog.getCheckbox();
	  savemask = Dialog.getCheckbox();
	  savegif = Dialog.getCheckbox();
	  
	 // cutimages = Dialog.getCheckbox();
	  radiuserror = Dialog.getNumber()*0.01;
	  subdivs = Dialog.getNumber();;
	  assign = Dialog.getString();
	 
	
	
	
	
	
	
	
	
	  path = getDirectory("Select output folder");	 
	  
	  
/*
 * This is the part that makes it an UltraMerger
 */
	 

	  print(assign);
	  print(charCodeAt(",", 0));
	  commas = newArray(0);
	  for (i = 0; i < lengthOf(assign); i++) {
	  	if (charCodeAt(assign, i)==44){
				commas = Array.concat(commas,i);
			}
		
	  }
	  Array.print(commas);

	 
	
	 alltemps = newArray(0);
	 i=0;
for (j = 0; j < lengthOf(commas); j++) {
		temp = "";
	   while (i<commas[j]) {
	   	temp+=fromCharCode(charCodeAt(assign, i));
		i++;
	   }
		alltemps = Array.concat(alltemps,parseInt(temp));
		i++;
	  }
	  temp = "";
	  i=commas[lengthOf(commas)-1]+1;
	   while (i<lengthOf(assign)) {
	   	temp+=fromCharCode(charCodeAt(assign, i));
		i++;
	   }
		alltemps = Array.concat(alltemps,parseInt(temp));
		i++;
	  imageids = newArray(0);
	  id = getImageID();
	  for (i = 0; i < subdivs; i++) {
	  selectImage(id-i);
	  imageids=Array.concat(imageids,id-i);
	  }


roimatcher = newArray(0);
	  for (i = 0; i < lengthOf(alltemps); i++) {
	  	j=0;
	  	while (j<alltemps[i]){
	  		roimatcher = Array.concat(roimatcher,imageids[i]);
	  		j++;
	  	}
	  }
	  Array.print(roimatcher);
	  
/*
 * And it ends with the user choosing the output folder for the results. 
 * 
 * These are all the things needed from the user. Nothing else. Now the things behind the scenes:
 * 
 * The first thing we do after receiving all this information is extracting
 * the appropriate ROIs needed for the Merging Analysis.
 * 
 */
 	roilist = newArray();
 	for (i = firstROI-1; i<lastROI;i++){
 		roilist=Array.concat(roilist,i);
 	}
/*
 * Everything from here onwards is within a for loop, that ranges across roilist, and it
 * begins by selecting the ROI and getting its position, and also the stack's dimensions
 * and also by reselecting the original stack
 */

// ...
	for (i = firstROI; i<=lastROI;i++,n++){
		selectImage(roimatcher[i-1]);
		roiManager("Select", i-1);
		Roi.getPosition(channel,slice,frame);
		Stack.getDimensions(width, height, channels, slices, frames);
		//print(channel,slice,frame);
		//print(width, height, channels, slices, frames);
	/* 
	 * First I need to make a substack, ranging from the ROI frame to a frame ~6 taus later
	 * But if this frame ~6 taus later is after the last frame of the stack, then I must cut it short
	 */
	 	lastsubstackframe = slice+maxframes;
	 	if (lastsubstackframe>=frames){lastsubstackframe=frames;}
	 	run("Make Substack...", "slices="+slice+"-"+lastsubstackframe);
		Image.removeScale;
		//Establish name
		rename("D"+n+"_f"+slice);
		Name = getTitle();		
		selectWindow(Name);
		if (saveoriginal==true){saveAs("Tiff",path+Name+".tif");}

	/*
	 * Now the substack has been made, and this is actually the first substack to be saved
	 * 
	 * The next steps are to apply the Gaussian Blur, a Bleach Correction (if called for earlier),
	 * and an Otsu threshold, which we save as a MASK tiff
	 * 
	 * In the process, we also get rid of a bunch of unecessary windows.
	 */
	 	run("Gaussian Blur...", "sigma=1 stack");
	 	if (Bleach== true){
	 		run("Bleach Correction", "correction=[Exponential Fit]");
	 		rename("closethis");
	 		close("Log");
			close("y = a*exp(-bx) + c");
			
	 	}
	 	setAutoThreshold("Otsu dark 16-bit no-reset");
		setOption("BlackBackground", true);
		run("Convert to Mask", "method=Otsu background=Dark calculate black create");
		rename("MASK_"+Name);
		MaskName = getTitle();
		selectWindow(MaskName);
		if (savemask==true){saveAs("Tiff",path+MaskName+".tif");}
		close("closethis");
		
		
	/*
	 * Now we need to Analyze the Particles, which I put the settings from pixels 300 - Infinity
	 * 
	 */
	 	run("Duplicate...", "title=gif duplicate" );
		run("Analyze Particles...", "size="+minpart+"-Infinity show=[Overlay Masks] display exclude clear overlay stack");
		rename("GIF_"+Name);
		GifName = getTitle();
		if (savegif==true){saveAs("GIF",path+GifName+".gif");}
		if (showoriginal==false && saveoriginal == true){close(Name+".tif");}
		else if(showoriginal==false && saveoriginal == false){close(Name);}
		if (showmask==false&& savemask == true){close(MaskName+".tif");}
		else if(showmask==false && savemask == false){close(MaskName);}
		if (showgif==false){close(GifName);}
		
		
	/*
	 * Our measurements are all in the Results table. 
	 * But we need to fix them before we can save them.
	 */
		
		///Bigness Checker, for removing tiny droplets that may invade the space
		BigMin = 0.5 * getResult("Area", 1);
		j = nResults-1;  // start from last row
		while (j > 0) {
		    // Safety check: row exists
		    if (j > nResults) {j = nResults}; 
		
		    A = getResult("Area", j);
		    
		    if (A < BigMin) {
		        IJ.deleteRows(j, j);
		    }
		    j--;  // move to previous row
		}
		///
		updateResults();
		lowest = radiuserror;
		index = nResults-1;
		lowestfound = false;
		lowestcounter = 0;
		for (j = 0; j < nResults; j++) {   
		    maj = getResult("Major", j);
		    min = getResult("Minor", j);
		    // Condition: Loops through normally until 2*abs(maj-min)/(maj+min)<.01
		    con = 2*abs(maj-min)/(maj+min);
		    if (con<lowest) {
		    	index = j;
		        lowest = con;
		        lowestfound = true;
		        lowestcounter = 0;}
		    if (lowestfound == true){
		        lowestcounter+=1;}
		    if (lowestcounter >=3){
		    	break;
		    }
		}
		
		if(index==nResults-1){updateResults();}
		else{IJ.deleteRows(index+1,nResults);}
		
		updateResults();
		
		
	/*
	 * This is the part where we save our Results
	 */
	 	selectWindow("Results");
		AxesName = ResultsPrefix+n;
		saveAs("Results",path+AxesName+".csv");
}

/*
 * And at the end of the for loop, after all ROIs are analyzed, save the ROIset
 */
roiManager("save", path+"ROIset.zip");	
	
	