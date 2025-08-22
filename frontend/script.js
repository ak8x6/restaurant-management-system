





const loginForm = document.getElementById('loginForm');
const usernameInput = document.getElementById('username');
const passwordInput = document.getElementById('password');
const togglePasswordBtn = document.getElementById('togglePassword');
const rememberMeCheckbox = document.getElementById('rememberMe');
const loginBtn = document.getElementById('loginBtn');
const demoToggle = document.getElementById('demoToggle');
const demoCredentials = document.getElementById('demoCredentials');
const forgotPasswordLink = document.getElementById('forgotPassword');
const toast = document.getElementById('toast');


const usernameError = document.getElementById('usernameError');
const passwordError = document.getElementById('passwordError');


const CONFIG = {
    
    API_BASE_URL: 'http://localhost:3001',
    LOGIN_ENDPOINT: '/login',
    
    
    PASSWORD_MIN_LENGTH: 4,
    PASSWORD_REQUIRE_UPPERCASE: false,
    PASSWORD_REQUIRE_LOWERCASE: false,
    PASSWORD_REQUIRE_NUMBER: false,
    PASSWORD_REQUIRE_SPECIAL: false,
    
    
    REMEMBER_ME_DAYS: 30,
    
    
    TOAST_DURATION: 4000,
};




function validateUsername(username) {
    
    const usernameRegex = /^[a-zA-Z][a-zA-Z0-9_]{0,29}$/;
    return usernameRegex.test(username);
}


function validatePassword(password) {
    const errors = [];
    
    if (password.length < CONFIG.PASSWORD_MIN_LENGTH) {
        errors.push(`Password must be at least ${CONFIG.PASSWORD_MIN_LENGTH} characters`);
    }
    
    if (CONFIG.PASSWORD_REQUIRE_UPPERCASE && !/[A-Z]/.test(password)) {
        errors.push('Password must contain an uppercase letter');
    }
    
    if (CONFIG.PASSWORD_REQUIRE_LOWERCASE && !/[a-z]/.test(password)) {
        errors.push('Password must contain a lowercase letter');
    }
    
    if (CONFIG.PASSWORD_REQUIRE_NUMBER && !/\d/.test(password)) {
        errors.push('Password must contain a number');
    }
    
    if (CONFIG.PASSWORD_REQUIRE_SPECIAL && !/[!@#$%^&*(),.?":{}|<>]/.test(password)) {
        errors.push('Password must contain a special character');
    }
    
    return {
        isValid: errors.length === 0,
        errors: errors
    };
}


function showError(inputElement, errorElement, message) {
    errorElement.textContent = message;
    inputElement.style.borderColor = 'var(--error)';
}


function clearError(inputElement, errorElement) {
    errorElement.textContent = '';
    inputElement.style.borderColor = '#e0e0e0';
}


function clearAllErrors() {
    clearError(usernameInput, usernameError);
    clearError(passwordInput, passwordError);
}




function showToast(message, type = 'success') {
    const toastIcon = toast.querySelector('.toast-icon');
    const toastMessage = toast.querySelector('.toast-message');
    
    
    toastMessage.textContent = message;
    
    
    if (type === 'success') {
        toast.classList.remove('error');
        toast.classList.add('success');
        toastIcon.innerHTML = `
            <path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"/>
            <polyline points="22 4 12 14.01 9 11.01"/>
        `;
    } else if (type === 'error') {
        toast.classList.remove('success');
        toast.classList.add('error');
        toastIcon.innerHTML = `
            <circle cx="12" cy="12" r="10"/>
            <line x1="15" y1="9" x2="9" y2="15"/>
            <line x1="9" y1="9" x2="15" y2="15"/>
        `;
    }
    
    
    toast.classList.add('show');
    
    
    setTimeout(() => {
        toast.classList.remove('show');
    }, CONFIG.TOAST_DURATION);
}




function saveCredentials(username) {
    if (rememberMeCheckbox.checked) {
        const expiryDate = new Date();
        expiryDate.setDate(expiryDate.getDate() + CONFIG.REMEMBER_ME_DAYS);
        
        localStorage.setItem('bellavista_username', username);
        localStorage.setItem('bellavista_remember_expiry', expiryDate.toISOString());
    }
}


function loadSavedCredentials() {
    const savedUsername = localStorage.getItem('bellavista_username');
    const expiryDate = localStorage.getItem('bellavista_remember_expiry');
    
    if (savedUsername && expiryDate) {
        const expiry = new Date(expiryDate);
        if (expiry > new Date()) {
            usernameInput.value = savedUsername;
            rememberMeCheckbox.checked = true;
        } else {
            clearSavedCredentials();
        }
    }
}


function clearSavedCredentials() {
    localStorage.removeItem('bellavista_username');
    localStorage.removeItem('bellavista_remember_expiry');
}




async function loginUser(username, password) {
    try {
        const response = await fetch(`${CONFIG.API_BASE_URL}${CONFIG.LOGIN_ENDPOINT}`, {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json',
            },
            body: JSON.stringify({
                username: username,
                password: password
            })
        });
        
        const data = await response.json();
        
        if (response.ok) {
            return {
                success: true,
                data: data
            };
        } else {
            return {
                success: false,
                message: data.message || 'Login failed'
            };
        }
    } catch (error) {
        console.error('Login error:', error);
        return {
            success: false,
            message: 'Network error. Please check your connection.'
        };
    }
}


