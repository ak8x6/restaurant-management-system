const express = require('express');
const bodyParser = require('body-parser');
const oracledb = require('oracledb');
const cors = require('cors');

const app = express();
const PORT = 3001;


app.use(cors());
app.use(bodyParser.json());


const connectString = 'localhost:1521/XE';


app.post('/login', async (req, res) => {
    const { username, password } = req.body;
    
    console.log('Login attempt with Oracle user:', { username });

    let connection;

    try {

        connection = await oracledb.getConnection({
            user: username,
            password: password,
            connectString: connectString
        });
        

        const result = await connection.execute(
            `SELECT USER as username, 
                    SYS_CONTEXT('USERENV', 'SESSION_USER') as session_user
             FROM DUAL`,
            [],
            { outFormat: oracledb.OUT_FORMAT_OBJECT }
        );

        const userInfo = result.rows[0];
        
        res.json({
            success: true,
            message: 'Login successful!',
            user: {
                username: userInfo.USERNAME,
                sessionUser: userInfo.SESSION_USER
            }
        });

    } catch (err) {
        console.error('Oracle authentication error:', err.message);
        

        res.status(401).json({
            success: false,
            message: 'Invalid username or password'
        });
    } finally {

        if (connection) {
            try {
                await connection.close();
            } catch (err) {
                console.error('Error closing connection:', err);
            }
        }
    }
});


app.get('/health', (req, res) => {
    res.json({ status: 'Server is running', port: PORT });
});


const ROLE_VIEWS = {
    'bella_waiter1': {
        role: 'Waiter',
        views: [
            { name: 'WAITER_ACTIVE_ORDERS', title: 'Active Orders', icon: '📋' },
            { name: 'WAITER_MENU_VIEW', title: 'Menu Items', icon: '🍽️' },
            { name: 'WAITER_CUSTOMER_INFO', title: 'Customer Information', icon: '👥' },
            { name: 'WAITER_TABLE_STATUS', title: 'Table Status', icon: '🪑' }
        ]
    },
    'bella_host': {
        role: 'Host',
        views: [
            { name: 'HOST_RESERVATION_VIEW', title: 'Reservations', icon: '📅' },
            { name: 'HOST_TABLE_MANAGEMENT', title: 'Table Management', icon: '🪑' },
            { name: 'HOST_CUSTOMER_LIST', title: 'Customer List', icon: '👥' }
        ]
    },
    'bella_chef': {
        role: 'Chef',
        views: [
            { name: 'CHEF_ORDER_QUEUE', title: 'Order Queue', icon: '👨‍🍳' },
            { name: 'CHEF_INGREDIENT_STOCK', title: 'Ingredient Stock', icon: '📦' },
            { name: 'CHEF_MENU_ITEMS', title: 'Menu Items', icon: '🍽️' },
            { name: 'CHEF_RECIPE_INFO', title: 'Recipe Information', icon: '📖' }
        ]
    },
    'bella_manager': {
        role: 'Manager',
        views: [
            { name: 'MANAGER_DAILY_SALES', title: 'Daily Sales', icon: '💰' },
            { name: 'MANAGER_MENU_PERFORMANCE', title: 'Menu Performance', icon: '📊' },
            { name: 'MANAGER_CUSTOMER_INSIGHTS', title: 'Customer Insights', icon: '👥' },
            { name: 'MANAGER_INVENTORY_OVERVIEW', title: 'Inventory Overview', icon: '📦' },
            { name: 'MANAGER_EMPLOYEE_PERFORMANCE', title: 'Employee Performance', icon: '⭐' }
        ]
    },
    'bella_dbadmin': {
        role: 'Admin',
        views: [
            { name: 'ADMIN_SYSTEM_OVERVIEW', title: 'System Overview', icon: '🔧' }
        ]
    }
};


app.post('/api/views', async (req, res) => {
    const { username, password } = req.body;
    
    if (!username || !password) {
        return res.status(400).json({
            success: false,
            message: 'Username and password required'
        });
    }

    const usernameLower = username.toLowerCase();
    const userViews = ROLE_VIEWS[usernameLower];

    if (!userViews) {
        return res.status(403).json({
            success: false,
            message: 'No views available for this user'
        });
    }

    res.json({
        success: true,
        role: userViews.role,
        views: userViews.views
    });
});


app.post('/api/view-data', async (req, res) => {
    const { username, password, viewName } = req.body;
    
    if (!username || !password || !viewName) {
        return res.status(400).json({
            success: false,
            message: 'Username, password, and viewName required'
        });
    }

    let connection;

    try {

        connection = await oracledb.getConnection({
            user: username,
            password: password,
            connectString: connectString
        });


        const usernameLower = username.toLowerCase();
        const userViews = ROLE_VIEWS[usernameLower];
        
        if (!userViews) {
            return res.status(403).json({
                success: false,
                message: 'Access denied'
            });
        }

        const hasAccess = userViews.views.some(v => v.name === viewName);
        if (!hasAccess) {
            return res.status(403).json({
                success: false,
                message: 'You do not have access to this view'
            });
        }


        const result = await connection.execute(
            `SELECT * FROM REST.${viewName}`,
            [],
            { outFormat: oracledb.OUT_FORMAT_OBJECT, maxRows: 1000 }
        );


        const columns = result.metaData.map(col => ({
            name: col.name,
            type: col.dbTypeName
        }));

        res.json({
            success: true,
            viewName: viewName,
            columns: columns,
            data: result.rows,
            rowCount: result.rows.length
        });

    } catch (err) {
        console.error('Error fetching view data:', err.message);
        res.status(500).json({
            success: false,
            message: 'Error fetching data: ' + err.message
        });
    } finally {
        if (connection) {
            try {
                await connection.close();
            } catch (err) {
                console.error('Error closing connection:', err);
            }
        }
    }
});


app.listen(PORT, () => {
    console.log(`🚀 Bella Vista Login Server running on http://localhost:${PORT}`);
    console.log(`📊 Oracle Database: ${connectString}`);
    console.log(`🔐 Using Oracle User Authentication (Direct DB User Login)`);
});
