package com.audioconverter.model;

public class SupportedFormat {
    private String extension;
    private String name;
    private String description;
    private String mimeType;
    private boolean isInputSupported;
    private boolean isOutputSupported;
    private String[] bitrates;
    
    public SupportedFormat() {}
    
    public SupportedFormat(String extension, String name, String description, 
                           String mimeType, boolean isInputSupported, boolean isOutputSupported) {
        this.extension = extension;
        this.name = name;
        this.description = description;
        this.mimeType = mimeType;
        this.isInputSupported = isInputSupported;
        this.isOutputSupported = isOutputSupported;
    }
    
    // Getters
    public String getExtension() { return extension; }
    public String getName() { return name; }
    public String getDescription() { return description; }
    public String getMimeType() { return mimeType; }
    public boolean isInputSupported() { return isInputSupported; }
    public boolean isOutputSupported() { return isOutputSupported; }
    public String[] getBitrates() { return bitrates; }
    
    // Setters
    public void setExtension(String extension) { this.extension = extension; }
    public void setName(String name) { this.name = name; }
    public void setDescription(String description) { this.description = description; }
    public void setMimeType(String mimeType) { this.mimeType = mimeType; }
    public void setInputSupported(boolean inputSupported) { isInputSupported = inputSupported; }
    public void setOutputSupported(boolean outputSupported) { isOutputSupported = outputSupported; }
    public void setBitrates(String[] bitrates) { this.bitrates = bitrates; }
    
    @Override
    public String toString() {
        return extension.toUpperCase() + " - " + name;
    }
}