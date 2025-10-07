const { Pool } = require('pg');
require('dotenv').config();

const pool = new Pool({
  connectionString: process.env.DATABASE_URL,
  ssl: {
    rejectUnauthorized: false
  }
});

// Función para probar la conexión
const testConnection = async () => {
  try {
    const client = await pool.connect();
    console.log('✅ Conexión exitosa a la base de datos Neon');
    client.release();
  } catch (err) {
    console.error('❌ Error conectando a la base de datos:', err.message);
  }
};

module.exports = { pool, testConnection };