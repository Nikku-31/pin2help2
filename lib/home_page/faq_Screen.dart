import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class FaqScreen extends StatelessWidget {
  const FaqScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.redAccent,
        iconTheme: const IconThemeData(
            color: Colors.white
        ),
        title: Text('FAQ - Volunteer & Citizen Safety',
          style: GoogleFonts.poppins(
            fontSize: 20,
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),),
      ),
      body: SafeArea(
        bottom: true,
        child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Q: What should volunteers keep in mind while helping an animal?',
                        maxLines: 4,
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500,
                          fontSize: 18,
                          color: Colors.redAccent,
                        ),),
                      Text('A: Volunteers should only do what they are comfortable and trained to do. Avoid handling aggressive or severely injured animals unless trained. If needed, contact a local vet or NGO. Your safety and the animal’s safety come first.')
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10,),
            Row(
              children: [

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Q: Is my data safe?',
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500,
                          fontSize: 18,
                          color: Colors.redAccent,
                        ),),
                      Text('A: Absolutely. We only collect essential information and do not share personal details with third parties.')
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10,),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Q: Whom do I contact for technical issues or feedback?',
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500,
                          fontSize: 18,
                          color: Colors.redAccent,
                        ),),
                      Text('A: You can write to our support team through the “Help & Support” section within the app.')
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10,),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Q: Q: What should I do until a volunteer arrives?',
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500,
                          fontSize: 18,
                          color: Colors.redAccent,
                        ),),
                      Text('A: The app provides basic Do’s and Don’ts. Avoid putting yourself or the animal at risk, and keep a safe distance from aggressive or injured animals.')
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10,),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Q: Who is responsible for handling or treating the animal?',
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500,
                          fontSize: 18,
                          color: Colors.redAccent,
                        ),),
                      Text('A: Volunteers act independently and take decisions based on their knowledge and capacity. PIN simply facilitates the connection.')
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10,),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Q: What should I do until a volunteer arrives?',
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500,
                          fontSize: 18,
                          color: Colors.redAccent,
                        ),),
                      Text('A: The app provides basic Do’s and Don’ts. Avoid putting yourself or the animal at risk, and keep a safe distance from aggressive or injured animals.')
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10,),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Q: Who is responsible for handling or treating the animal?',
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500,
                          fontSize: 18,
                          color: Colors.redAccent,
                        ),),
                      Text('A: Volunteers act independently and take decisions based on their knowledge and capacity. PIN simply facilitates the connection.')
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10,),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Q: Who can sign up as a volunteer?',
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500,
                          fontSize: 18,
                          color: Colors.redAccent,
                        ),),
                      Text('A: Anyone above 18 years old who believes in animal welfare and is willing to help injured or distressed animals can register as a volunteer.')
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10,),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Q: Do volunteers receive training?',
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500,
                          fontSize: 18,
                          color: Colors.redAccent,
                        ),),
                      Text('A: PIN may share basic guidelines inside the app, '
                          'but volunteers are expected to act within their comfort level and avoid handling animals if they are untrained.'),
                      const SizedBox(height: 10,),
                      Text('Volunteer Code of Conduct'),
                      const SizedBox(height: 10,),
                      Text('(A gentle, practical code that protects both volunteers and the platform)'),
                      const SizedBox(height: 10,),
                      Text('As a volunteer, I agree to:'),
                      const SizedBox(height: 10,),
                      Text('1.	Prioritize safety first mine, the citizen’s, and the animal’s.'),

                      const SizedBox(height: 10,),
                      Text('2.	Prioritize safety first mine, the citizen’s, and the animal’s.'),
                      const SizedBox(height: 10,),
                      Text('3.	Act within my training, skill, and comfort level.'),
                      const SizedBox(height: 10,),
                      Text('4.	Be respectful and compassionate toward citizens, animals, and other volunteers.'),
                      const SizedBox(height: 10,),
                      Text('5.	Avoid causing harm, using only humane, non-forceful methods.'),
                      const SizedBox(height: 10,),
                      Text('6.	Seek professional help (vet/NGO) if the situation is beyond my capacity.'),
                      const SizedBox(height: 10,),
                      Text('7.	Avoid making promises about treatment, sheltering, or payment.'),
                      const SizedBox(height: 10,),
                      Text('8.	Keep personal information private and communicate mainly via the app.'),

                      const SizedBox(height: 10,),
                      Text('9.	Share updates honestly so cases are closed transparently.'),
                      const SizedBox(height: 10,),
                      Text('10.	Represent the volunteering community positively, upholding kindness and responsibility.'),
                      const SizedBox(height: 10,),
                      Text('Don’ts for volunteers'),
                      const SizedBox(height: 10,),
                      Text('•	Don’t attempt risky rescues like climbing heights, stopping traffic, or chasing animals.'),
                      const SizedBox(height: 10,),
                      Text('•	Don’t try to treat severe injuries unless you have proper training.'),
                      const SizedBox(height: 10,),
                      Text('•	Don’t use harmful methods like tying an animal with force, using sticks, or grabbing by the neck.'),
                      const SizedBox(height: 10,),
                      Text('•	Don’t transport an animal without ensuring you can do so safely.'),
                      const SizedBox(height: 10,),
                      Text('•	Don’t make promises you may not be able to fulfill (e.g., medical costs, guaranteed shelter space).'),
                      const SizedBox(height: 10,),
                      Text('•	Don’t disclose your personal address or private details to strangers; use in-app communication.'),
                      const SizedBox(height: 10,),
                      Text('Do’s & Don’ts for Citizens'),
                      const SizedBox(height: 10,),
                      Text('✔ DO’s'
                          '\n•	Use the app to report the exact location so volunteers can find the animal quickly.'
                          '\n•	Stay at a safe distance from the animal, especially if it looks scared, injured, or aggressive.\n•	Observe quietly without touching or feeding the animal unless it is absolutely safe.'
                          '\n•	Share clear information in the report: type of animal, visible injuries, behavior, and surroundings.'
                          '\n•	Guide volunteers to the spot if they call you for directions (only if you’re nearby and safe to assist).'
                          '\n•	Protect yourself first — your safety matters.'),
                      const SizedBox(height: 10,),
                      Text('✖ DON’Ts'),
                      const SizedBox(height: 10,),
                      Text('•	Don’t attempt to handle or lift an unfamiliar animal. Injured animals may react unpredictably.'
                          '\n•	Don’t chase, corner, or forcefully approach an animal.'
                          '\n•	Don’t give food, medicine, or water unless you’re sure it’s safe for the species (e.g., no milk for puppies/kittens).'
                          '\n•	Don’t stay too close if there is traffic or danger around.'
                          '\n•	Don’t expect guaranteed response time, as volunteers act independently.'),

                    ],
                  ),
                ),
              ],
            ),

          ],
        ),


      ),)

    );
  }
}
