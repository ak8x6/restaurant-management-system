
const userRoleEl = document.getElementById('userRole');
const userNameEl = document.getElementById('userName');
const logoutBtn = document.getElementById('logoutBtn');
const viewMenu = document.getElementById('viewMenu');
const welcomeSection = document.getElementById('welcomeSection');
const dataSection = document.getElementById('dataSection');
const viewIcon = document.getElementById('viewIcon');
const viewTitle = document.getElementById('viewTitle');
const refreshBtn = document.getElementById('refreshBtn');
const recordCount = document.getElementById('recordCount');
const loadingIndicator = document.getElementById('loadingIndicator');
const tableContainer = document.getElementById('tableContainer');
const dataTable = document.getElementById('dataTable');
const tableHead = document.getElementById('tableHead');
const tableBody = document.getElementById('tableBody');
const emptyState = document.getElementById('emptyState');
const errorState = document.getElementById('errorState');
const errorMessage = document.getElementById('errorMessage');
const retryBtn = document.getElementById('retryBtn');
const toast = document.getElementById('toast');


const CONFIG = {
    API_BASE_URL: 'http://localhost:3001',
    VIEWS_ENDPOINT: '/api/views',
    VIEW_DATA_ENDPOINT: '/api/view-data',
    TOAST_DURATION: 3000
};


let currentUser = null;
let currentPassword = null;
let currentViews = [];
let currentViewName = null;
let currentViewData = null;




async function initDashboard() {
    
    const authData = getAuthData();
    
    if (!authData) {
        
        window.location.href = 'index.html';
        return;
    }
    
    currentUser = authData.username;
    currentPassword = authData.password;
    
    
    displayUserInfo(authData);
    
    
    await loadUserViews();
}


function getAuthData() {
    const username = sessionStorage.getItem('bellavista_username');
    const password = sessionStorage.getItem('bellavista_password');
    const role = sessionStorage.getItem('bellavista_role');
    
    if (!username || !password) {
        return null;
    }
    
    return { username, password, role };
}


function displayUserInfo(authData) {
    userNameEl.textContent = authData.username;
    userRoleEl.textContent = authData.role || 'User';
}




async function loadUserViews() {
    try {
        const response = await fetch(`${CONFIG.API_BASE_URL}${CONFIG.VIEWS_ENDPOINT}`, {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json'
            },
            body: JSON.stringify({
                username: currentUser,
                password: currentPassword
            })
        });
        
        const data = await response.json();
        
        if (data.success && data.views) {
            currentViews = data.views;
            
            
            if (data.role) {
                userRoleEl.textContent = data.role;
                sessionStorage.setItem('bellavista_role', data.role);
            }
            
            renderViewMenu(data.views);
        } else {
            showToast('Failed to load views: ' + (data.message || 'Unknown error'), 'error');
            viewMenu.innerHTML = '<div class="loading">No views available</div>';
        }
        
    } catch (error) {
        console.error('Error loading views:', error);
        showToast('Network error. Please check your connection.', 'error');
        viewMenu.innerHTML = '<div class="loading">Error loading views</div>';
    }
}


function renderViewMenu(views) {
    viewMenu.innerHTML = '';
    
    views.forEach((view, index) => {
        const viewItem = document.createElement('div');
        viewItem.className = 'view-item';
        viewItem.dataset.viewName = view.name;
        viewItem.dataset.viewTitle = view.title;
        viewItem.dataset.viewIcon = view.icon;
        
        viewItem.innerHTML = `
            <span class="view-item-icon">${view.icon}</span>
            <span class="view-item-title">${view.title}</span>
        `;
        
        viewItem.addEventListener('click', () => handleViewClick(view));
        
        viewMenu.appendChild(viewItem);
    });
}


async function handleViewClick(view) {
    
    document.querySelectorAll('.view-item').forEach(item => {
        item.classList.remove('active');
    });
    event.currentTarget.classList.add('active');
    
    
    welcomeSection.style.display = 'none';
    
    
    dataSection.style.display = 'block';
    
    
    viewIcon.textContent = view.icon;
    viewTitle.textContent = view.title;
    
    
    currentViewName = view.name;
    
    
    await loadViewData(view.name);
}




