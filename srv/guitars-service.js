const cds = require('@sap/cds')
module.exports = class CatalogService extends cds.ApplicationService {
async init() {
// Antes de crear un producto: validar que el precio sea positivo
this.before('CREATE', 'Guitars', req => {
if (req.data.price <= 0) {
req.error(400, 'El precio debe ser mayor a 0');
}
})
// Después de leer productos: marcar los de bajo stock
this.after('READ', 'Guitars', guitars => {
guitars.forEach(p => {
if (p.stock < 30) p.name += ' ■ Bajo stock';
})
})
return super.init()
}
}