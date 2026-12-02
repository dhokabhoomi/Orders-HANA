const cds = require('@sap/cds');

module.exports = cds.service.impl(async function () {
    const { Orders } = this.entities;

    this.before('CREATE', Orders, async (req) => {
        const db = await cds.connect.to('db');
        const result = await db.run(`SELECT "ORDER_SEQ".NEXTVAL AS "NEXT_NUM" FROM DUMMY`);
        req.data.orderNumber = result[0].NEXT_NUM;
    });
});
