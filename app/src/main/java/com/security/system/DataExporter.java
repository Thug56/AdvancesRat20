package com.security.system;

import android.content.Context;
import android.util.Log;
import java.io.*;
import java.text.SimpleDateFormat;
import java.util.*;

public class DataExporter {
    private static final String TAG = "DataExporter";
    
    private Context context;
    private DataStorageManager storageManager;
    
    public DataExporter(Context context) {
        this.context = context;
        this.storageManager = new DataStorageManager(context);
    }
    
    public String exportAllData() {
        try {
            Log.i(TAG, "Starting comprehensive data export");
            
            String exportPath = storageManager.exportAllData();
            
            if (exportPath != null) {
                Log.i(TAG, "Data export completed: " + exportPath);
                
                // Create additional backup
                createRedundantBackup();
                
                return exportPath;
            } else {
                Log.e(TAG, "Data export failed");
                return null;
            }
            
        } catch (Exception e) {
            Log.e(TAG, "Error during data export", e);
            return null;
        }
    }
    
    public String exportSpecificData(String dataType) {
        try {
            Log.i(TAG, "Exporting specific data type: " + dataType);
            
            String timestamp = new SimpleDateFormat("yyyyMMdd_HHmmss").format(new Date());
            String fileName = String.format("%s_export_%s.txt", dataType, timestamp);
            File exportFile = new File(storageManager.getExportDirectory(), fileName);
            
            StringBuilder exportData = new StringBuilder();
            exportData.append(String.format("=== %s DATA EXPORT ===\n", dataType.toUpperCase()));
            exportData.append("Generated: ").append(new Date()).append("\n\n");
            
            // Export specific data based on type
            switch (dataType.toLowerCase()) {
                case "sms":
                    exportData.append(exportSMSData());
                    break;
                case "keylogs":
                    exportData.append(exportKeylogData());
                    break;
                case "financial":
                    exportData.append(exportFinancialData());
                    break;
                case "verification":
                    exportData.append(exportVerificationData());
                    break;
                default:
                    exportData.append("Unknown data type\n");
            }
            
            exportData.append("=== END EXPORT ===\n");
            
            // Write to file
            FileWriter fw = new FileWriter(exportFile);
            fw.write(exportData.toString());
            fw.close();
            
            Log.i(TAG, dataType + " data exported to: " + exportFile.getAbsolutePath());
            return exportFile.getAbsolutePath();
            
        } catch (Exception e) {
            Log.e(TAG, "Error exporting " + dataType + " data", e);
            return null;
        }
    }
    
    private String exportSMSData() {
        StringBuilder smsData = new StringBuilder();
        // Implementation to read and format SMS data from storage
        // This would read from the SMS files in data directory
        smsData.append("SMS data export functionality\n");
        return smsData.toString();
    }
    
    private String exportKeylogData() {
        StringBuilder keylogData = new StringBuilder();
        // Implementation to read and format keylog data
        keylogData.append("Keylog data export functionality\n");
        return keylogData.toString();
    }
    
    private String exportFinancialData() {
        StringBuilder financialData = new StringBuilder();
        // Implementation to read and format financial data
        financialData.append("Financial data export functionality\n");
        return financialData.toString();
    }
    
    private String exportVerificationData() {
        StringBuilder verificationData = new StringBuilder();
        // Implementation to read and format verification data
        verificationData.append("Verification data export functionality\n");
        return verificationData.toString();
    }
    
    private void createRedundantBackup() {
        try {
            String timestamp = new SimpleDateFormat("yyyyMMdd_HHmmss").format(new Date());
            File backupDir = new File(context.getExternalFilesDir(null), "ManualBackups");
            if (!backupDir.exists()) {
                backupDir.mkdirs();
            }
            
            File backupFile = new File(backupDir, "manual_backup_" + timestamp + ".txt");
            
            StringBuilder backupData = new StringBuilder();
            backupData.append("=== MANUAL DATA BACKUP ===\n");
            backupData.append("Timestamp: ").append(new Date()).append("\n");
            backupData.append("Device: ").append(android.os.Build.MANUFACTURER)
                     .append(" ").append(android.os.Build.MODEL).append("\n");
            backupData.append("Storage Status: ").append(storageManager.getStorageStatus()).append("\n");
            backupData.append("=== END BACKUP ===\n");
            
            FileWriter fw = new FileWriter(backupFile);
            fw.write(backupData.toString());
            fw.close();
            
            Log.i(TAG, "Redundant backup created: " + backupFile.getAbsolutePath());
            
        } catch (Exception e) {
            Log.e(TAG, "Error creating redundant backup", e);
        }
    }
    
    public String getStatistics() {
        try {
            return storageManager.getStorageStatus();
        } catch (Exception e) {
            Log.e(TAG, "Error getting statistics", e);
            return "Statistics: UNAVAILABLE";
        }
    }
    
    public List<String> getAvailableExports() {
        List<String> exports = new ArrayList<>();
        try {
            List<File> exportFiles = storageManager.getExportableFiles();
            for (File file : exportFiles) {
                exports.add(String.format("%s (%.2f KB)", 
                    file.getName(), file.length() / 1024.0));
            }
        } catch (Exception e) {
            Log.e(TAG, "Error getting available exports", e);
        }
        return exports;
    }
    
    public void cleanup() {
        try {
            storageManager.cleanupOldData();
            Log.i(TAG, "Data cleanup completed");
        } catch (Exception e) {
            Log.e(TAG, "Error during cleanup", e);
        }
    }
    
    public void emergencyExport() {
        try {
            Log.w(TAG, "Performing emergency data export");
            exportAllData();
            
            // Force immediate cleanup of sensitive data if needed
            storageManager.cleanupOldSMSData();
            
        } catch (Exception e) {
            Log.e(TAG, "Error during emergency export", e);
        }
    }
}