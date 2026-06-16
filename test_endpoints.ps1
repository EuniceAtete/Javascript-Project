$baseUrl = "http://localhost:3000/api/books"

Write-Host "--- Test 1: Get all books (Initial) ---"
$books = Invoke-RestMethod -Uri $baseUrl -Method Get
$books | ConvertTo-Json

Write-Host "`n--- Test 2: Create a new book ---"
$body = @{
    title = "The House of Hunger"
    author = "Dambudzo Marechera"
    price = 15.99
} | ConvertTo-Json -Depth 5
$newBook = Invoke-RestMethod -Uri $baseUrl -Method Post -Body $body -ContentType "application/json"
$newBook | ConvertTo-Json
$bookId = $newBook._id

Write-Host "`n--- Test 3: Get all books (After insertion) ---"
$booksAfter = Invoke-RestMethod -Uri $baseUrl -Method Get
$booksAfter | ConvertTo-Json

Write-Host "`n--- Test 4: Get book by ID ($bookId) ---"
$singleBook = Invoke-RestMethod -Uri "$baseUrl/$bookId" -Method Get
$singleBook | ConvertTo-Json

Write-Host "`n--- Test 5: Get book by non-existent ID ---"
try {
    $res = Invoke-RestMethod -Uri "$baseUrl/507f1f77bcf86cd799439011" -Method Get
} catch {
    Write-Host "Caught expected error: $_"
    Write-Host "Status Code: $($_.Exception.Response.StatusCode.value__)"
}

Write-Host "`n--- Test 6: Update book by ID ($bookId) ---"
$updateBody = @{
    title = "The House of Hunger (Updated Edition)"
    author = "Dambudzo Marechera"
    price = 19.99
} | ConvertTo-Json -Depth 5
$updatedBook = Invoke-RestMethod -Uri "$baseUrl/$bookId" -Method Put -Body $updateBody -ContentType "application/json"
$updatedBook | ConvertTo-Json

Write-Host "`n--- Test 7: Delete book by ID ($bookId) ---"
$deletedBook = Invoke-RestMethod -Uri "$baseUrl/$bookId" -Method Delete
$deletedBook | ConvertTo-Json

Write-Host "`n--- Test 8: Get deleted book by ID (should be 404) ---"
try {
    $res = Invoke-RestMethod -Uri "$baseUrl/$bookId" -Method Get
} catch {
    Write-Host "Caught expected error: $_"
    Write-Host "Status Code: $($_.Exception.Response.StatusCode.value__)"
}