function demoLogin(username, password) {
    
    const demoUsers = {
        'bella_manager': { password: 'BellaManager2025!', role: 'Manager' },
        'bella_waiter1': { password: 'Waiter2025!', role: 'Waiter' },
        'bella_host': { password: 'Host2025!', role: 'Host' },
        'bella_chef': { password: 'Chef2025!', role: 'Chef' },
        'bella_dbadmin': { password: 'DBAdmin2025!', role: 'Admin' }
    };
    
    const user = demoUsers[username.toLowerCase()];
    
    if (user && user.password === password) {
        return {
            success: true,
            data: {
                token: 'demo_token_' + Date.now(),
                user: {
                    username: username,
                    sessionUser: username.toUpperCase(),
                    role: user.role
                }
            }
        };
    } else {
        return {
            success: false,
            message: 'Invalid username or password'
        };
    }
}




function validateForm() {
    let isValid = true;
    
    
    clearAllErrors();
    
    
    const username = usernameInput.value.trim();
    if (!username) {
        showError(usernameInput, usernameError, 'Username is required');
        isValid = false;
    } else if (!validateUsername(username)) {
        showError(usernameInput, usernameError, 'Invalid username format (alphanumeric, underscores, max 30 chars)');
        isValid = false;
    }
    
    
    const password = passwordInput.value;
    if (!password) {
        showError(passwordInput, passwordError, 'Password is required');
        isValid = false;
    } else {
        const passwordValidation = validatePassword(password);
        if (!passwordValidation.isValid) {
            showError(passwordInput, passwordError, passwordValidation.errors[0]);
            isValid = false;
        }
    }
    
    return isValid;
}




async function handleFormSubmit(event) {
    event.preventDefault();
    
    
    if (!validateForm()) {
        showToast('Please correct the errors in the form', 'error');
        return;
    }
    
    
    loginBtn.classList.add('loading');
    loginBtn.disabled = true;
    
    
    const username = usernameInput.value.trim();
    const password = passwordInput.value;
    
    try {
        
        let result;
        
        try {
            result = await loginUser(username, password);
        } catch (apiError) {
            console.warn('API not available, using demo login:', apiError);
            
            result = demoLogin(username, password);
        }
        
        if (result.success) {
            
            saveCredentials(username);
            
            
            sessionStorage.setItem('bellavista_username', username);
            sessionStorage.setItem('bellavista_password', password);
            
            
            if (result.data.user) {
                sessionStorage.setItem('bellavista_user', JSON.stringify(result.data.user));
                
                
                const role = result.data.user.role || 'User';
                sessionStorage.setItem('bellavista_role', role);
            }
            
            
            if (result.data.token) {
                sessionStorage.setItem('bellavista_auth_token', result.data.token);
            }
            
            
            showToast('Login successful! Redirecting...', 'success');
            
            
            setTimeout(() => {
                window.location.href = 'dashboard.html';
            }, 1500);
            
        } else {
            
            showToast(result.message || 'Login failed', 'error');
            loginBtn.classList.remove('loading');
            loginBtn.disabled = false;
        }
        
    } catch (error) {
        console.error('Form submission error:', error);
        showToast('An unexpected error occurred', 'error');
        loginBtn.classList.remove('loading');
        loginBtn.disabled = false;
    }
}




