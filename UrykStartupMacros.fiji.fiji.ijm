// "StartupMacros"
// The macros and macro tools in this file ("StartupMacros.txt") are
// automatically installed in the Plugins>Macros submenu and
//  in the tool bar when ImageJ starts up.

//  About the drawing tools.
//
//  This is a set of drawing tools similar to the pencil, paintbrush,
//  eraser and flood fill (paint bucket) tools in NIH Image. The
//  pencil and paintbrush draw in the current foreground color
//  and the eraser draws in the current background color. The
//  flood fill tool fills the selected area using the foreground color.
//  Hold down the alt key to have the pencil and paintbrush draw
//  using the background color or to have the flood fill tool fill
//  using the background color. Set the foreground and background
//  colors by double-clicking on the flood fill tool or on the eye
//  dropper tool.  Double-click on the pencil, paintbrush or eraser
//  tool  to set the drawing width for that tool.
//
// Icons contributed by Tony Collins.

// Global variables
var pencilWidth=1,  eraserWidth=10, leftClick=16, alt=8;
var brushWidth = 10; //call("ij.Prefs.get", "startup.brush", "10");
var floodType =  "8-connected"; //call("ij.Prefs.get", "startup.flood", "8-connected");

// The macro named "AutoRunAndHide" runs when ImageJ starts
// and the file containing it is not displayed when ImageJ opens it.

// macro "AutoRunAndHide" {}

function UseHEFT {
	requires("1.38f");
	state = call("ij.io.Opener.getOpenUsingPlugins");
	if (state=="false") {
		setOption("OpenUsingPlugins", true);
		showStatus("TRUE (images opened by HandleExtraFileTypes)");
	} else {
		setOption("OpenUsingPlugins", false);
		showStatus("FALSE (images opened by ImageJ)");
	}
}

UseHEFT();

// The macro named "AutoRun" runs when ImageJ starts.

macro "AutoRun" {
	// run all the .ijm scripts provided in macros/AutoRun/
	autoRunDirectory = getDirectory("imagej") + "/macros/AutoRun/";
	if (File.isDirectory(autoRunDirectory)) {
		list = getFileList(autoRunDirectory);
		// make sure startup order is consistent
		Array.sort(list);
		for (i = 0; i < list.length; i++) {
			if (endsWith(list[i], ".ijm")) {
				runMacro(autoRunDirectory + list[i]);
			}
		}
	}
}

var pmCmds = newMenu("Popup Menu",
	newArray("Help...", "Rename...", "Duplicate...", "Original Scale",
	"Paste Control...", "-", "Record...", "Capture Screen ", "Monitor Memory...",
	"Find Commands...", "Control Panel...", "Startup Macros...", "Search..."));

macro "Popup Menu" {
	cmd = getArgument();
	if (cmd=="Help...")
		showMessage("About Popup Menu",
			"To customize this menu, edit the line that starts with\n\"var pmCmds\" in ImageJ/macros/StartupMacros.txt.");
	else
		run(cmd);
}

macro "Abort Macro or Plugin (or press Esc key) Action Tool - CbooP51b1f5fbbf5f1b15510T5c10X" {
	setKeyDown("Esc");
}

var xx = requires138b(); // check version at install
function requires138b() {requires("1.38b"); return 0; }

var dCmds = newMenu("Developer Menu Tool",
newArray("ImageJ Website","News", "Documentation", "ImageJ Wiki", "Resources", "Macro Language", "Macros",
	"Macro Functions", "Startup Macros...", "Plugins", "Source Code", "Mailing List Archives", "-", "Record...",
	"Capture Screen ", "Monitor Memory...", "List Commands...", "Control Panel...", "Search...", "Debug Mode"));

macro "Developer Menu Tool - C037T0b11DT7b09eTcb09v" {
	cmd = getArgument();
	if (cmd=="ImageJ Website")
		run("URL...", "url=http://rsbweb.nih.gov/ij/");
	else if (cmd=="News")
		run("URL...", "url=http://rsbweb.nih.gov/ij/notes.html");
	else if (cmd=="Documentation")
		run("URL...", "url=http://rsbweb.nih.gov/ij/docs/");
	else if (cmd=="ImageJ Wiki")
		run("URL...", "url=http://imagejdocu.tudor.lu/imagej-documentation-wiki/");
	else if (cmd=="Resources")
		run("URL...", "url=http://rsbweb.nih.gov/ij/developer/");
	else if (cmd=="Macro Language")
		run("URL...", "url=http://rsbweb.nih.gov/ij/developer/macro/macros.html");
	else if (cmd=="Macros")
		run("URL...", "url=http://rsbweb.nih.gov/ij/macros/");
	else if (cmd=="Macro Functions")
		run("URL...", "url=http://rsbweb.nih.gov/ij/developer/macro/functions.html");
	else if (cmd=="Plugins")
		run("URL...", "url=http://rsbweb.nih.gov/ij/plugins/");
	else if (cmd=="Source Code")
		run("URL...", "url=http://rsbweb.nih.gov/ij/developer/source/");
	else if (cmd=="Mailing List Archives")
		run("URL...", "url=https://list.nih.gov/archives/imagej.html");
	else if (cmd=="Debug Mode")
		setOption("DebugMode", true);
	else if (cmd!="-")
		run(cmd);
}

