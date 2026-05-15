function previewImage(event){

    let preview =
    document.getElementById(
    "preview");

    preview.src =
    URL.createObjectURL(
    event.target.files[0]);
}

function confirmHapus(){

    return confirm(
    "Yakin ingin menghapus buku?");
}