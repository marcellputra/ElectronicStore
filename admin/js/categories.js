const token = localStorage.getItem("token");

let editId = null;

if (!token) {
    window.location.href = "../index.html";
}

async function loadCategories() {

    try {

        const response = await fetch(`${BASE_URL}/admin/categories`, {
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

        const table = document.getElementById("categoryTable");

        table.innerHTML = "";

        result.data.forEach((category, index) => {

            table.innerHTML += `
                <tr>

                    <td>${index + 1}</td>

                    <td>${category.name}</td>

                    <td>

                        <button
                            class="btn btn-warning btn-sm"
                            onclick="editCategory(${category.id}, '${category.name}')">

                            Edit

                        </button>

                        <button
                            class="btn btn-danger btn-sm"
                            onclick="deleteCategory(${category.id})">

                            Hapus

                        </button>

                    </td>

                </tr>
            `;

        });

    } catch (error) {

        console.error(error);

        alert("Tidak dapat mengambil data kategori.");

    }

}

loadCategories();

const modal = new bootstrap.Modal(
    document.getElementById("categoryModal")
);

document
    .getElementById("btnTambahKategori")
    .addEventListener("click", () => {

        editId = null;

        document.getElementById("categoryName").value = "";

        document.querySelector(".modal-title").innerText =
            "Tambah Kategori";

        modal.show();

    });

    document
        .getElementById("saveCategory")
        .addEventListener("click", () => {

            if (editId) {
                updateCategory();
            } else {
                createCategory();
            }

        });

async function createCategory() {

    const name = document
        .getElementById("categoryName")
        .value
        .trim();

    if (!name) {

        alert("Nama kategori wajib diisi.");

        return;

    }

    const response = await fetch(
        `${BASE_URL}/admin/categories`,
        {

            method: "POST",

            headers: {

                "Content-Type": "application/json",

                "Authorization": `Bearer ${token}`

            },

            body: JSON.stringify({
                name: name
            })

        }
    );

    const result = await response.json();

    if (result.success) {

        modal.hide();

        loadCategories();

        alert("Kategori berhasil ditambahkan.");

    } else {

        alert(result.message);

    }

}

async function updateCategory() {

    const name = document
        .getElementById("categoryName")
        .value
        .trim();

    if (!name) {

        alert("Nama kategori wajib diisi.");

        return;

    }

    const response = await fetch(

        `${BASE_URL}/admin/categories/${editId}`,

        {

            method: "PUT",

            headers: {

                "Content-Type": "application/json",

                "Authorization": `Bearer ${token}`

            },

            body: JSON.stringify({

                name: name

            })

        }

    );

    const result = await response.json();

    if (result.success) {

        modal.hide();

        loadCategories();

        alert("Kategori berhasil diperbarui.");

    } else {

        alert(result.message);

    }

}

function editCategory(id, name) {

    editId = id;

    document.getElementById("categoryName").value = name;

    document.querySelector(".modal-title").innerText =
        "Edit Kategori";

    modal.show();

}

async function deleteCategory(id) {

    const confirmDelete = confirm(
        "Yakin ingin menghapus kategori ini?"
    );

    if (!confirmDelete) {
        return;
    }

    try {

        const response = await fetch(

            `${BASE_URL}/admin/categories/${id}`,

            {

                method: "DELETE",

                headers: {

                    "Authorization": `Bearer ${token}`

                }

            }

        );

        const result = await response.json();

        if (result.success) {

            alert("Kategori berhasil dihapus.");

            loadCategories();

        } else {

            alert(result.message);

        }

    } catch (error) {

        console.error(error);

        alert("Terjadi kesalahan.");

    }

}

document
.getElementById("logoutBtn")
.addEventListener("click", function () {

    localStorage.removeItem("token");

    window.location.href = "../index.html";

});

