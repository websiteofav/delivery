const express = require('express');

const auth = require("../middlewares/auth")
const Product = require('../models/product')

const productRouter = express.Router();


productRouter.get('/api/products',auth,async (req, res)=> {
try {
   const category = req.query.category;
   const products = await Product.find({
    category
   })
   console.log(category);

  
   res.json(products);
} catch (error) {
    res.status(500).json({error: error.message})
}
})

module.exports = productRouter;