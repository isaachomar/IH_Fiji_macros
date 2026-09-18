
/////////VARIABLES TO EDIT/////////////
// enter the parent directory that has all of the .tif files from metamorph
parentDir = "/Users/isaachomar/!raw_data/008IH_geftest";
// increment of movies (pulse line and go = 1, image and pulse line and go = 2)
increment = 1;
// total number of embryos imaged
numFolders = 7;
// what the n starts at
startAt = 1;
fileList = getFileList(parentDir);

/////////////START OF LOOP/////////////
print("Sorting files...");
if (increment == 1) {
	// iterates through each file in the defined parent directory
	for (i = 0; i < fileList.length; i++) {
		
		//set current file
		curr = fileList[i];
		
		// iterate through each possible embryo number
		for (j = startAt; j < numFolders + startAt; j++) {
			
			// set prefix
			prefix = "n" + j;
			
			// if the prefix matches with the current file, continue
			if (startsWith(curr, prefix+"_") || startsWith(curr, prefix+".")) {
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
} else if (increment == 2) {
	folderCounter = 1;
	// iterates through number of folders
	for (j = startAt; j < numFolders*2; j += 2) {
		
		// create destination folder
		targetDir = parentDir + "/" + "embryo" + folderCounter + "/";
		// if a matching folder does not exist, make one
		if (!File.exists(targetDir)) {
			File.makeDirectory(targetDir);
		}
		
		// set prefixes that we want to match
		prefix1 = "n" + j;
		prefix2 = "n" + (j+1);
		
		// iterate through each possible embryo number
		for (i = 0; i < fileList.length; i++) {
			//set current file
			curr = fileList[i];
			
			// if the prefix matches with the current file, continue
			if (startsWith(curr, prefix1+"_") || startsWith(curr, prefix1+".") || startsWith(curr, prefix2+"_") || startsWith(curr, prefix2+".")) {
				// move file into matching folder (prints 1 unless assigned to a variable)
	        	success = File.rename(parentDir + "/" + curr, targetDir + curr);
			}
		}
		folderCounter++;
	}
} else {
	print("Error: invalid increment input- should be 1 or 2");
}
// after this loop, all files should be sorted
print("Done sorting files");

// now calling metamorph plugin
// loop through each folder (every embryo has a folder)

for (j = startAt; j < numFolders + startAt; j++) {

	// get this folder's path
    embryoDir = parentDir + "/embryo" + j + "/";

	// print status message
	print("Processing: embryo" + j);
	// enter necessary info for metamorph_movies plugin to work, sets slices and output name to null
    run("Project and Concatenate sequence ...", "directory=[" + embryoDir + "]");
}

// delete all unnecessary files
print("Deleting raw data...");
prefixToDelete = "n";
for (j = 1; j <= numFolders; j++) {

    embryoDir = parentDir + "/embryo" + j + "/";

    if (!File.exists(embryoDir))
        continue;

    embryoFiles = getFileList(embryoDir);

    for (i = 0; i < embryoFiles.length; i++) {

        curr = embryoFiles[i];
        
        if (startsWith(curr, prefixToDelete)) {

            success = File.delete(embryoDir + curr);
        }
    }
}
print("Done!");

