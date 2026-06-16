# Book API Test Script (Node/Express Backend)

This script tests a CRUD API for books running on `http://localhost:3000/api/books`.

---

## Base URL

```powershell
$baseUrl = "http://localhost:3000/api/books"
```

---

## 1. Get All Books (Initial State)

```powershell
Write-Host "--- Test 1: Get all books ---"
$books = Invoke-RestMethod -Uri $baseUrl -Method Get
$books | ConvertTo-Json
```

---

## 2. Create a New Book

```powershell
Write-Host "--- Test 2: Create book ---"

$body = @{
    title  = "The House of Hunger"
    author = "Dambudzo Marechera"
    price  = 15.99
} | ConvertTo-Json

$newBook = Invoke-RestMethod -Uri $baseUrl -Method Post -Body $body -ContentType "application/json"

$newBook | ConvertTo-Json
$bookId = $newBook._id
```

---

## 3. Get All Books (After Insert)

```powershell
Write-Host "--- Test 3: Get all books after insert ---"
Invoke-RestMethod -Uri $baseUrl -Method Get | ConvertTo-Json
```

---

## 4. Get Book by ID

```powershell
Write-Host "--- Test 4: Get book by ID ---"
Invoke-RestMethod -Uri "$baseUrl/$bookId" -Method Get | ConvertTo-Json
```

---

## 5. Test Invalid ID

```powershell
Write-Host "--- Test 5: Invalid ID test ---"

try {
    Invoke-RestMethod -Uri "$baseUrl/507f1f77bcf86cd799439011" -Method Get
} catch {
    Write-Host "Error caught"
    Write-Host $_.Exception.Response.StatusCode.value__
}
```

---

## 6. Update Book

```powershell
Write-Host "--- Test 6: Update book ---"

$updateBody = @{
    title  = "The House of Hunger (Updated)"
    author = "Dambudzo Marechera"
    price  = 19.99
} | ConvertTo-Json

Invoke-RestMethod -Uri "$baseUrl/$bookId" -Method Put -Body $updateBody -ContentType "application/json" | ConvertTo-Json
```

---

## 7. Delete Book

```powershell
Write-Host "--- Test 7: Delete book ---"
Invoke-RestMethod -Uri "$baseUrl/$bookId" -Method Delete | ConvertTo-Json
```

---

## 8. Verify Deletion

```powershell
Write-Host "--- Test 8: Verify deletion ---"

try {
    Invoke-RestMethod -Uri "$baseUrl/$bookId" -Method Get
} catch {
    Write-Host "Book not found (expected)"
    Write-Host $_.Exception.Response.StatusCode.value__
}
```