async function loadViewData(viewName) {
    
    showLoading();
    
    try {
        const response = await fetch(`${CONFIG.API_BASE_URL}${CONFIG.VIEW_DATA_ENDPOINT}`, {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json'
            },
            body: JSON.stringify({
                username: currentUser,
                password: currentPassword,
                viewName: viewName
            })
        });
        
        const data = await response.json();
        
        if (data.success) {
            currentViewData = data;
            displayViewData(data);
        } else {
            showError(data.message || 'Failed to load data');
        }
        
    } catch (error) {
        console.error('Error loading view data:', error);
        showError('Network error. Please check your connection.');
    }
}


function displayViewData(data) {
    hideLoading();
    
    if (!data.data || data.data.length === 0) {
        showEmptyState();
        return;
    }
    
    
    tableContainer.style.display = 'block';
    emptyState.style.display = 'none';
    errorState.style.display = 'none';
    
    
    recordCount.textContent = `${data.rowCount} record${data.rowCount !== 1 ? 's' : ''}`;
    
    
    renderTableHeader(data.columns);
    
    
    renderTableBody(data.data, data.columns);
}


function renderTableHeader(columns) {
    tableHead.innerHTML = '';
    
    const headerRow = document.createElement('tr');
    
    columns.forEach(column => {
        const th = document.createElement('th');
        th.textContent = formatColumnName(column.name);
        headerRow.appendChild(th);
    });
    
    tableHead.appendChild(headerRow);
}


function renderTableBody(rows, columns) {
    tableBody.innerHTML = '';
    
    rows.forEach(row => {
        const tr = document.createElement('tr');
        
        columns.forEach(column => {
            const td = document.createElement('td');
            td.textContent = formatCellValue(row[column.name]);
            tr.appendChild(td);
        });
        
        tableBody.appendChild(tr);
    });
}


function formatColumnName(name) {
    return name
        .replace(/_/g, ' ')
        .split(' ')
        .map(word => word.charAt(0).toUpperCase() + word.slice(1).toLowerCase())
        .join(' ');
}


function formatCellValue(value) {
    if (value === null || value === undefined) {
        return '-';
    }
    
    
    if (value instanceof Date) {
        return value.toLocaleString();
    }
    
    
    if (typeof value === 'number' && !Number.isInteger(value)) {
        return value.toFixed(2);
    }
    
    return String(value);
}




function showLoading() {
    loadingIndicator.style.display = 'flex';
    tableContainer.style.display = 'none';
    emptyState.style.display = 'none';
    errorState.style.display = 'none';
}


function hideLoading() {
    loadingIndicator.style.display = 'none';
}


function showEmptyState() {
    hideLoading();
    tableContainer.style.display = 'none';
    emptyState.style.display = 'flex';
    errorState.style.display = 'none';
    recordCount.textContent = '0 records';
}


function showError(message) {
    hideLoading();
    tableContainer.style.display = 'none';
    emptyState.style.display = 'none';
    errorState.style.display = 'flex';
    errorMessage.textContent = message;
}


function showToast(message, type = 'info') {
    const toastMessage = toast.querySelector('.toast-message');
    toastMessage.textContent = message;
    
    
    toast.classList.remove('success', 'error', 'warning', 'info');
    
    
    toast.classList.add(type);
    
    
    toast.classList.add('show');
    
    
    setTimeout(() => {
        toast.classList.remove('show');
    }, CONFIG.TOAST_DURATION);
}




refreshBtn.addEventListener('click', async () => {
    if (currentViewName) {
        await loadViewData(currentViewName);
        showToast('Data refreshed', 'success');
    }
});


retryBtn.addEventListener('click', async () => {
    if (currentViewName) {
        await loadViewData(currentViewName);
    }
});


logoutBtn.addEventListener('click', () => {
    
    sessionStorage.clear();
    
    
    showToast('Logged out successfully', 'success');
    
    
    setTimeout(() => {
        window.location.href = 'index.html';
    }, 1000);
});


window.addEventListener('DOMContentLoaded', initDashboard);