function togglePasswordVisibility() {
    const type = passwordInput.type === 'password' ? 'text' : 'password';
    passwordInput.type = type;
    
    
    const eyeIcon = togglePasswordBtn.querySelector('.eye-icon');
    if (type === 'text') {
        eyeIcon.innerHTML = `
            <path d="M17.94 17.94A10.07 10.07 0 0 1 12 20c-7 0-11-8-11-8a18.45 18.45 0 0 1 5.06-5.94M9.9 4.24A9.12 9.12 0 0 1 12 4c7 0 11 8 11 8a18.5 18.5 0 0 1-2.16 3.19m-6.72-1.07a3 3 0 1 1-4.24-4.24"/>
            <line x1="1" y1="1" x2="23" y2="23"/>
        `;
    } else {
        eyeIcon.innerHTML = `
            <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/>
            <circle cx="12" cy="12" r="3"/>
        `;
    }
}


function toggleDemoCredentials() {
    demoCredentials.classList.toggle('active');
}


function handleForgotPassword(event) {
    event.preventDefault();
    showToast('Password reset link has been sent to your email', 'success');
    
}


function handleInputChange(inputElement, errorElement) {
    inputElement.addEventListener('input', () => {
        if (inputElement.value.trim()) {
            clearError(inputElement, errorElement);
        }
    });
}




function handleKeyboardShortcuts(event) {
    
    if ((event.ctrlKey || event.metaKey) && event.key === 'Enter') {
        event.preventDefault();
        loginForm.dispatchEvent(new Event('submit'));
    }
    
    
    if (event.key === 'Escape') {
        if (document.activeElement !== document.body) {
            document.activeElement.blur();
        }
    }
}




function initParallaxEffect() {
    const particles = document.querySelectorAll('.particle');
    const floatingIcons = document.querySelectorAll('.floating-icon');
    
    document.addEventListener('mousemove', (e) => {
        const mouseX = e.clientX / window.innerWidth;
        const mouseY = e.clientY / window.innerHeight;
        
        particles.forEach((particle, index) => {
            const speed = (index + 1) * 0.05;
            const x = (mouseX - 0.5) * 100 * speed;
            const y = (mouseY - 0.5) * 100 * speed;
            
            particle.style.transform = `translate(${x}px, ${y}px)`;
        });
        
        floatingIcons.forEach((icon, index) => {
            const speed = (index + 1) * 0.03;
            const x = (mouseX - 0.5) * 50 * speed;
            const y = (mouseY - 0.5) * 50 * speed;
            
            icon.style.transform = `translate(${x}px, ${y}px)`;
        });
    });
}


function init3DTiltEffect() {
    const formWrapper = document.querySelector('.form-wrapper');
    if (!formWrapper) return;
    
    formWrapper.addEventListener('mousemove', (e) => {
        const rect = formWrapper.getBoundingClientRect();
        const x = e.clientX - rect.left;
        const y = e.clientY - rect.top;
        
        const centerX = rect.width / 2;
        const centerY = rect.height / 2;
        
        const rotateX = (y - centerY) / 20;
        const rotateY = (centerX - x) / 20;
        
        formWrapper.style.transform = `perspective(1000px) rotateX(${rotateX}deg) rotateY(${rotateY}deg) scale(1.02)`;
    });
    
    formWrapper.addEventListener('mouseleave', () => {
        formWrapper.style.transform = 'perspective(1000px) rotateX(0) rotateY(0) scale(1)';
    });
}


function addRippleEffect(inputWrapper) {
    
    return;
}


