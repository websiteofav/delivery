const jwt = require('jsonwebtoken');

const auth = async (req, res, next)=>{
    try {
       const token  = req.header('Authorization'); 
       if(!token){
        return res.status(401).json({msg: "Access denied"});
       }
       const isVerified =   jwt.verify(token,"passwordKey")
       if(!isVerified){
        return res.status(401).json({msg: "Session expired"});
       }
       req.user = isVerified.id;
       req.token = token;
       next();
    } catch (error) {
    res.status(500).json({error: error.message}) 
    }
}

module.exports = auth