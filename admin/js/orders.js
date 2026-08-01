const token = localStorage.getItem("token");

if (!token) {
    window.location.href = "../index.html";
}

const modal = new bootstrap.Modal(
    document.getElementById("orderModal")
);

let currentOrderId = null;

async function loadOrders() {

    try {

        const response = await fetch(`${BASE_URL}/admin/orders`, {

            method: "GET",

            headers: {
                "Authorization": `Bearer ${token}`
            }

        });

        const result = await response.json();

        if (!result.success) {

            alert(result.message);
            return;

        }

        const table = document.getElementById("orderTable");

        table.innerHTML = "";

        result.data.forEach((order, index) => {

            table.innerHTML += `

                <tr>

                    <td>${index + 1}</td>

                    <td>${order.invoice}</td>

                    <td>${order.customer}</td>

                    <td>${order.created_at ?? "-"}</td>

                    <td>
                        Rp ${Number(order.total).toLocaleString("id-ID")}
                    </td>

                    <td>

                        <span class="badge bg-secondary">
                            ${order.status}
                        </span>

                    </td>

                    <td>

                        <button
                            class="btn btn-info btn-sm"
                            onclick="detailOrder(${order.id})">

                            Detail

                        </button>

                    </td>

                </tr>

            `;

        });

    } catch (error) {

        console.log(error);

        alert("Gagal mengambil data order.");

    }

}

loadOrders();

async function detailOrder(id) {

    currentOrderId = id;

    try {

        const response = await fetch(
            `${BASE_URL}/admin/orders/${id}`,
            {
                headers: {
                    "Authorization": `Bearer ${token}`
                }
            }
        );

        const result = await response.json();

        if (!result.success) {
            alert(result.message);
            return;
        }

        const order = result.data;

        document.getElementById("invoice").value = order.invoice;

        document.getElementById("customer").value = order.customer;

        document.getElementById("createdAt").value =
            order.created_at ?? "-";

        document.getElementById("total").value =
            "Rp " + Number(order.total).toLocaleString("id-ID");

        document.getElementById("status").value =
            order.status;

        const table =
            document.getElementById("orderItemTable");

        table.innerHTML = "";

        order.items.forEach(item => {

            table.innerHTML += `

                <tr>

                    <td>${item.product_name}</td>

                    <td>${item.quantity}</td>

                    <td>
                        Rp ${Number(item.price).toLocaleString("id-ID")}
                    </td>

                    <td>
                        Rp ${Number(item.subtotal).toLocaleString("id-ID")}
                    </td>

                </tr>

            `;

        });

        modal.show();

    } catch (error) {

        console.log(error);

        alert("Gagal mengambil detail order.");

    }

}

document
    .getElementById("saveStatus")
    .addEventListener("click", updateStatus);

async function updateStatus() {

    const status =
        document.getElementById("status").value;

    try {

        const response = await fetch(

            `${BASE_URL}/admin/orders/${currentOrderId}/status`,

            {

                method: "PUT",

                headers: {

                    "Content-Type": "application/json",

                    "Authorization": `Bearer ${token}`

                },

                body: JSON.stringify({

                    status: status

                })

            }

        );

        const result = await response.json();

        if (!result.success) {

            alert(result.message);

            return;

        }

        alert("Status order berhasil diperbarui.");

        modal.hide();

        loadOrders();

    } catch (error) {

        console.log(error);

        alert("Gagal memperbarui status.");

    }

}

document
.getElementById("logoutBtn")
.addEventListener("click", function () {

    localStorage.removeItem("token");

    window.location.href = "../index.html";

});