// This script applys the Brightness and Contrast (B&C) "Auto" button to
// all open images.

while (nImages > 0) {
	
	path = getInfo("image.directory");
	filename = getInfo("image.title");
	
	// to change to 1 channel, just change c <= 2 to c <= 1
	for (c = 1; c <= 2; c++) {
    	Stack.setChannel(c);
    	// this is the same as clicking "Auto"
   		run("Enhance Contrast", "saturated=0.35 normalize");
	}
	
	// this overwrites the previous save of the image
	saveAs("Tiff", path + filename);
	close();
}
