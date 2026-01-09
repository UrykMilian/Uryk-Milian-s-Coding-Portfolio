Image.removeScale;
run("Gaussian Blur...", "sigma=1 stack");
run("Bleach Correction", "correction=[Exponential Fit]");
setAutoThreshold("Otsu dark 16-bit no-reset");
//run("Threshold...");
setOption("BlackBackground", true);
run("Convert to Mask", "method=Otsu background=Dark calculate black create");
run("Duplicate...", "duplicate");
run("Analyze Particles...", "size=300-Infinity show=[Overlay Masks] display exclude clear overlay stack");
