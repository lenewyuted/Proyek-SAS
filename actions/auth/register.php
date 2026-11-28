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
            $_SESSION['errors'] = $errors;
            unset($request['password'], $request['password_confirmation']);
            $_SESSION['old'] = $request;

            header('location: ../../pages/auth/register.php');
            exit;
        }

        $query = "insert into users(name, email, password, role) 
                    values (:name, :email, :password, :role)";

        $stmt = $pdo->prepare($query);
        $stmt->execute([
            'name' => $request['name'],
            'email' => $request['email'],
            'password' => password_hash($request['password'], PASSWORD_BCRYPT),
            'role' => 'customer', //yg register otomatis jdi mebmber, karena kalau admin udh langsung ditambahkan lewat database 
        ]);

        $pdo->commit();
        $_SESSION['success'] = "Registrasi pengguna baru sudah berhasil";
        // if ($_SESSION['errors']) {
        //     unset($_SESSION['errors']);
        // }

        header('location: ../../pages/auth/login.php');
        exit;
    } catch (PDOException $e) {
        $pdo->rollBack();
        throw $e;
    }
}