var sCmds = newMenu("Stacks Menu Tool",
	newArray("Add Slice", "Delete Slice", "Next Slice [>]", "Previous Slice [<]", "Set Slice...", "-",
		"Convert Images to Stack", "Convert Stack to Images", "Make Montage...", "Reslice [/]...", "Z Project...",
		"3D Project...", "Plot Z-axis Profile", "-", "Start Animation", "Stop Animation", "Animation Options...",
		"-", "MRI Stack (528K)"));
macro "Stacks Menu Tool - C037T0b11ST8b09tTcb09k" {
	cmd = getArgument();
	if (cmd!="-") run(cmd);
}

var luts = getLutMenu();
var lCmds = newMenu("LUT Menu Tool", luts);
macro "LUT Menu Tool - C037T0b11LT6b09UTcb09T" {
	cmd = getArgument();
	if (cmd!="-") run(cmd);
}
function getLutMenu() {
	list = getLutList();
	menu = newArray(16+list.length);
	menu[0] = "Invert LUT"; menu[1] = "Apply LUT"; menu[2] = "-";
	menu[3] = "Fire"; menu[4] = "Grays"; menu[5] = "Ice";
	menu[6] = "Spectrum"; menu[7] = "3-3-2 RGB"; menu[8] = "Red";
	menu[9] = "Green"; menu[10] = "Blue"; menu[11] = "Cyan";
	menu[12] = "Magenta"; menu[13] = "Yellow"; menu[14] = "Red/Green";
	menu[15] = "-";
	for (i=0; i<list.length; i++)
		menu[i+16] = list[i];
	return menu;
}

function getLutList() {
	lutdir = getDirectory("luts");
	list = newArray("No LUTs in /ImageJ/luts");
	if (!File.exists(lutdir))
		return list;
	rawlist = getFileList(lutdir);
	if (rawlist.length==0)
		return list;
	count = 0;
	for (i=0; i< rawlist.length; i++)
		if (endsWith(rawlist[i], ".lut")) count++;
	if (count==0)
		return list;
	list = newArray(count);
	index = 0;
	for (i=0; i< rawlist.length; i++) {
		if (endsWith(rawlist[i], ".lut"))
			list[index++] = substring(rawlist[i], 0, lengthOf(rawlist[i])-4);
	}
	return list;
}

macro "Pencil Tool - C037L494fL4990L90b0Lc1c3L82a4Lb58bL7c4fDb4L5a5dL6b6cD7b" {
	getCursorLoc(x, y, z, flags);
	if (flags&alt!=0)
		setColorToBackgound();
	draw(pencilWidth);
}

macro "Paintbrush Tool - C037La077Ld098L6859L4a2fL2f4fL3f99L5e9bL9b98L6888L5e8dL888c" {
	getCursorLoc(x, y, z, flags);
	if (flags&alt!=0)
		setColorToBackgound();
	draw(brushWidth);
}

macro "Flood Fill Tool -C037B21P085373b75d0L4d1aL3135L4050L6166D57D77D68La5adLb6bcD09D94" {
	requires("1.34j");
	setupUndo();
	getCursorLoc(x, y, z, flags);
	if (flags&alt!=0) setColorToBackgound();
	floodFill(x, y, floodType);
}

function draw(width) {
	requires("1.32g");
	setupUndo();
	getCursorLoc(x, y, z, flags);
	setLineWidth(width);
	moveTo(x,y);
	x2=-1; y2=-1;
	while (true) {
		getCursorLoc(x, y, z, flags);
		if (flags&leftClick==0) exit();
		if (x!=x2 || y!=y2)
			lineTo(x,y);
		x2=x; y2 =y;
		wait(10);
	}
}

function setColorToBackgound() {
	savep = getPixel(0, 0);
	makeRectangle(0, 0, 1, 1);
	run("Clear");
	background = getPixel(0, 0);
	run("Select None");
	setPixel(0, 0, savep);
	setColor(background);
}

