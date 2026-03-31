import 'package:charities_profile/model/charity_model.dart';
import 'package:charities_profile/model/details_model.dart';
import 'package:charities_profile/provider/provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class CharityProfileScreen extends StatelessWidget {
  const CharityProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer2<CharityProvider, CharityDetailsProvider>(
      builder: (context, charityProvider, charityDetailsProvider, child) {
        if (charityProvider.charities == null ||
            charityDetailsProvider.details == null) {
          return const Center(
            child: CircularProgressIndicator(),
          ); // Loading Screen
        }
        final charityData = charityProvider.charities!;
        final charityDetails = charityDetailsProvider.details!;
        return Scaffold(
          backgroundColor: const Color(0xFFF5F5F5),
          appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 0,
            leadingWidth: 220,
            leading: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.volunteer_activism,
                    color: Colors.blue[700],
                    size: 32,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          charityData.charity.nameAr,
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.bold),
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          charityData.charity.nameEn,
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(color: Colors.grey[600]),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            actions: [
              IconButton(
                icon: Icon(
                  Icons.notifications_outlined,
                  color: Colors.grey[600],
                ),
                onPressed: () {},
              ),
              IconButton(
                icon: Icon(Icons.settings_outlined, color: Colors.grey[600]),
                onPressed: () {},
              ),
            ],
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [_buildMainCard(context, charityData, charityDetails)],
            ),
          ),
        );
      },
    );
  }

  Widget _buildMainCard(
    BuildContext context,
    SingleCharity charityData,
    CharityDetails charityDetails,
  ) {
    return Align(
      alignment: Alignment.center,
      child: Column(
        spacing: 16,
        children: [
          Container(
            width: 815,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              children: [
                _buildProfileHeader(context, charityData, charityDetails),
              ],
            ),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Donation Boxes Card
              Container(
                width: 260,
                height: 125,
                margin: const EdgeInsets.only(right: 16),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  spacing: 2,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFFE8F1FC),
                        shape: BoxShape.circle,
                      ),
                      padding: const EdgeInsets.all(8),
                      child: const Icon(
                        Icons.inventory_2_outlined,
                        color: Color(0xFF3A86FF),
                        size: 22,
                      ),
                    ),
                    Text(
                      charityDetails.boxType,
                      style: TextStyle(fontSize: 10, color: Color(0xFF7B8BB2)),
                    ),

                    Text(
                      charityDetails.boxCount.toString(),
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: Color(0xFF24314D),
                      ),
                    ),
                  ],
                ),
              ),
              // Location Card
              Container(
                width: 260,
                height: 125,
                margin: const EdgeInsets.only(right: 16),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  spacing: 2,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFFE8F1FC),
                        shape: BoxShape.circle,
                      ),
                      padding: const EdgeInsets.all(8),
                      child: const Icon(
                        Icons.qr_code,
                        color: Color(0xFF3A86FF),
                        size: 22,
                      ),
                    ),
                    const Text(
                      "code",
                      style: TextStyle(fontSize: 10, color: Color(0xFF7B8BB2)),
                    ),
                    Text(
                      charityDetails.refranceCode,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: Color(0xFF24314D),
                      ),
                    ),
                  ],
                ),
              ),
              // Administrator Card
              Container(
                width: 260,
                height: 135,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Column(
                          spacing: 2,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                color: const Color(0xFFE8F1FC),
                                shape: BoxShape.circle,
                              ),
                              padding: const EdgeInsets.all(8),
                              child: const Icon(
                                Icons.contact_page_outlined,
                                color: Color(0xFF3A86FF),
                                size: 22,
                              ),
                            ),
                            const Text(
                              "Contract",
                              style: TextStyle(
                                fontSize: 10,
                                color: Color(0xFF7B8BB2),
                              ),
                            ),
                            Row(
                              children: [
                                Icon(
                                  Icons.calendar_today,
                                  size: 15,
                                  color: Colors.black,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  "Start: ${charityData.validFrom}",
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.black,
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                const Icon(
                                  Icons.date_range,
                                  size: 15,
                                  color: Colors.black,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  "End: ${charityData.validTo}",
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.black,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          Container(
            width: 815,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Contact Info - President
                    Expanded(
                      flex: 2,
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.blueGrey[50],
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.blue[50]!, width: 1),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                CircleAvatar(
                                  radius: 16,
                                  backgroundColor: Colors.blue[100],
                                  child: Icon(
                                    Icons.person,
                                    color: Colors.blue[600],
                                    size: 18,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      charityDetails.masterName,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleSmall
                                          ?.copyWith(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 13,
                                          ),
                                    ),
                                    Text(
                                      'President',
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelSmall
                                          ?.copyWith(
                                            color: Colors.blue[700],
                                            fontWeight: FontWeight.w500,
                                            fontSize: 11,
                                          ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const Divider(
                              height: 16,
                              thickness: 1,
                              color: Color(0xFFE3E8FB),
                            ),
                            Row(
                              children: [
                                Icon(
                                  Icons.phone_android_outlined,
                                  color: Colors.green[800],
                                  size: 14,
                                ),
                                const SizedBox(width: 4),
                                SelectableText(
                                  charityDetails.masterNo,
                                  style: Theme.of(context).textTheme.bodySmall
                                      ?.copyWith(
                                        color: Colors.grey[800],
                                        letterSpacing: 0.5,
                                        fontSize: 11,
                                      ),
                                ),
                                const Spacer(),
                                Tooltip(
                                  message: "Copy phone number",
                                  child: InkWell(
                                    onTap: () {
                                      // Implement copy functionality here
                                      Clipboard.setData(
                                        ClipboardData(
                                          text: charityDetails.masterNo,
                                        ),
                                      );
                                    },
                                    borderRadius: BorderRadius.circular(14),
                                    child: Padding(
                                      padding: const EdgeInsets.all(2.0),
                                      child: Icon(
                                        Icons.copy,
                                        color: Colors.grey[500],
                                        size: 13,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 9),
                            Row(
                              children: [
                                ElevatedButton.icon(
                                  onPressed: () {
                                    final Uri phoneLaunchUri = Uri.parse(
                                      'tel:${charityDetails.masterNo}',
                                    );
                                    launchUrl(phoneLaunchUri);
                                  },
                                  icon: const Icon(Icons.phone, size: 14),
                                  label: const Text(
                                    'Call',
                                    style: TextStyle(fontSize: 11),
                                  ),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.blue[700],
                                    foregroundColor: Colors.white,
                                    elevation: 0.2,
                                    minimumSize: Size(55, 25),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 6,
                                    ),
                                    textStyle: const TextStyle(fontSize: 11),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(7),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 7),
                                OutlinedButton.icon(
                                  onPressed: () {
                                    final whatsappUrl =
                                        'https://api.whatsapp.com/send/?phone=${charityDetails.masterNo}';
                                    launchUrl(Uri.parse(whatsappUrl));
                                  },
                                  icon: const Icon(
                                    Icons.chat_bubble_outline,
                                    size: 13,
                                  ),
                                  label: const Text(
                                    'Message',
                                    style: TextStyle(fontSize: 11),
                                  ),
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: Colors.blue[700],
                                    minimumSize: Size(70, 25),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 6,
                                      vertical: 6,
                                    ),
                                    textStyle: const TextStyle(fontSize: 11),
                                    side: BorderSide(color: Colors.blue[100]!),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(7),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: 50),
                    Expanded(
                      flex: 2,
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.blueGrey[50],
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.blue[50]!, width: 1),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                CircleAvatar(
                                  radius: 16,
                                  backgroundColor: Colors.blue[100],
                                  child: Icon(
                                    Icons.person,
                                    color: Colors.blue[600],
                                    size: 18,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      charityDetails.contactName,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleSmall
                                          ?.copyWith(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 13,
                                          ),
                                    ),
                                    Text(
                                      'Authorized',
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelSmall
                                          ?.copyWith(
                                            color: Colors.blue[700],
                                            fontWeight: FontWeight.w500,
                                            fontSize: 11,
                                          ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const Divider(
                              height: 16,
                              thickness: 1,
                              color: Color(0xFFE3E8FB),
                            ),
                            Row(
                              children: [
                                Icon(
                                  Icons.phone_android_outlined,
                                  color: Colors.green[800],
                                  size: 14,
                                ),
                                const SizedBox(width: 4),
                                SelectableText(
                                  charityDetails.contactNo,
                                  style: Theme.of(context).textTheme.bodySmall
                                      ?.copyWith(
                                        color: Colors.grey[800],
                                        letterSpacing: 0.5,
                                        fontSize: 11,
                                      ),
                                ),
                                const Spacer(),
                                Tooltip(
                                  message: "Copy phone number",
                                  child: InkWell(
                                    onTap: () {
                                      Clipboard.setData(
                                        ClipboardData(
                                          text: charityDetails.contactNo,
                                        ),
                                      );
                                    },
                                    borderRadius: BorderRadius.circular(14),
                                    child: Padding(
                                      padding: const EdgeInsets.all(2.0),
                                      child: Icon(
                                        Icons.copy,
                                        color: Colors.grey[500],
                                        size: 13,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 9),
                            Row(
                              children: [
                                ElevatedButton.icon(
                                  onPressed: () {
                                    final Uri phoneLaunchUri = Uri.parse(
                                      'tel:${charityDetails.contactNo}',
                                    );
                                    launchUrl(phoneLaunchUri);
                                  },
                                  icon: const Icon(Icons.phone, size: 14),
                                  label: const Text(
                                    'Call',
                                    style: TextStyle(fontSize: 11),
                                  ),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.blue[700],
                                    foregroundColor: Colors.white,
                                    elevation: 0.2,
                                    minimumSize: Size(55, 25),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 6,
                                    ),
                                    textStyle: const TextStyle(fontSize: 11),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(7),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 7),
                                OutlinedButton.icon(
                                  onPressed: () {
                                    final whatsappUrl =
                                        'https://api.whatsapp.com/send/?phone=${charityDetails.contactNo}';
                                    launchUrl(Uri.parse(whatsappUrl));
                                  },
                                  icon: const Icon(
                                    Icons.chat_bubble_outline,
                                    size: 13,
                                  ),
                                  label: const Text(
                                    'Message',
                                    style: TextStyle(fontSize: 11),
                                  ),
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: Colors.blue[700],
                                    minimumSize: Size(70, 25),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 6,
                                      vertical: 6,
                                    ),
                                    textStyle: const TextStyle(fontSize: 11),
                                    side: BorderSide(color: Colors.blue[100]!),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(7),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          _buildMapSection(context),
          Divider(height: 16, thickness: 1, color: Color(0xFFE3E8FB)),
          _buildEditButton(context),
        ],
      ),
    );
  }

  Widget _buildMapSection(BuildContext context) {
    return Container(
      width: 820,
      height: 280,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: FlutterMap(
        options: MapOptions(
          initialCenter: const LatLng(23.5880, 58.3829),
          initialZoom: 13,
        ),
        children: [
          TileLayer(
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'com.example.charities_profile',
          ),
          MarkerLayer(
            markers: [
              Marker(
                point: const LatLng(23.5880, 58.3829),
                width: 40,
                height: 40,
                child: const Icon(Icons.location_on, color: Color(0xFF3A86FF)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProfileHeader(
    BuildContext context,
    SingleCharity charityData,
    CharityDetails charityDetails,
  ) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.center,
          clipBehavior: Clip.none,
          children: [
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(60),
              ),
              elevation: 4,
              clipBehavior: Clip.antiAlias,
              child: Container(
                width: 100,
                height: 100,
                decoration: const BoxDecoration(
                  color: Color(0xFFF5F5F5),
                  shape: BoxShape.circle,
                ),
                child: charityData.logo.isNotEmpty
                    ? Image.network(
                        charityData.logo,
                        fit: BoxFit.cover,
                        width: 100,
                        height: 100,
                      )
                    : const Icon(
                        Icons.image_not_supported,
                        size: 48,
                        color: Colors.grey,
                      ),
              ),
            ),

            Positioned(
              right: 3,
              bottom: 3,
              child: Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Container(
                  width: 14,
                  height: 14,
                  decoration: BoxDecoration(
                    color: Colors.green[400],
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 1),
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          charityData.charity.nameAr,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 4),
        Text(
          charityData.city.cityEn,
          style: TextStyle(fontSize: 13, color: Colors.grey[600]),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 12),
        InkWell(
          borderRadius: BorderRadius.circular(24),
          onTap: () async {
            final Uri emailLaunchUri = Uri(
              scheme: 'mailto',
              path: 'DarAlAtaa@email.com',
            );
            // Make sure url_launcher is imported
            await launchUrl(emailLaunchUri);
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.blue[100]!),
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(24),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.email_outlined, color: Colors.blue[700], size: 20),
                const SizedBox(width: 8),
                Text(
                  charityDetails.email,
                  style: TextStyle(
                    color: Colors.blue[800],
                    fontWeight: FontWeight.w500,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildEditButton(BuildContext context) {
    return SizedBox(
      width: 820,
      child: ElevatedButton.icon(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text('Confirm Update'),
              content: const Text(
                'Are you sure you want to update your profile?',
              ),
              actions: [
                TextButton(
                  child: const Text('Cancel'),
                  onPressed: () {
                    Navigator.of(context).pop(); // dismiss dialog
                  },
                ),
                ElevatedButton(
                  child: const Text('Update'),
                  onPressed: () {
                    Navigator.of(context).pop(); // dismiss dialog
                    // Add update logic here, e.g. show snackbar or call update API
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Profile updated!'),
                        duration: Duration(seconds: 2),
                      ),
                    );
                  },
                ),
              ],
            ),
          );
        },
        icon: const Icon(Icons.edit, size: 20),
        label: const Text('Edit Profile'),
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF1565C0),
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 18),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 0,
        ),
      ),
    );
  }

  Widget _buildFooter(BuildContext context) {
    return Text(
      'Last updated: October 24, 2023 • License No: HH-9982-DXB',
      style: Theme.of(
        context,
      ).textTheme.bodySmall?.copyWith(color: Colors.grey[600]),
      textAlign: TextAlign.center,
    );
  }
}

class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoCard({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.blue[300], size: 24),
          const SizedBox(height: 8),
          Text(
            label,
            style: Theme.of(
              context,
            ).textTheme.bodySmall?.copyWith(color: Colors.grey[600]),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
