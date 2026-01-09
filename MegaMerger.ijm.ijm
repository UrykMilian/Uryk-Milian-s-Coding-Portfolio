// This macro demonstrates how a macro can display a
// data input dialog box. The dialog it creates contains
// one string field, one popup menu, two numeric fields,   
// and one check box.

  ResultsPrefix = "Axes_D";
  width=512; height=512;
  Dialog.create("MegaMerger Settings");
  Dialog.addString("Results Prefix", ResultsPrefix );
  //Dialog.addChoice("Type:", newArray("8-bit", "16-bit", "32-bit", "RGB"));
  //Dialog.addNumber("Width:", 512);
 // Dialog.addNumber("Height:", 512);
  Dialog.addCheckbox("Stack", true);
  Dialog.show();
  ResultsPrefix = Dialog.getString();
  //width = Dialog.getNumber();
  //height = Dialog.getNumber();;
  //type = Dialog.getChoice();
  stack = Dialog.getCheckbox();
  if (stack==true){
  	
  }
