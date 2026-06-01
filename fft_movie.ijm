

original_path = getInfo("image.directory");
output_folder_path = replace(original_path, "processed_images", "fft");

setBatchMode(true);

while (nImages > 0) {
	fileName = getTitle();
	getDimensions(width, height, channels, slices, frames);
	
	for (c = 1; c <= 2; c++) {

    selectWindow(fileName);

    // duplicate this channel only
    run("Duplicate...",
        "title=source duplicate channels=" + c);

    // create empty FFT stack
    newImage("fft_stack",
        "32-bit black",
        width,
        height,
        frames);

    	for (t = 1; t <= frames; t++) {

        	// -----------------------------
        	// extract single frame
        	// -----------------------------
        	selectWindow("source");
        	Stack.setPosition(1,1,t);

        	run("Duplicate...", "title=temp");

	        // -----------------------------
	        // FFT
	        // -----------------------------
	        selectWindow("temp");
	        run("FFT");
	
	        // FFT result window
	        selectWindow("FFT of temp");
	
	        // copy pixels
	        run("Select All");
	        run("Copy");
	
	        // paste into correct slice
	        selectWindow("fft_stack");
	        setSlice(t);
	        run("Paste");
	
	        // cleanup
	        selectWindow("temp");
	        close();
	
	        selectWindow("FFT of temp");
	        close();
	    }
	    
	    // save
	    base = replace(fileName, ".tif", "");
	
	    selectWindow("fft_stack");
	    saveAs("Tiff", output_folder_path + base + "_ch" + c + "_fft.tif");
	
	    close();
	    selectWindow("source");
	    close();
	}
	selectWindow(fileName);
	close();
}


setBatchMode(false);
