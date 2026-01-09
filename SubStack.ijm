//last roi and return values
rois = roiManager("count");
roiManager("Select", rois-1);
Roi.getPosition(channel, slice, frame);	
//Find total frames in movie
Stack.getDimensions(width, height, channels, slices, frames);
//Make Substack
run("Make Substack...", "slices="+slice+"-"+frames);