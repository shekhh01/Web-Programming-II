<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Booking</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">

    <style>
        .preview-img {
            width: 200px;
            height: 200px;
            object-fit: cover;
            border: 2px solid #ccc;
            border-radius: 10px;
            margin-top: 10px;
            display: none;
        }
    </style>
</head>

<body>

<div class="container mt-5">

    <h2 class="mb-4">Interior Design Booking</h2>

    <!-- BOOKING FORM -->
    <form action="${pageContext.request.contextPath}/booking"
          method="post"
          enctype="multipart/form-data">

        <!-- NAME -->
        <div class="mb-3">
            <label>Name</label>
            <input type="text" name="name" class="form-control" required>
        </div>

        <!-- EMAIL -->
        <div class="mb-3">
            <label>Email</label>
            <input type="email" name="email" class="form-control" required>
        </div>

        <!-- PHONE -->
        <div class="mb-3">
            <label>Phone</label>
            <input type="text" name="phone" class="form-control" required>
        </div>

        <!-- DETAILS -->
        <div class="mb-3">
            <label>Project Details</label>
            <textarea name="details" class="form-control" rows="4" required></textarea>
        </div>

        <!-- UPLOAD INSTRUCTIONS -->
        <div class="alert alert-info mt-4 mb-3">
            <strong>Your Booking Feature Will Include:</strong><br>
            User can upload:<br>
            ✅ sofa image<br>
            ✅ room style image<br>
            ✅ kitchen idea image<br>
            ✅ office design image<br>
            ✅ any preferred product image
        </div>

        <!-- IMAGE UPLOAD -->
        <div class="mb-3">
            <label>Upload Preferred Design Image (Optional)</label>
            <input type="file" name="image" class="form-control" accept="image/*"
                   onchange="previewImage(event)">
            
            <!-- Preview -->
            <img id="preview" class="preview-img">
        </div>

        <button type="submit" class="btn btn-success">
            Submit Booking
        </button>

    </form>

</div>

<!-- IMAGE PREVIEW SCRIPT -->
<script>
    function previewImage(event) {
        let reader = new FileReader();
        reader.onload = function () {
            let output = document.getElementById('preview');
            output.src = reader.result;
            output.style.display = "block";
        };
        reader.readAsDataURL(event.target.files[0]);
    }
</script>

</body>
</html>