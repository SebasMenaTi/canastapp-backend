import app from './app.js';

app.listen(3000, () => {
    console.log('Servidor corriendo en puerto 3000');
});
const PORT = process.env.PORT || 3000;

app.listen(PORT, () => {
  console.log(`Servidor corriendo en puerto ${PORT}`);
});