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