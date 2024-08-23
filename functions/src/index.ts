/**
 * Import function triggers from their respective submodules:
 *
 * import {onDocumentWritten} from "firebase-functions/v2/firestore";
 *
 * See a full list of supported triggers at https://firebase.google.com/docs/functions
 */

// import { onSchedule } from "firebase-functions/v2/scheduler";

// Firenase Admin SDK
import * as admin from "firebase-admin";
import { Timestamp } from "firebase-admin/firestore";
import * as logger from "firebase-functions/logger";
// import { getFirestore } from "firebase-admin/firestore";
import { onCall } from "firebase-functions/v2/https";


// Start writing functions
// https://firebase.google.com/docs/functions/typescript
admin.initializeApp();
const rtdb = admin.database();
const firestore = admin.firestore();

export const holdTicket = onCall(async (request) => {
  const uid = request.data.uid as string;
  const eventId = request.data.eventId as string;
  const ticketType = request.data.ticketType as string;
  const milliseconds = request.data.milliseconds as number;
  const eventTitle = request.data.eventTitle as string;
  const imageUrl = request.data.imageUrl as string;
  const price = request.data.price as number;
  const name = request.data.name as string;
  const phone = request.data.phone as string;
  const email = request.data.email as string;

  const validity = Timestamp.fromMillis(milliseconds);

  if (uid === "" || !uid) {
    return { status: "invalid-request", message: "Invalid Request" };
  } else if (eventId === "" || !eventId) {
    return { status: "invalid-request", message: "Invalid Request" };
  } else if (ticketType === "" || !ticketType) {
    return { status: "invalid-request", message: "Invalid Request" };
  } else if (milliseconds === 0 || !milliseconds) {
    return { status: "invalid-request", message: "Invalid Request" };
  } else if (eventTitle === "" || !eventTitle) {
    return { status: "invalid-request", message: "Invalid Request" };
  } else if (imageUrl === "" || !imageUrl) {
    return { status: "invalid-request", message: "Invalid Request" };
  } else if (price === 0 || !price) {
    return { status: "invalid-request", message: "Invalid Request" };
  } else if (name === "" || !name) {
    return { status: "invalid-request", message: "Invalid Request" };
  } else if (phone === "" || !phone) {
    return { status: "invalid-request", message: "Invalid Request" };
  } else if (email === "" || !email) {
    return { status: "invalid-request", message: "Invalid Request" };
  }

  try {
    const ref = rtdb.ref("events/" + eventId + "/tickets");
    const snapshot = await ref.get();
    if (snapshot.exists()) {
      const data = snapshot.val();
      const ticketsLeft = data[ticketType];
      if (ticketsLeft > 0) {

        ref.update({
          [ticketType]: ticketsLeft - 1,
        });

        // ! Generate a random code for the ticket
        const documentReference = await firestore.collection("tickets").add({
          uid: uid,
          eventId: eventId,
          eventTitle: eventTitle,
          validity: validity,
          availed: false,
          imageUrl: imageUrl,
          ticketType: ticketType,
          price: price,
          name: name,
          phone: phone,
          email: email,
          isPaidFor: false,
        });

        const id = documentReference.id;

        return { status: "success", data: { id: id } };
      } else {
        // ! Fail if ticket count is invalid
        return { status: "failed", message: "Tickets unavailable" };
      }
    } else {
      return { status: "failed", message: "Unknown error, please report a problem" };
    }
  } catch (error) {
    logger.error("Error: ", error, " at ", new Date().toLocaleString(), "\nFor: ", uid);
    return { status: "failed", message: "Unknown error, please report a problem" };
  }
});

export const removeHeldTicket = onCall(async (request) => {
  const ticketId = request.data.ticketId as string;
  const uid = request.data.uid as string;

  if (ticketId === "" || !ticketId) {
    return { status: "invalid-request", message: "Invalid Request" };
  } else if (uid === "" || !uid) {
    return { status: "invalid-request", message: "Invalid Request" };
  }

  try {
    const ref = firestore.collection("tickets").doc(ticketId);
    const snapshot = await ref.get();
    if (snapshot.exists) {
      const data = snapshot.data() as FirebaseFirestore.DocumentData;
      if (data.uid === uid && !data.isPaidFor) {
        // * Delete ticket from Firestore
        ref.delete();
        // * Increase ticket number in RTDB
        const ticketType = data.ticketType;
        const eventId = data.eventId;
        const eventRef = rtdb.ref("events/" + eventId + "/tickets");
        const eventSnapshot = await eventRef.get();
        const eventData = eventSnapshot.val();
        const ticketsLeft = eventData[ticketType];
        eventRef.update({
          [ticketType]: ticketsLeft + 1,
        });
        return { status: "success" };
      } else {
        return { status: "invalid-request", message: "Invalid Request" };
      }
    } else {
      return { status: "invalid-request", message: "Invalid Request" };
    }
  } catch (error) {
    logger.error("Error: ", error, " at ", new Date().toLocaleString(), "\nFor: ", uid);
    return { status: "failed", message: "Unknown error, please report a problem" };
  }
});

export const payForTickets = onCall(async (request) => {
  const ticketIds = request.data.ticketIds as string[];
  const uid = request.data.uid as string;
  const amount = request.data.amount as number;
  const paymentId = request.data.paymentId as string;
  const trxId = request.data.trxId as string;
  const phone = request.data.phone as string;

  if (ticketIds.length < 1 || !ticketIds) {
    return { status: "invalid-request", message: "Invalid Request" };
  } else if (uid === "" || !uid) {
    return { status: "invalid-request", message: "Invalid Request" };
  }

  let totalAmount = 0;

  for (let i = 0; i < ticketIds.length; i++) {
    const ticketId = ticketIds[i];
    try {
      const ref = firestore.collection("tickets").doc(ticketId);
      const snapshot = await ref.get();
      if (snapshot.exists) {
        const data = snapshot.data() as FirebaseFirestore.DocumentData;
        if (data.uid === uid && !data.isPaidFor) {
          const code: string = Math.random().toString(36).substring(2, 15) + Math.random().toString(36).substring(2, 15);
          ref.update({
            isPaidFor: true,
            paymentId: paymentId,
            trxId: trxId,
            phone: phone,
            code: code,
          });
          totalAmount += data.price;
        } else {
          return { status: "invalid-request", message: "Invalid Request" };
        }
      } else {
        return { status: "invalid-request", message: "Tickets not booked" };
      }
    } catch (error) {
      logger.error("Error: ", error, " at ", new Date().toLocaleString(), "\nFor: ", uid);
      return { status: "failed", message: "Unknown error, please report a problem" };
    }
  }

  if(totalAmount !== amount){
    // * Reverse the transaction
    for (let i = 0; i < ticketIds.length; i++) {
      const ticketId = ticketIds[i];
      try {
        const ref = firestore.collection("tickets").doc(ticketId);
        const snapshot = await ref.get();
        if (snapshot.exists) {
          const data = snapshot.data() as FirebaseFirestore.DocumentData;
          if (data.uid === uid && data.isPaidFor) {
            ref.update({
              isPaidFor: false,
              paymentId: null,
              trxId: null,
              phone: null,
              code: null,
            });
          }
        }
      } catch (error) {
        logger.error("Error: ", error, " at ", new Date().toLocaleString(), "\nFor: ", uid);
        return { status: "failed", message: "Unknown error, please report a problem" };
      }
    }
    return { status: "failed", message: "Amount mismatch" };
  } else {
    return { status: "success" };
  }
});