// Runs when the user double-clicks on the pencil tool icon
macro 'Pencil Tool Options...' {
	pencilWidth = getNumber("Pencil Width (pixels):", pencilWidth);
}

// Runs when the user double-clicks on the paint brush tool icon
macro 'Paintbrush Tool Options...' {
	brushWidth = getNumber("Brush Width (pixels):", brushWidth);
	call("ij.Prefs.set", "startup.brush", brushWidth);
}

// Runs when the user double-clicks on the flood fill tool icon
macro 'Flood Fill Tool Options...' {
	Dialog.create("Flood Fill Tool");
	Dialog.addChoice("Flood Type:", newArray("4-connected", "8-connected"), floodType);
	Dialog.show();
	floodType = Dialog.getChoice();
	call("ij.Prefs.set", "startup.flood", floodType);
}

macro "Set Drawing Color..."{
	run("Color Picker...");
}

macro "-" {} //menu divider

macro "About Startup Macros..." {
	title = "About Startup Macros";
	text = "Macros, such as this one, contained in a file named\n"
		+ "'StartupMacros.txt', located in the 'macros' folder inside the\n"
		+ "Fiji folder, are automatically installed in the Plugins>Macros\n"
		+ "menu when Fiji starts.\n"
		+ "\n"
		+ "More information is available at:\n"
		+ "<http://imagej.nih.gov/ij/developer/macro/macros.html>";
	dummy = call("fiji.FijiTools.openEditor", title, text);
}

macro "Save As JPEG... [j]" {
	quality = call("ij.plugin.JpegWriter.getQuality");
	quality = getNumber("JPEG quality (0-100):", quality);
	run("Input/Output...", "jpeg="+quality);
	saveAs("Jpeg");
}

macro "Save Inverted FITS" {
	run("Flip Vertically");
	run("FITS...", "");
	run("Flip Vertically");
}


macro "Merger" {
	Image.removeScale;
run("Gaussian Blur...", "sigma=1 stack");
setAutoThreshold("Otsu dark 16-bit no-reset");
//run("Threshold...");
setOption("BlackBackground", true);
run("Convert to Mask", "method=Otsu background=Dark calculate black create");
run("Duplicate...", "duplicate");
run("Analyze Particles...", "size=300-Infinity show=[Overlay Masks] display exclude clear overlay stack");
}

macro "ClearMerger" {
	Image.removeScale;
run("Gaussian Blur...", "sigma=1 stack");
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

}



macro "BleachMerger" {
	Image.removeScale;
run("Gaussian Blur...", "sigma=1 stack");
run("Bleach Correction", "correction=[Exponential Fit]");
setAutoThreshold("Otsu dark 16-bit no-reset");
//run("Threshold...");
setOption("BlackBackground", true);
run("Convert to Mask", "method=Otsu background=Dark calculate black create");
run("Duplicate...", "duplicate");
run("Analyze Particles...", "size=300-Infinity show=[Overlay Masks] display exclude clear overlay stack");
}

/*
macro "ClearBleachMerger" {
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

}
*/
/*macro "SubStack"{
	//last roi and return values
	roiManager("Add");
rois = roiManager("count");
roiManager("Select", rois-1);
Roi.getPosition(channel, slice, frame);	
//Find total frames in movie
Stack.getDimensions(width, height, channels, slices, frames);
//Make Substack
run("Make Substack...", "slices="+slice+"-"+frames);
}
*/

macro "SubstackClearBleachMerger" {
	roiManager("Add");
	rois = roiManager("count");
roiManager("Select", rois-1);
Roi.getPosition(channel, slice, frame);	
//Find total frames in movie
Stack.getDimensions(width, height, channels, slices, frames);
//Make Substack
run("Make Substack...", "slices="+slice+"-"+frames);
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

}




macro "MegaMerger"{
	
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

	
	  path = getDirectory("Select output folder");	  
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
		selectImage(id);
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
	
	
	
}

macro "FRAPRadius" {
	
	
	
 Dialog.create("FRAP Analysis Settings");
name = "Radius0";
	  Dialog.addString("Results Name", name);
	  Dialog.show();
	  Stack.getDimensions(width, height, channels, slices, frames);
	  id = getImageID();
	  name = Dialog.getString();
 path = getDirectory("Select output folder");	

Stack.getDimensions(width, height, channels, slices, frames);
run("Duplicate...", "title=Radius");
//run("Gaussian Blur...", "sigma=5");
run("Invert");
id = getImageID();
selectImage(id);
makeRectangle(0.4*width, 0.4*height,0.2*width ,0.2*height );
run("Plot Profile");
data = Plot.getValues(x, y);
Array.print(x);
Array.print(y);
//saveAs("Results",path+name+suffix+".csv");

f = File.open(path+name+".csv");
print(f, "Distance (Microns),Grey Value");   // header row
for (i = 0; i < x.length; i++) {
    print(f, x[i] + "," + y[i]);
}
File.close(f);

print("Saved profile to: " + path);
	
	
	
	
}




