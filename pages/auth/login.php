<?php
require_once __DIR__ . "/../../middleware/auth.php";
sessionStart();

$errors = $_SESSION['errors'] ?? [];
unset($_SESSION['errors']);
?>

<!DOCTYPE html>
<html lang="id">

<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>TechHub - Login</title>

  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">


  <link rel="stylesheet" href="../../styles/base.css">
  <link rel="stylesheet" href="../../styles/auth/login.css">
  <link rel="stylesheet" href="../../styles/components/landing/footer.css">

</head>

<body>
  <div class="announcement-bar">
    Discover Premium PC Components Built for Performance, Speed, and Reliability
  </div>
  <div class="login-wrapper">

    <div class="login-container">
      <div class="login-form-section">
        <div class="login-header">
          <h2>Welcome Back</h2>
          <p>Login to your account</p>
        </div>
        <?php if (count($errors) > 0): ?>
          <div class="alert-box alert-error">
            <i class="fa-solid fa-circle-exclamation"></i> <?= htmlspecialchars($errors['login']) ?>
          </div>
        <?php endif; ?>
        <form action="../../actions/auth/login.php" method="POST" class="login-form">
          <div class="form-group">
            <label for="email">Email</label>
            <div class="input-with-icon">
              <i class="bi bi-envelope"></i>
              <input type="email" id="email" name="email" placeholder="example@gmail.com" required>
            </div>
          </div>
          <div class="form-group">
            <label for="password">Password</label>
            <div class="input-with-icon">
              <i class="bi bi-lock"></i>
              <input type="password" id="password" name="password" placeholder="Password" required>
            </div>
          </div>
          <button type="submit" name="login" class="btn-login">Login</button>
          <div class="register-prompt">
            <span>Don't have an account?</span>
            <a href="register.php" class="register-link">Register</a>
          </div>
        </form>
      </div>
      <!-- <div class="login-banner-section"> -->
      <div class="banner-image">
        <img src="../../assets/img/login.png" alt="Laptop Illustration">
      </div>
      <!-- </div> -->
    </div>
  </div>



</body>

</html>