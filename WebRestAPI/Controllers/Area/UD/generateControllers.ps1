$template = "AddressController.cs"

$classes = @(
    "Course",
    "Employer",
    "Enrollment",
    "Grade",
    "GradeConversion",
    "GradeType",
    "GradeTypeWeight",
    "Instructor",
    "InstructorAddress",
    "Location",
    "Section",
    "SectionLocation",
    "Student",
    "StudentAddress",
    "StudentEmployer",
    "Zipcode"
)

$templateContent = Get-Content $template -Raw

foreach ($class in $classes) {
    $newContent = $templateContent -replace "Address", $class
    $newFile = "$class" + "Controller.cs"

    Set-Content $newFile $newContent

    Write-Host "Created $newFile"
}