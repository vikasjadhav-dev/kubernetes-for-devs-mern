
const express = require('express')
const app = express()


app.get('/',(req,res)=>{
    res.send('Welcome to the kubernetes!')
})


app.listen(3000,()=>{
    console.log('Server listen on port',3000)
})