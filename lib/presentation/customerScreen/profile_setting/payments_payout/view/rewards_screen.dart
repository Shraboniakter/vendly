import 'package:david_nlm_orderid/presentation/widgets/primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../../core/route/route_name.dart';

class RewardsScreen extends StatelessWidget {
  const RewardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Rewards",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Color(0xFFF8F7FF),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Container(
                    padding: EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.card_giftcard,
                      color: Color(0xFF7B61FF),
                      size: 40,
                    ),
                  ),
                  SizedBox(height: 15),
                  Text(
                    "Refer Friends and Get Bonus \$ Credits",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Invite your friends & earn bonus credits every time they join and complete their first booking",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey, fontSize: 13),
                  ),
                  TextButton(
                    onPressed: () => _showHowItWorks(context),
                    child: Text(
                      "How It Works",
                      style: TextStyle(
                        color: Color(0xFF7B61FF),
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),

            Row(
              children: [
                _buildStatCard("Total Referrals", "01"),
                SizedBox(width: 15),
                _buildStatCard("Total Earned", "\$10"),
              ],
            ),
            SizedBox(height: 30),

            // Referral Code Section
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Your Unique Referral Code",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 15),
            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 15, vertical: 12),
                    decoration: BoxDecoration(
                      color: Color(0xFFF8F7FF),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey.shade200),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "VN65D9",
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                        InkWell(
                          onTap: () {
                            Clipboard.setData(ClipboardData(text: "VN65D9"));
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text("Code Copied!")),
                            );
                          },
                          child: Icon(Icons.copy, size: 20, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(width: 10),
                ElevatedButton.icon(
                  onPressed: () => _showShareDialog(context),
                  icon: Icon(Icons.share_outlined, size: 18),
                  label: Text("Share"),
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.black54,
                    backgroundColor: Color(0xFFF8F7FF),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      // side: Border.all(color: Colors.grey.shade200),
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  ),
                ),
              ],
            ),

            SizedBox(height: 30),

            Row(
              children: [
                Expanded(
                  child: PrimaryButton(
                    title: "Reward Levels",
                    onTap: () {
                      Navigator.pushNamed(context, RouteName.rewardLevelsScreen);
                    },
                  ),
                ),
                SizedBox(width: 15),
                Expanded(
                  child: PrimaryButton(title: "Promo Code ", onTap: () {
                    Navigator.pushNamed(context, RouteName.promoCodeScreen);
                  }),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String value) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Color(0xFFF8F7FF),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          children: [
            Text(title, style: TextStyle(color: Colors.grey, fontSize: 12)),
            SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  void _showHowItWorks(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "How It Works",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                IconButton(
                  icon: Icon(Icons.close),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
            _buildStep(
              Icons.share,
              "Share Your Code",
              "Share your unique referral code via social media...",
            ),
            _buildStep(
              Icons.person_add,
              "Your Friend Sign Up",
              "Your friend uses your code during sign-up.",
            ),
            _buildStep(
              Icons.calendar_today,
              "Friend Books a Service",
              "They complete their first booking successfully.",
            ),
            _buildStep(
              Icons.card_giftcard,
              "Earn Your Reward",
              "You automatically receive \$10 in credits.",
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildStep(IconData icon, String title, String desc) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: Color(0xFFF8F7FF),
        child: Icon(icon, color: Color(0xFF7B61FF)),
      ),
      title: Text(
        title,
        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
      ),
      subtitle: Text(desc, style: TextStyle(fontSize: 12)),
    );
  }

  void _showShareDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Use my referral code: VN65D9",
              style: TextStyle(fontSize: 16),
            ),
            Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _shareIcon(Icons.message, "Messages"),
                _shareIcon(Icons.mail, "Mail"),
                _shareIcon(Icons.copy, "Copy"),
              ],
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _shareIcon(IconData icon, String label) {
    return Column(
      children: [
        CircleAvatar(radius: 25, child: Icon(icon)),
        SizedBox(height: 5),
        Text(label, style: TextStyle(fontSize: 12)),
      ],
    );
  }
}
