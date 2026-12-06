const express = require('express');
const app = express();
const db = require("./db.js");


app.use(express.json());
app.listen(3000,()=>{
    console.log("server jalan bre di localhost:3000");
})
app.get("/",(req,res)=>{
    res.send("<img src='https://i.pinimg.com/1200x/e5/2b/d8/e52bd8a80f56a746215bd78044c062f5.jpg' style='display: flex; width:300px; justify-content: center; max-width:800v'/>");
    // res.send("<h1 style='color: blue; display: flex; justify-content: center; align-items: center;margin:0px;min-height: 100vh;'>aman server jalan bre<h1/>");
})




app.get("/daftar_lomba",(req,res)=>{
    const sql ="SELECT * FROM lomba_terdaftar"; 


    db.query(sql, (err,data)=>{
        if(err){
            return res.status(500).json({ error: err.message });
        }
        res.json(data);
    })
})


app.get("/request_lomba",(req,res)=>{
    const sql ="SELECT * FROM request_lomba"; 


    db.query(sql, (err,data)=>{
        if(err){
            return res.status(500).json({ error: err.message });
        }
        res.json(data);
    })
})


app.post("/request_lomba",(req,res)=>{
    const { link_info_lomba, nama_requester, Nama_lomba, Penyelenggara, Kategori_lomba, } = req.body;
    const sql = "INSERT INTO request_lomba (link_info_lomba, nama_requester,Nama_lomba, Penyelenggara, Kategori_lomba) VALUES (?, ?, ?, ?, ?)";
    const values = [link_info_lomba, nama_requester, Nama_lomba,Penyelenggara,Kategori_lomba,];


    db.query(sql, values, (err, result) => {
        if(err){
            return res.status(500).json({ error: err.message });
        }
        res.status(201).json({ message: "Lomba berhasil ditambahkan", data: result });
    });
})


app.put('/request_lomba/:id', (req, res) => {
    const { id } = req.params;
    const { link_info_lomba, nama_requester, Nama_lomba,Penyelenggara,Kategori_lomba } = req.body;
    const values = [link_info_lomba, nama_requester, Nama_lomba,Penyelenggara,Kategori_lomba, id];


    const sql = `
        UPDATE request_lomba
        SET link_info_lomba = ?, nama_requester = ?, Nama_lomba = ?, Penyelenggara = ?, Kategori_lomba = ?
        WHERE id = ?
    `;




    db.query(sql, values, (err, result) => {
        if (err) {
            return res.status(500).json({
                message: 'Gagal mengubah data'
            });
        }
        res.json({
            message: 'Data siswa berhasil diubah'
        });
    });
});


app.delete('/request_lomba/:id', (req, res) => {
    const { id } = req.params;
    const sql = 'DELETE FROM request_lomba WHERE id = ?';
    
    db.query(sql, [id], (err, result) => {
        if (err) {
            return res.status(500).json({message: 'Gagal menghapus data'});
        }
        res.json({message: 'Data siswa berhasil dihapus'});
       })
    });


    // GET by ID untuk tabel lomba_terdaftar
app.get("/daftar_lomba/:id", (req, res) => {
    const { id } = req.params;
    const sql = "SELECT * FROM lomba_terdaftar WHERE id = ?";


    db.query(sql, [id], (err, data) => {
        if (err) {
            return res.status(500).json({ error: err.message });
        }
        if (data.length === 0) {
            return res.status(404).json({ message: "Data lomba tidak ditemukan" });
        }
        res.json(data[0]);
    });
});


// GET by ID untuk tabel request_lomba
app.get("/request_lomba/:id", (req, res) => {
    const { id } = req.params;
    const sql = "SELECT * FROM request_lomba WHERE id = ?";


    db.query(sql, [id], (err, data) => {
        if (err) {
            return res.status(500).json({ error: err.message });
        }
        if (data.length === 0) {
            return res.status(404).json({ message: "Request lomba tidak ditemukan" });
        }
        res.json(data[0]);
    });
});