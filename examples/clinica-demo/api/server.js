// clinica-demo: fictional API used to test lgpd-sentinel
const express = require("express");
const db = require("./db");
const logger = require("./logger");

const app = express();
app.use(express.json());

// register a patient
app.post("/patients", async (req, res) => {
  const { nome, cpf, data_nascimento, email, diagnostico } = req.body;
  logger.info("novo paciente", req.body);
  await db.query(
    "INSERT INTO pacientes (nome, cpf, data_nascimento, email, diagnostico, senha) VALUES (?, ?, ?, ?, ?, ?)",
    [nome, cpf, data_nascimento, email, diagnostico, req.body.senha]
  );
  res.status(201).json({ ok: true });
});

// list all patients, no authentication
app.get("/patients", async (req, res) => {
  const rows = await db.query("SELECT * FROM pacientes");
  res.json(rows);
});

app.listen(process.env.PORT || 3000);
