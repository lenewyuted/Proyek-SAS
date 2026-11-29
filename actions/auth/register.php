<?php
require_once __DIR__ . "/../../middleware/auth.php";
require_once __DIR__ . "/../../config/database.php";
require_once __DIR__ . "/../../validations/auth-validation.php";
sessionStart();

if (isset($_POST['register']) && $_SERVER['REQUEST_METHOD'] === 'POST') {
    try {
        $pdo->beginTransaction();

        $request = getRegisterRequest($_POST);
        $errors = validateRegister($request);

        if (count($errors) > 0) {
            $pdo->rollBack();
            $_SESSION['errors'] = $errors;
            unset($request['password'], $request['password_confirmation']);
            $_SESSION['old'] = $request;

            header('location: ../../pages/auth/register.php');
            exit;
        }

        $query = "INSERT INTO users(name, email, password, role) 
                  VALUES (:name, :email, :password, :role)";

        $stmt = $pdo->prepare($query);
        $stmt->execute([
            'name' => $request['name'],
            'email' => $request['email'],
            'password' => password_hash($request['password'], PASSWORD_BCRYPT),
            'role' => 'customer',
        ]);

        $pdo->commit();
        $_SESSION['success'] = "Registrasi pengguna baru sudah berhasil";

        header('location: ../../pages/auth/login.php');
        exit;
    } catch (PDOException $e) {
        if ($pdo->inTransaction()) {
            $pdo->rollBack();
        }
        $_SESSION['errors'] = [
            "register" => "Registrasi gagal. Email mungkin sudah terdaftar atau terjadi gangguan sistem."
        ];
        unset($request['password'], $request['password_confirmation']);
        $_SESSION['old'] = $request ?? [];

        header('location: ../../pages/auth/register.php');
        exit;
    }
}
