class ChatbotMessagesController < ApplicationController
  RESPONSES = {
    book: {
      bgh: "मिस्त्री बुक करै के बहुत आसान तरीका है: होम पेज या Services मा जाइकै आपन काम चुना (जइसे Plumber या Electrician), फिर 'Book Now' दबावा, पता अउर तारीख भरा। पास के मिस्त्री दाम भेजहीं, जेकर पसंद आवै ओका Hire कइ ल्या!",
      hi: "मिस्त्री बुक करने के लिए Services या Find Mistri पर जाएँ, 'Book Now' चुनें, अपना पता, काम का विवरण और तारीख भरें। आस-पास के मिस्त्री आपको कोटेशन भेजेंगे और आप जिसे चाहें चुन सकते हैं।",
      en: "To book a mistri, go to Services or Find Mistri, click 'Book Now', describe your work with your address and preferred date, and compare quotes from local mistris before hiring."
    },
    payment: {
      bgh: "MistriApp मा कोनो एडवांस पइसा नाहीं देय का रहत! जब काम पूरा होइ जाई अउर आप संतुष्ट होइ जाब, तब सीधा मिस्त्री का नकद या UPI से पइसा देय का है।",
      hi: "MistriApp पर कोई एडवांस भुगतान नहीं करना होता है। काम पूरा होने और संतुष्ट होने के बाद आप सीधे मिस्त्री को नकद या UPI से भुगतान कर सकते हैं।",
      en: "There is no advance payment through the app. Once your work is completed to your satisfaction, pay the agreed amount directly to the mistri."
    },
    cancel: {
      bgh: "अगर काम सुरू नाहीं भवा तौ 'My Bookings' मा जाइकै आपन बुकिंग खोला अउर 'Cancel Booking' बटन दबावा। बुकिंग तुरंत रद्द होइ जाई।",
      hi: "यदि काम शुरू नहीं हुआ है, तो 'My Bookings' में जाकर अपनी बुकिंग खोलें और 'Cancel Booking' पर क्लिक करें।",
      en: "Open 'My Bookings', select the booking you want to cancel, and click 'Cancel Booking' before work starts."
    },
    mistri_join: {
      bgh: "मिस्त्री बनै के खातिर ऊपर 'Sign In' या नीचे 'Register as Provider' मा जावा, 'Mistri' चुना, आपन काम (जइसे प्लंबर, पेंटर) अउर मोबाइल नंबर भरा। खाता बनत ही काम मिलै लागी!",
      hi: "मिस्त्री के रूप में जुड़ने के लिए 'Sign Up' पेज पर 'Mistri' विकल्प चुनें, अपना व्यवसाय और विवरण भरें। खाता बनते ही आप ग्राहकों के काम पर कोटेशन भेज सकते हैं।",
      en: "Click 'Register as Provider' (or Sign Up → Mistri), select your trade category, fill in your details, and start sending quotes on open customer jobs."
    },
    phone: {
      bgh: "मिस्त्री से बात करै के खातिर बुकिंग पेज के अंदर चैट सुविधा है। जइसे ही आप कोनो मिस्त्री का Hire करब, ओकर नंबर अउर पूरा विवरण बुकिंग मा दिखै लागी।",
      hi: "आप बुकिंग के भीतर सीधे चैट कर सकते हैं। जैसे ही आप किसी मिस्त्री को Hire करते हैं, उनका संपर्क विवरण आपकी बुकिंग में दिखाई देता है।",
      en: "You can chat with mistris directly inside your booking page. Once you hire a mistri, their contact details appear on your booking."
    },
    fallback: {
      bgh: "हम MistriApp सहायक हईं! आप बुकिंग, दाम-पइसा, बुकिंग रद्द करै या मिस्त्री बनै के बारे मा पूछ सकत हईं। ज्यादा जानकारी खातिर Help Center भी देख सकत हईं।",
      hi: "मैं MistriApp सहायक हूँ! आप बुकिंग, भुगतान, बुकिंग रद्द करने या मिस्त्री के रूप में जुड़ने के बारे में पूछ सकते हैं। विस्तृत जानकारी के लिए Help Center देखें।",
      en: "I'm the MistriApp helper! Ask me about booking a mistri, payments, cancelling a booking, or joining as a provider. You can also visit our Help Center."
    }
  }.freeze

  def create
    text = params[:message].to_s.downcase
    lang = %w[bgh hi en].include?(params[:lang].to_s) ? params[:lang].to_sym : :en

    topic = if text.match?(/cancel|रद्द/)
              :cancel
            elsif text.match?(/pay|price|money|पइसा|भुगतान|दाम|पैसा/)
              :payment
            elsif text.match?(/join|provider|register|मिस्त्री.*बन|कइसे बनी/)
              :mistri_join
            elsif text.match?(/phone|number|contact|नंबर|नम्बर|बात/)
              :phone
            elsif text.match?(/book|hire|बुक|काम/)
              :book
            else
              :fallback
            end

    render json: { reply: RESPONSES[topic][lang] }
  end
end
