<?php
require_once '../config/Database.php';
require_once '../models/User.php';

class AuthController {
    private $db;
    private $user;

    public function __construct() {
        $database = new Database();
        $this->db = $database->getConnection();
        $this->user = new User($this->db);
    }


    public function login() {
        if($_SERVER['REQUEST_METHOD'] == 'POST') {
            $data = json_decode(file_get_contents("php://input"));

            if(!empty($data->email) && !empty($data->password)) {
                $this->user->email = $data->email;
                $this->user->password = $data->password;

                if($this->user->login()) {
                    session_start();
                    $_SESSION['user_id'] = $this->user->id;
                    $_SESSION['user_nombre'] = $this->user->nombre;
                    $_SESSION['user_email'] = $this->user->email;
                    $_SESSION['logged_in'] = true;

                    http_response_code(200);
                    echo json_encode(array(
                        "success" => true,
                        "message" => "Login exitoso",
                        "user" => array(
                            "nombre" => $this->user->nombre,
                            "email" => $this->user->email
                        )
                    ));
                } else {
                    http_response_code(401);
                    echo json_encode(array(
                        "success" => false,
                        "message" => "Email o contraseña incorrectos"
                    ));
                }
            } else {
                http_response_code(400);
                echo json_encode(array(
                    "success" => false,
                    "message" => "Datos incompletos"
                ));
            }
        }
    }


    public function register() {
        if($_SERVER['REQUEST_METHOD'] == 'POST') {
            $data = json_decode(file_get_contents("php://input"));

            if(!empty($data->nombre) && !empty($data->email) && !empty($data->password)) {
                $this->user->nombre = $data->nombre;
                $this->user->email = $data->email;
                $this->user->password = $data->password;

                // Verificar si el email ya existe
                if($this->user->emailExists()) {
                    http_response_code(400);
                    echo json_encode(array(
                        "success" => false,
                        "message" => "El email ya está registrado"
                    ));
                    return;
                }

                if($this->user->register()) {
                    http_response_code(201);
                    echo json_encode(array(
                        "success" => true,
                        "message" => "Usuario registrado exitosamente"
                    ));
                } else {
                    http_response_code(503);
                    echo json_encode(array(
                        "success" => false,
                        "message" => "Error al registrar usuario"
                    ));
                }
            } else {
                http_response_code(400);
                echo json_encode(array(
                    "success" => false,
                    "message" => "Datos incompletos"
                ));
            }
        }
    }


    public function logout() {
        session_start();
        session_unset();
        session_destroy();

        http_response_code(200);
        echo json_encode(array(
            "success" => true,
            "message" => "Sesión cerrada"
        ));
    }
}

// Manejar las peticiones
if(isset($_GET['action'])) {
    $controller = new AuthController();

    switch($_GET['action']) {
        case 'login':
            $controller->login();
            break;
        case 'register':
            $controller->register();
            break;
        case 'logout':
            $controller->logout();
            break;
        default:
            http_response_code(404);
            echo json_encode(array("message" => "Acción no encontrada"));
            break;
    }
}
?>