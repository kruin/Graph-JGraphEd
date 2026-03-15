# JGraphEd

Legacy Java graph editor originally developed around 2004.

This repository contains the original source tree with minimal updates
required to compile and run on modern Java.

## Build

Windows:

build.bat

## Run

run.bat

## Structure

dataStructure/      core data structures  
graphStructure/     graph model  
operation/          graph algorithms  
userInterface/      Swing UI  
images/             toolbar icons  
help/               HTML help pages  
docs/               Pdf files from around 2004
## Notes

The original code used several obsolete Java APIs.
The following updates were applied:

- replaced legacy JPEG encoder with ImageIO
- renamed identifiers conflicting with modern Java keywords
- added simple build and run scripts
- included runtime resources in build output

Applet support remains for historical reasons but modern browsers do not support Java applets.
The desktop application is the primary runtime target.