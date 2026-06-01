// Convert all .cvi files in a folder to .jpg
output_folder_path = "/Users/isaac/Desktop/for dipta/5307/jpg/";

while (nImages > 0) {
	
	// images save together as one channel
	fileName = getInfo("image.title"); 
	imageName = getInfo("image.filename");
	
	
	
	//run("Properties...", "unit=micron pixel_width=0.385 pixel_height=0.385 voxel_depth=0.5 frame=5");
	run("Split Channels");
	
	selectImage("C1-" + fileName);
	run("Green");
	run("Auto");
	
	//Stack.setDisplayMode("composite");
	//Stack.setChannel(1);
	
	
//
//	resetMinAndMax();
//	Stack.setChannel(2);
//	run("Auto");
	
	
//	fileName = getInfo("image.title"); 
//	imageName = getInfo("image.filename"); 
	dotIndex = indexOf(imageName, ".");  
	fileNameWithoutExtension = substring(imageName, 0, dotIndex); 
	newFileName = fileNameWithoutExtension + ".jpg";
	
	saveAs("Jpeg", output_folder_path + newFileName);
	close();
	
}