const token = localStorage.getItem("token");

if (!token) {
    window.location.href = "../index.html";
}

const modal = new bootstrap.Modal(
    document.getElementById("paymentModal")
);

let currentPaymentId = null;

async function loadPayments() {

    try {

        const response = await fetch(`${BASE_URL}/admin/payments`, {

            headers: {
                Authorization: `Bearer ${token}`
            }

        });

        const result = await response.json();

        const table = document.getElementById("paymentTable");

        table.innerHTML = "";

        result.data.forEach((payment, index) => {

            table.innerHTML += `
                <tr>

                    <td>${index + 1}</td>

                    <td>${payment.invoice}</td>

                    <td>${payment.customer}</td>

                    <td>${payment.payment_method}</td>

                    <td>${payment.payment_date ?? "-"}</td>

                    <td>${payment.status}</td>

                    <td>

                        <button
                            class="btn btn-info btn-sm"
                            onclick="detailPayment(${payment.id})">

                            Detail

                        </button>

                    </td>

                </tr>
            `;

        });

    } catch (error) {

        console.log(error);

        alert("Gagal mengambil data pembayaran.");

    }

}

loadPayments();

async function detailPayment(id) {

    currentPaymentId = id;

    const response = await fetch(
        `${BASE_URL}/admin/payments/${id}`,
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

    const payment = result.data;

    document.getElementById("invoice").value =
        payment.invoice;

    document.getElementById("customer").value =
        payment.customer;

    document.getElementById("paymentMethod").value =
        payment.payment_method;

    document.getElementById("paymentDate").value =
        payment.payment_date ?? "-";

    document.getElementById("status").value =
        payment.status;

    document.getElementById("proofImage").src =
        `http://127.0.0.1:5000/uploads/payments/${payment.proof_image}`;

    modal.show();

}

document
    .getElementById("savePaymentStatus")
    .addEventListener("click", updatePaymentStatus);

async function updatePaymentStatus() {

    const status =
        document.getElementById("status").value;

    const response = await fetch(
        `${BASE_URL}/admin/payments/${currentPaymentId}/status`,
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

    if(result.success){

        alert(result.message);

        modal.hide();

        loadPayments();

    }else{

        alert(result.message);

    }

}

document
.getElementById("logoutBtn")
.addEventListener("click", function () {

    localStorage.removeItem("token");

    window.location.href = "../index.html";

});