function initTypingAnimation() {
    const tagline = document.querySelector('.brand-tagline');
    if (!tagline) return;
    
    const text = tagline.textContent;
    tagline.textContent = '';
    tagline.style.opacity = '1';
    
    let index = 0;
    const typingSpeed = 80;
    
    function type() {
        if (index < text.length) {
            tagline.textContent += text.charAt(index);
            index++;
            setTimeout(type, typingSpeed);
        }
    }
    
    setTimeout(type, 1000);
}


function initScrollReveal() {
    const observerOptions = {
        threshold: 0.1,
        rootMargin: '0px 0px -100px 0px'
    };
    
    const observer = new IntersectionObserver((entries) => {
        entries.forEach(entry => {
            if (entry.isIntersecting) {
                entry.target.style.opacity = '1';
                entry.target.style.transform = 'translateY(0)';
            }
        });
    }, observerOptions);
    
    const elements = document.querySelectorAll('.feature-item, .input-group');
    elements.forEach(el => observer.observe(el));
}


function initButtonEffects() {
    const loginBtn = document.querySelector('.login-btn');
    if (!loginBtn) return;
    
    loginBtn.addEventListener('mouseenter', function(e) {
        const rect = this.getBoundingClientRect();
        
        for (let i = 0; i < 5; i++) {
            const particle = document.createElement('div');
            particle.className = 'btn-particle';
            particle.style.left = Math.random() * rect.width + 'px';
            particle.style.top = rect.height / 2 + 'px';
            this.appendChild(particle);
            
            setTimeout(() => particle.remove(), 1000);
        }
    });
}


function createDynamicSparkles() {
    
    return;
}


function initMagneticButton() {
    const loginBtn = document.querySelector('.login-btn');
    if (!loginBtn) return;
    
    loginBtn.addEventListener('mousemove', (e) => {
        const rect = loginBtn.getBoundingClientRect();
        const x = e.clientX - rect.left - rect.width / 2;
        const y = e.clientY - rect.top - rect.height / 2;
        
        loginBtn.style.transform = `translate(${x * 0.1}px, ${y * 0.1}px)`;
    });
    
    loginBtn.addEventListener('mouseleave', () => {
        loginBtn.style.transform = 'translate(0, 0)';
    });
}


function initFeatureAnimations() {
    const features = document.querySelectorAll('.feature-item');
    
    features.forEach(feature => {
        feature.addEventListener('mouseenter', function() {
            this.style.transform = 'translateX(15px) scale(1.05)';
        });
        
        feature.addEventListener('mouseleave', function() {
            this.style.transform = 'translateX(0) scale(1)';
        });
    });
}


function initLogoInteraction() {
    const logo = document.querySelector('.restaurant-logo');
    if (!logo) return;
    
    logo.addEventListener('mouseenter', () => {
        logo.style.animation = 'logoSpin 1s ease-in-out';
    });
    
    logo.addEventListener('animationend', () => {
        logo.style.animation = 'logoGlow 3s ease-in-out infinite';
    });
}


function createGlowTrail() {
    
    return;
}


function enhanceDemoToggle() {
    
    return;
}




function init() {
    console.log('🍽️ Bella Vista Restaurant - Staff Login Portal');
    console.log('Version 1.0.0 - Enhanced Edition');
    
    
    loadSavedCredentials();
    
    
    loginForm.addEventListener('submit', handleFormSubmit);
    togglePasswordBtn.addEventListener('click', togglePasswordVisibility);
    demoToggle.addEventListener('click', toggleDemoCredentials);
    forgotPasswordLink.addEventListener('click', handleForgotPassword);
    
    
    handleInputChange(usernameInput, usernameError);
    handleInputChange(passwordInput, passwordError);
    
    
    document.addEventListener('keydown', handleKeyboardShortcuts);
    
    
    initParallaxEffect();
    init3DTiltEffect();
    initTypingAnimation();
    initScrollReveal();
    initButtonEffects();
    createDynamicSparkles();
    initMagneticButton();
    initFeatureAnimations();
    initLogoInteraction();
    createGlowTrail();
    enhanceDemoToggle();
    
    
    document.querySelectorAll('.input-wrapper').forEach(wrapper => {
        addRippleEffect(wrapper);
    });
    
    
    setTimeout(() => {
        usernameInput.focus();
    }, 800);
}




if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', init);
} else {
    init();
}

