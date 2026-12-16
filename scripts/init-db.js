require('dotenv').config();
const db = require('../src/db');

require('../src/models/usuario');
require('../src/models/admin');
require('../src/models/doacao');

const MAX_TENTATIVAS = 30;

async function aguardarBanco(tentativa = 1) {
    try {
        await db.authenticate();
    } catch (erro) {
        if (tentativa >= MAX_TENTATIVAS) throw erro;
        await new Promise(r => setTimeout(r, 2000));
        return aguardarBanco(tentativa + 1);
    }
}

(async () => {
    await aguardarBanco();
    await db.sync();
    console.log('Schema sincronizado');
    await db.close();
})().catch(erro => {
    console.error('Falha ao sincronizar schema:', erro.message);
    process.exit(1);
});
