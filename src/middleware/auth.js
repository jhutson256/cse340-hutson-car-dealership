const requireLogin = (req, res, next) => {
    if (req.session && req.session.user) {
        // User is authenticated - set UI state and continue
        res.locals.isLoggedIn = true;
        next();
    } else {
        res.redirect('/login');
    }
};

const requireRole = (roleName) => {
    return (req, res, next) => {
        if (!req.session || !req.session.user) {
            req.flash('error', 'You must be logged in to access this page.');
            return res.redirect('/login');
        }

        if (req.session.user.roleName !== roleName) {
            req.flash('error', 'You do not have permission to access this page.');
            return res.redirect('/');
        }

        next();
    };
};

const requireEmployee = (req, res, next) => {
    if (!req.session || !req.session.user) {
        req.flash('error', 'You must be logged in.');
        return res.redirect('/login');
    }

    const role = req.session.user.roleName;

    if (role !== 'employee' && role !== 'admin') {
        req.flash('error', 'You do not have permission to access this page.');
        return res.redirect('/');
    }

    next();
};

export { requireLogin, requireRole, requireEmployee };