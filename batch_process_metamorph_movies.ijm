
// enter the parent directory that has all of the .tif files from metamorph
parentDir = "/Users/isaachomar/!raw_data/999IH_FIJItest";


// TODO: might be a way to use this data to populate the following info
fileList = getFileList(parentDir);

// what the n starts at
startAt = 1;

// TODO: implement ability to use increment of 2 (image and pulse line and go)
// only 1 works at the moment (pulse line and go)
// increment of movies (pulse line and go = 1, image and pulse line and go = 2)
increment = 1;
// total number of embryos imaged
numFolders = 7;

// iterates through each file in the defined parent directory
for (i = 0; i < fileList.length; i++) {
	
	//set current file
	curr = fileList[i];
	
	// iterate through each possible embryo number
	for (j = startAt; j < numFolders + startAt; j++) {
		
		// set prefix
		prefix = "n" + j;
		
		// if the prefix matches with the current file, continue
		if (startsWith(curr, prefix)) {
			// destination folder for this specific movie
			targetDir = parentDir + "/" + "embryo" + j + "/";
		
			// if a matching folder does not exist, make one
			if (!File.exists(targetDir)) {
				File.makeDirectory(targetDir);
			}
		
			// move file into matching folder (prints 1 unless assigned to a variable)
        	success = File.rename(parentDir + "/" + curr, targetDir + curr);
        	
        	break;
    	}
	}
}
// after this loop, all files should be sorted

// now calling metamorph plugin
// loop through each folder (every embryo has a folder)
for (j = startAt; j < numFolders + startAt; j++) {

	// get this folder's path
    embryoDir = parentDir + "/embryo" + j + "/";

	// print status message
	print("Processing: " + embryoDir);
	// enter necessary info for metamorph_movies plugin to work, sets slices and output name to null
    run("Project and Concatenate sequence ...", "directory=[" + embryoDir + "]");
}