/*
 * 
 * 

macro "TitlerSubstackClearBleachMerger"{
	
	
path = getDirectory("Select input folder");
	///remove when doing the iterative
	roiManager("Add");
	///Establish number for iterations
	number = 0;
	
	rois = roiManager("count");
roiManager("Select", rois-1);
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
	selectWindow("kill")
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
print(con)
}

//Save ROI set
roiManager("save", path+"ROIset.zip");

close(Name+".tif");
close(MaskName+".tif");

	
	
}

macro "SeriesTitlerSubstackClearBleachMerger"{
	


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
print(con)
}


close(Name+".tif");
close(MaskName+".tif");

}

//Save ROI set
roiManager("save", path+"ROIset.zip");	
	
	
}

*/

macro "FrapAnalysis" { 
	
	
		  r = 20;
	  name = "PlQl_Exp";
	  suffix = 1;
	  Dialog.create("FRAP Analysis Settings");
	  Dialog.addNumber("ROI Radius", r);
	  Dialog.addString("Results Name", name);
	  Dialog.addNumber("Results Suffix", suffix);
	  Dialog.show();
	  r = Dialog.getNumber();
	  Stack.getDimensions(width, height, channels, slices, frames);
	  
	  run("Make Substack...", "slices="+1+"-"+frames);
	  id = getImageID();
	  name = Dialog.getString();
	  suffix =Dialog.getNumber();
	  Image.removeScale;
	    path = getDirectory("Select output folder");	  

	 run("Duplicate...", "title=FRAP duplicate");

	 run("Invert", "stack");
	 run("Gaussian Blur...", "sigma=2 stack");
	id2 = getImageID();
	 Greys = newArray();
	xmaxes = newArray();
	ymaxes = newArray();
	 for (i = 1; i<= frames; i++){
	 selectImage(id2);
	 setSlice(i);
	 
	 run("Find Maxima...", "prominence=99 output=List");
	 
	 xmaxes = Array.concat(xmaxes,getResult("X", 0));
	 ymaxes =Array.concat(ymaxes,getResult("Y", 0));
	 
	 }
	 close("FRAP");
	 run("RGB Color");
	for (i = 1; i <= frames; i++){
	selectImage(id);
	setSlice(i);
 	makeOval(xmaxes[i-1]-r/2, ymaxes[i-1]-r/2, r, r);
	 run("Measure");
	 selectImage(id);
	 setLineWidth(3);
	 setColor("#0095A6");
	 drawOval(xmaxes[i-1]-r/2, ymaxes[i-1]-r/2, r, r);
	 run("Select None");
	 Greys = Array.concat(Greys,getResult("Mean", i-1));
}

selectWindow("Results");
saveAs("Results",path+name+suffix+".csv");

	
	
	
	
	
}

macro "FRAPSelectRadius"{
	
 Dialog.create("FRAP Analysis Settings");
 
 Stack.getDimensions(width, height, channels, slices, frames);

name = "Radius0";
	  Dialog.addString("Results Name", name);
	  Dialog.show();
	  id = getImageID();
	  name = Dialog.getString();
 path = getDirectory("Select output folder");	

run("Duplicate...", "title=Radius");
//run("Gaussian Blur...", "sigma=1");
run("Invert");
id = getImageID();
selectImage(id);
 Stack.getDimensions(width, height, channels, slices, frames);
makeRectangle(1, 1,width ,height );
run("Plot Profile");
data = Plot.getValues(x, y);
Array.print(x);
Array.print(y);
//saveAs("Results",path+name+suffix+".csv");

f = File.open(path+name+".csv");
print(f, "Distance (Microns),Grey Value");   // header row
for (i = 0; i < x.length; i++) {
    print(f, x[i] + "," + y[i]);
}
File.close(f);

print("Saved profile to: " + path);
	
	
	
	
}

macro "SubDivider"{
	
 Dialog.create("Subdivider");
 
 Stack.getDimensions(width, height, channels, slices, frames);

div = 3;
	  Dialog.addNumber("Number of Divisions", div);
	  Dialog.show();
	  id = getImageID();
	  div = Dialog.getNumber();

for (i = 1; i < div+1; i++) {
selectImage(id);
run("Make Substack...", "slices="+i+"-"+frames+"-"+div);

}
}


macro "UltraMerger"{
	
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
	
	
	
}

