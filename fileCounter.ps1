# Define an array of file extensions to search for
$extensions = @(".txt", ".docx", ".pdf", ".jpg", ".png")

# Set a directory to search in
$directory = "C:\Users\user\OneDrive\Desktop"

# Initialize total count and size
$totalFiles = 0
$totalSize = 0

# Loop through each extension in the array
foreach ($ext in $extensions){
    # Get all files with the current extension in the specified directory
    $files = Get-ChildItem -Path $directory -Filter *$ext

    # Count the number of files found
    $count = $files.Count 

    # Calculate their total size in MB
    $size = ($files | Measure-Object -Property Length -Sum).Sum / 1MB

    # Add to the running totals
    $totalFiles += $count
    $totalSize += $size

    # Display information for the current file extension
    Write-Host "Number of $ext files: $count, Total size: $($size.ToString('N2')) MB"
}

# Display the total number of files
Write-Host "Total number of files: $totalFiles"

# Display the total file size
Write-Host "Total size of all files: $($totalSize.ToString('N2')) MB"