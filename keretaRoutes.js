const express = require('express');
const router = express.Router();
const keretaController = require('../controllers/keretaController');

router.get('/', keretaController.getAllKereta);
router.get('/:id', keretaController.getKeretaById);
router.post('/', keretaController.createKereta);
router.put('/:id', keretaController.updateKereta);
router.delete('/:id', keretaController.deleteKereta);

module.exports = router;
