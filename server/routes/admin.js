const express = require('express');
const adminRouter = express.Router();
const admin = require("../middlewares/admin")
const {Product} = require('../models/product')
const Order = require('../models/order');


adminRouter.post('/admin/add-product',admin,async (req, res)=> {
try {
   const {name, description,quantity,images, price, category} = req.body;
   let product = new Product({
    name,
    description,
    quantity,
    images,
    price,
    category
   })
   
   product = await product.save();
   res.json(product);
} catch (error) {
    res.status(500).json({error: error.message})
}
})

adminRouter.get('/admin/get-product',admin,async (req, res)=> {
    try {
       const products = await Product.find();
       res.json(products);
    } catch (error) {
        res.status(500).json({error: error.message})
    }
    })

adminRouter.post('/admin/delete-product',admin,async (req, res)=> {
      try {
    const  {id}  = req.body;
   let products =  await Product.findByIdAndDelete(id);
    res.json(products);
} catch (error) {
            res.status(500).json({error: error.message})
   } 
 })

 adminRouter.get('/admin/get-orders',admin,async (req, res)=> {
    try {
 let orders =  await Order.find();
  res.json(orders);
} catch (error) {
          res.status(500).json({error: error.message})
 } 
})

adminRouter.post('/admin/change-order-status',admin,async (req, res)=> {
    try {
    const  {id}  = req.body;
    let order =  await Order.findById(id);
    order.status +=1
    await order.save();
    res.json(order);
} catch (error) {
    es.status(500).json({error: error.message})
 } 
})
    
adminRouter.get('/admin/analytics',admin,async (req, res)=> {
    try {
        console.log("Hello");
 
    const orders   =await Order.find({});

    let totalEarnings = 0;
    for (let i=0; i<orders.length; i++) {
      totalEarnings += orders[i].totalPrice;
    }
    let mobiles =  await fetchCategoryWiseProduct('Mobiles');
    let essentials =  await fetchCategoryWiseProduct('Essentials');
    let appliances =  await fetchCategoryWiseProduct('Appliances');
    let books =  await fetchCategoryWiseProduct('Books');
    let fashion =  await fetchCategoryWiseProduct('Fashion');
    let earnings = {
        totalEarnings,
        mobiles,
        essentials,
        appliances,
        books,
        fashion,
    } 
    res.json(earnings);
} catch (error) {
    es.status(500).json({error: error.message})
 } 
})

const fetchCategoryWiseProduct = async (category)=>{
   let categoryOrders = await Order.find({
   'products.product.category': category,
   })
   console.log(categoryOrders);
    let earnings = 0;
    for (let i=0; i<categoryOrders.length; i++) {
        earnings += categoryOrders[i].totalPrice;
    }
   return earnings;
}
module.exports = adminRouter;