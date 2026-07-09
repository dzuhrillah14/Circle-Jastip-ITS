const functions = require("firebase-functions");
const admin = require("firebase-admin");

admin.initializeApp();


exports.newOrderNotification =
functions.firestore
.document("orders/{orderId}")
.onCreate(async (snap, context) => {


  const order = snap.data();


  const jastiperId =
    order.jastiperId;



  const userSnapshot =
    await admin.firestore()
      .collection("users")
      .doc(jastiperId)
      .get();



  if (!userSnapshot.exists) {

    console.log(
      "Jastiper tidak ditemukan"
    );

    return null;

  }



  const userData =
    userSnapshot.data();



  const token =
    userData.fcmToken;



  if (!token) {

    console.log(
      "FCM Token kosong"
    );

    return null;

  }




  const message = {

    notification: {

      title:
      "Pesanan Baru 📦",


      body:
      "Ada customer baru melakukan order jastip",

    },


    token:
    token,


    data: {

      orderId:
      context.params.orderId,

    },

  };



  await admin.messaging()
      .send(message);



  console.log(
    "Notifikasi berhasil dikirim"
  );


  return null;

});