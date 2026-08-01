const token = localStorage.getItem("token");

if (!token) {
    window.location.href = "index.html";
}

async function loadDashboard() {

    try {

        const response = await fetch(`${BASE_URL}/admin/dashboard`, {
            headers: {
                Authorization: `Bearer ${token}`
            }
        });

        const result = await response.json();

        if (!result.success) {
            alert(result.message);
            return;
        }

        document.getElementById("totalUsers").textContent =
            result.data.total_users;

        document.getElementById("totalCategories").textContent =
            result.data.total_categories;

        document.getElementById("totalProducts").textContent =
            result.data.total_products;

        document.getElementById("totalOrders").textContent =
            result.data.total_orders;

        document.getElementById("totalIncome").textContent =
            "Rp " + result.data.total_income.toLocaleString("id-ID");

    } catch (err) {

        console.log(err);

    }

}

loadDashboard();

// Logout
const logoutBtn = document.getElementById("logoutBtn");

logoutBtn.addEventListener("click", function (e) {

    e.preventDefault();

    if (confirm("Apakah Anda yakin ingin logout?")) {

        localStorage.removeItem("token");

        window.location.href = "index.html";

    }

});