// JavaScript personalizado

// Configuración global de SweetAlert2
const Toast = Swal.mixin({
    toast: true,
    position: 'top-end',
    showConfirmButton: false,
    timer: 3000,
    timerProgressBar: true,
    didOpen: (toast) => {
        toast.addEventListener('mouseenter', Swal.stopTimer)
        toast.addEventListener('mouseleave', Swal.resumeTimer)
    }
});

// Función para mostrar notificaciones tipo toast
function showToast(icon, title) {
    Toast.fire({
        icon: icon,
        title: title
    });
}

// Validación de formularios
document.addEventListener('DOMContentLoaded', function() {
    // Añadir validación de Bootstrap a todos los formularios
    const forms = document.querySelectorAll('form');

    forms.forEach(form => {
        form.addEventListener('submit', function(event) {
            if (!form.checkValidity()) {
                event.preventDefault();
                event.stopPropagation();
            }
            form.classList.add('was-validated');
        });
    });
});

// Función para validar email
function validateEmail(email) {
    const re = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    return re.test(email);
}

// Función para validar contraseña
function validatePassword(password) {
    // Mínimo 6 caracteres
    return password.length >= 6;
}

// Animación de carga
function showLoading() {
    Swal.fire({
        title: 'Procesando...',
        allowOutsideClick: false,
        didOpen: () => {
            Swal.showLoading();
        }
    });
}

// Cerrar loading
function closeLoading() {
    Swal.close();
}

// Confirmación genérica
function confirmAction(title, text, confirmText = 'Sí, continuar', cancelText = 'Cancelar') {
    return Swal.fire({
        title: title,
        text: text,
        icon: 'warning',
        showCancelButton: true,
        confirmButtonColor: '#3085d6',
        cancelButtonColor: '#d33',
        confirmButtonText: confirmText,
        cancelButtonText: cancelText
    });
}

// Animación para los cards
const cards = document.querySelectorAll('.card');
cards.forEach((card, index) => {
    setTimeout(() => {
        card.style.opacity = '0';
        card.style.transform = 'translateY(20px)';
        setTimeout(() => {
            card.style.transition = 'all 0.5s ease';
            card.style.opacity = '1';
            card.style.transform = 'translateY(0)';
        }, 100);
    }, index * 100);
});

console.log('Sistema de Login cargado correctamente ✓');