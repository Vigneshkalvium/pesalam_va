const express = require('express');
const { accessChat, fetchChats, verifySecretCode } = require('../controllers/chatController');
const { protect } = require('../middleware/authMiddleware');

const router = express.Router();

router.route('/').post(protect, accessChat);
router.route('/').get(protect, fetchChats);
router.route('/verify').post(protect, verifySecretCode);

module.exports = router;
