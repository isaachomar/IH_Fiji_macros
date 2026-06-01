// Define the folder where processed images will be saved
output_folder_path = "/Users/isaac/Desktop/temp wa/corrected/";


while (nImages > 0) {
	getDimensions(width, height, channels, slices, frames) ;		
	//gets and saves the movie dimensions for later use
	fileName = getInfo("image.title"); 
	//gets and saves the file name for later
	
	imageName = getInfo("image.filename") ; 
	dotIndex = indexOf(imageName, ".");  
	fileNameWithoutExtension = substring(imageName, 0, dotIndex); 
	newFileName = fileNameWithoutExtension + "_wcorr" + ".tif";
	
	run("Split Channels");
	
	// div by sum to remove streaking (channel 1)
	selectImage("C1-" + fileName);
	run("Z Project...", "projection=[Average Intensity]");
	imageCalculator("Divide create 32-bit stack", "C1-" + fileName,"AVG_C1-" + fileName);
	
	// div by sum to remove streaking (channel 2)
	selectImage("C2-" + fileName);
	run("Z Project...", "projection=[Average Intensity]");
	imageCalculator("Divide create 32-bit stack", "C2-" + fileName,"AVG_C2-" + fileName);
	
	// bleach correction (channel 1)
	selectImage("Result of C1-" + fileName);
	run("16-bit");
	run("Bleach Correction", "Simple Ratio");
	selectImage(nImages());
	rename("scaled1");
	
	// bleach correction (channel 2)
	selectImage("Result of C2-" + fileName);
	run("16-bit");
	run("Bleach Correction", "Simple Ratio");
	selectImage(nImages());
	rename("scaled2");

	run("Merge Channels...", "c1=scaled1 c2=scaled2 create");
	run("Re-order Hyperstack ...", "channels=[Channels (c)] slices=[Slices (z)] frames=[Frames (t)]");

	saveAs("Tiff", output_folder_path + newFileName);
	close();
	close();
	close();
	close();
	close();
	close();
	close();
	selectWindow("Log");
	run("Close");
}
