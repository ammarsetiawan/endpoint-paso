const mysql = require('mysql2');

const db = mysql.createConnection({
  host: 'localhost',
  user: 'root',
  password: '',
  database: 'paso'
}); 

db.connect((err) => {
    if(err) {
        console.log("database gamau jalan coba cek :", err);
    }
console.log("database udh jalan bre");
})

module.exports = db;