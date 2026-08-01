const token = localStorage.getItem("token");

if (!token) {
    window.location.href = "../index.html";
}

const modal = new bootstrap.Modal(
    document.getElementById("productModal")
);

// ======================
// LOAD PRODUCT
// ======================

async function loadProducts() {

    try {

        const response = await fetch(
            `${BASE_URL}/admin/products`,
            {
                method: "GET",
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

        const table = document.getElementById("productTable");

        table.innerHTML = "";

        result.data.forEach((product, index) => {

            table.innerHTML += `
                <tr>

                    <td>${index + 1}</td>

                    <td>

                        <img
                            src="http://127.0.0.1:5000/uploads/products/${product.image}"
                            width="70"
                            class="img-thumbnail">

                    </td>

                    <td>${product.name}</td>

                    <td>
                        ${product.description.length > 50
                            ? product.description.substring(0, 50) + "..."
                            : product.description}
                    </td>

                    <td>${product.category_name}</td>

                    <td>
                        Rp ${Number(product.price).toLocaleString("id-ID")}
                    </td>

                    <td>${product.stock}</td>

                    <td>

                        <button
                            class="btn btn-warning btn-sm"
                            onclick="editProduct(${product.id})">

                            Edit

                        </button>

                        <button
                            class="btn btn-danger btn-sm"
                            onclick="deleteProduct(${product.id})">

                            Hapus

                        </button>

                    </td>

                </tr>
            `;

        });

    } catch (error) {

        console.log(error);

        alert("Gagal mengambil data produk.");

    }

}

loadProducts();


// ======================
// TOMBOL TAMBAH PRODUK
// ======================

document
    .getElementById("btnTambahProduk")
    .addEventListener("click", () => {

        document.getElementById("modalTitle").innerHTML =
            "Tambah Produk";

        document.getElementById("productForm").reset();

        document.getElementById("productId").value = "";

        loadCategoryOption();

        modal.show();

    });


// ======================
// LOAD CATEGORY
// ======================

async function loadCategoryOption() {

    const response = await fetch(
        `${BASE_URL}/admin/categories`,
        {
            headers: {
                "Authorization": `Bearer ${token}`
            }
        }
    );

    const result = await response.json();

    const select = document.getElementById("category");

    select.innerHTML = "";

    result.data.forEach(category => {

        select.innerHTML += `

            <option value="${category.id}">
                ${category.name}
            </option>

        `;

    });

}

async function editProduct(id) {

    const response = await fetch(
        `${BASE_URL}/admin/products`,
        {
            headers: {
                "Authorization": `Bearer ${token}`
            }
        }
    );

    const result = await response.json();

    const product = result.data.find(p => p.id == id);

    if (!product) {
        alert("Produk tidak ditemukan.");
        return;
    }

    await loadCategoryOption();

    document.getElementById("modalTitle").innerHTML =
        "Edit Produk";

    document.getElementById("productId").value =
        product.id;

    document.getElementById("name").value =
        product.name;

    document.getElementById("category").value =
        product.category_id;

    document.getElementById("description").value =
        product.description;

    document.getElementById("price").value =
        product.price;

    document.getElementById("stock").value =
        product.stock;

    modal.show();

}

async function saveProduct() {

    const id = document.getElementById("productId").value;

    if (id == "") {

        createProduct();

    } else {

        updateProduct(id);

    }

}


async function updateProduct(id) {

    const formData = new FormData();

    formData.append(
        "category_id",
        document.getElementById("category").value
    );

    formData.append(
        "name",
        document.getElementById("name").value
    );

    formData.append(
        "description",
        document.getElementById("description").value
    );

    formData.append(
        "price",
        document.getElementById("price").value
    );

    formData.append(
        "stock",
        document.getElementById("stock").value
    );

    const image =
        document.getElementById("image").files[0];

    if (image) {
        formData.append("image", image);
    }

    const response = await fetch(
        `${BASE_URL}/admin/products/${id}`,
        {
            method: "PUT",
            headers: {
                "Authorization": `Bearer ${token}`
            },
            body: formData
        }
    );

    const result = await response.json();

    if (result.success) {

        modal.hide();

        loadProducts();

        alert("Produk berhasil diupdate.");

    } else {

        alert(result.message);

    }

}


// ======================
// SIMPAN PRODUK
// ======================

document
    .getElementById("saveProduct")
    .addEventListener("click", saveProduct);


async function createProduct() {

    const formData = new FormData();

    formData.append(
        "category_id",
        document.getElementById("category").value
    );

    formData.append(
        "name",
        document.getElementById("name").value
    );

    formData.append(
        "description",
        document.getElementById("description").value
    );

    formData.append(
        "price",
        document.getElementById("price").value
    );

    formData.append(
        "stock",
        document.getElementById("stock").value
    );

    const image =
        document.getElementById("image").files[0];

    if (image) {

        formData.append(
            "image",
            image
        );

    }

    try {

        const response = await fetch(
            `${BASE_URL}/admin/products`,
            {

                method: "POST",

                headers: {
                    "Authorization": `Bearer ${token}`
                },

                body: formData

            }
        );

        const result = await response.json();

        if (result.success) {

            alert("Produk berhasil ditambahkan.");

            modal.hide();

            loadProducts();

        } else {

            alert(result.message);

        }

    } catch (error) {

        console.log(error);

        alert("Gagal menyimpan produk.");

    }

}

async function deleteProduct(id) {

    const konfirmasi = confirm(
        "Yakin ingin menghapus produk ini?"
    );

    if (!konfirmasi) {
        return;
    }

    try {

        const response = await fetch(
            `${BASE_URL}/admin/products/${id}`,
            {
                method: "DELETE",
                headers: {
                    "Authorization": `Bearer ${token}`
                }
            }
        );

        const result = await response.json();

        if (result.success) {

            alert(result.message);

            loadProducts();

        } else {

            alert(result.message);

        }

    } catch (error) {

        console.log(error);

        alert("Gagal menghapus produk.");

    }

}

document
.getElementById("logoutBtn")
.addEventListener("click", function () {

    localStorage.removeItem("token");

    window.location.href = "../index.html";

});

// ======================
// EDIT PRODUK
// (Tahap berikutnya)
// ======================

// function editProduct(id) {

//     alert("Fitur Edit akan kita buat pada tahap berikutnya.");

// }


// ======================
// DELETE PRODUK
// (Tahap berikutnya)
// ======================

// function deleteProduct(id) {

//     alert("Fitur Delete akan kita buat pada tahap berikutnya.");

// }