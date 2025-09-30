<?php
require_once '../includes/session.php';
requireLogin();
$userData = getUserData();
$pageTitle = "Dashboard";
include_once '../views/templates/header.php';
?>

<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
    <div class="container-fluid">
        <a class="navbar-brand" href="#">
            <i class="bi bi-speedometer2"></i> Mi Sistema
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="#" id="userDropdown" role="button"
                       data-bs-toggle="dropdown" aria-expanded="false">
                        <i class="bi bi-person-circle"></i> <?php echo htmlspecialchars($userData['nombre']); ?>
                    </a>
                    <ul class="dropdown-menu dropdown-menu-end" aria-labelledby="userDropdown">
                        <li><a class="dropdown-item" href="#"><i class="bi bi-person"></i> Perfil</a></li>
                        <li><a class="dropdown-item" href="#"><i class="bi bi-gear"></i> Configuración</a></li>
                        <li><hr class="dropdown-divider"></li>
                        <li><a class="dropdown-item" href="#" id="logoutBtn">
                                <i class="bi bi-box-arrow-right"></i> Cerrar Sesión
                            </a></li>
                    </ul>
                </li>
            </ul>
        </div>
    </div>
</nav>

<div class="container mt-5">
    <div class="row">
        <div class="col-12">
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                <h4 class="alert-heading">
                    <i class="bi bi-check-circle-fill"></i> ¡Bienvenido, <?php echo htmlspecialchars($userData['nombre']); ?>!
                </h4>
                <p>Has iniciado sesión exitosamente en el sistema.</p>
                <hr>
                <p class="mb-0">Email: <?php echo htmlspecialchars($userData['email']); ?></p>
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
        </div>
    </div>

    <div class="row g-4 mt-2">
        <div class="col-md-4">
            <div class="card text-white bg-primary">
                <div class="card-body">
                    <div class="d-flex justify-content-between align-items-center">
                        <div>
                            <h5 class="card-title">Usuarios</h5>
                            <h2 class="mb-0">150</h2>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card">
                <div class="card-header">
                    <h5 class="mb-0"><i class="bi bi-bell"></i> Notificaciones</h5>
                </div>
                <div class="card-body">
                    <div class="alert alert-info" role="alert">
                        <i class="bi bi-info-circle"></i> Tienes 3 nuevas notificaciones
                    </div>
                    <div class="alert alert-warning" role="alert">
                        <i class="bi bi-exclamation-triangle"></i> 2 tareas pendientes
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
    // Manejar cierre de sesión
    document.getElementById('logoutBtn').addEventListener('click', async function(e) {
        e.preventDefault();

        const result = await Swal.fire({
            title: '¿Cerrar sesión?',
            text: "¿Estás seguro de que quieres salir?",
            icon: 'question',
            showCancelButton: true,
            confirmButtonColor: '#3085d6',
            cancelButtonColor: '#d33',
            confirmButtonText: 'Sí, cerrar sesión',
            cancelButtonText: 'Cancelar'
        });

        if(result.isConfirmed) {
            try {
                const response = await fetch('/controllers/AuthController.php?action=logout', {
                    method: 'POST'
                });

                const data = await response.json();

                if(data.success) {
                    Swal.fire({
                        icon: 'success',
                        title: 'Sesión cerrada',
                        text: 'Hasta pronto!',
                        showConfirmButton: false,
                        timer: 1500
                    }).then(() => {
                        window.location.href = '/public/index.php?page=login';
                    });
                }
            } catch(error) {
                Swal.fire({
                    icon: 'error',
                    title: 'Error',
                    text: 'Ocurrió un error al cerrar sesión'
                });
            }
        }
    });
</script>

<?php include_once '../views/templates/footer.php'; ?><i class="bi bi-people" style="font-size: 3rem; opacity: 0.5;"></i>
</div>
</div>
</div>
</div>

<div class="col-md-4">
    <div class="card text-white bg-success">
        <div class="card-body">
            <div class="d-flex justify-content-between align-items-center">
                <div>
                    <h5 class="card-title">Proyectos</h5>
                    <h2 class="mb-0">48</h2>
                </div>
                <i class="bi bi-folder" style="font-size: 3rem; opacity: 0.5;"></i>
            </div>
        </div>
    </div>
</div>

<div class="col-md-4">
    <div class="card text-white bg-warning">
        <div class="card-body">
            <div class="d-flex justify-content-between align-items-center">
                <div>
                    <h5 class="card-title">Tareas</h5>
                    <h2 class="mb-0">32</h2>
                </div>
                <i class="bi bi-list-check" style="font-size: 3rem; opacity: 0.5;"></i>
            </div>
        </div>
    </div>
</div>
</div>

<div class="row mt-4">
    <div class="col-md-8">
        <div class="card">
            <div class="card-header">
                <h5 class="mb-0"><i class="bi bi-graph-up"></i> Actividad Reciente</h5>
            </div>
            <div class="card-body">
                <div class="list-group list-group-flush">
                    <div class="list-group-item">
                        <div class="d-flex justify-content-between">
                            <div>
                                <h6 class="mb-1">Nuevo usuario registrado</h6>
                                <small class="text-muted">Hace 5 minutos</small>
                            </div>
                            <span class="badge bg-primary">Nuevo</span>
                        </div>
                    </div>
                    <div class="list-group-item">
                        <div class="d-flex justify-content-between">
                            <div>
                                <h6 class="mb-1">Proyecto actualizado</h6>
                                <small class="text-muted">Hace 1 hora</small>
                            </div>
                            <span class="badge bg-success">Actualizado</span>
                        </div>
                    </div>
                    <div class="list-group-item">
                        <div class="d-flex justify-content-between">
                            <div>
                                <h6 class="mb-1">Tarea completada</h6>
                                <small class="text-muted">Hace 3 horas</small>
                            </div>
                            <span class="badge bg-info">Completado</span>
                        </div>