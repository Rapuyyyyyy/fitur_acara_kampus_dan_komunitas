import 'package:equatable/equatable.dart';

enum EventPriceType { free, paid }

enum EventFeed { kampus, komunitas }

class EventTag extends Equatable {
  final String label;
  final String icon;
  const EventTag(this.label, {this.icon = ''});

  @override
  List<Object?> get props => [label, icon];
}

class EventItem extends Equatable {
  final String id;
  final String title;
  final String? detailTitle;
  final String bannerUrl;
  final String? sponsorLogoUrl;
  final DateTime start;
  final DateTime? end;
  final String dateDisplay;
  final String timeDisplay;
  final String location;
  final String organizer;
  final EventPriceType priceType;
  final int? originalPrice;
  final int price; // in IDR (0 if free)
  final List<EventTag> tags;
  final bool recommended;
  final EventFeed feed;

  // Filter categorizations
  final List<String> categories; // e.g. ['Event', 'Gratis', 'Sertifikat']
  final String scheduleCategory; // e.g. 'Acara Minggu Ini', 'Bulan Ini', 'Bulan Depan'
  final String eventType; // e.g. 'Workshop', 'Bootcamp', 'Job Fair', etc.
  final String locationCity; // e.g. 'DKI Jakarta', 'Kota Bekasi', etc.
  final String university; // e.g. 'Universitas Budi Luhur', 'Gunadarma', etc.

  // Detail content
  final String? description;
  final List<String>? benefits;
  final List<String>? additionalInfo;
  final String? additionalInfoNote;

  // Ticket & Event Information (Tab 2)
  final String? orderType; // 'Online' / 'Offline'
  final String? orderDate;
  final String? orderTime;
  final String? eventLocation;
  final String? eventDate;
  final String? eventTime;

  // Contact Information (Tab 3)
  final String? contactName;
  final String? contactPhone;
  final String? contactEmail;

  // Registration Success Date
  final String? successDateText;

  const EventItem({
    required this.id,
    required this.title,
    this.detailTitle,
    required this.bannerUrl,
    this.sponsorLogoUrl,
    required this.start,
    this.end,
    required this.dateDisplay,
    required this.timeDisplay,
    required this.location,
    required this.organizer,
    required this.priceType,
    this.originalPrice,
    required this.price,
    this.tags = const [],
    this.recommended = false,
    this.feed = EventFeed.kampus,
    this.categories = const ['Event'],
    this.scheduleCategory = 'Bulan Ini',
    this.eventType = 'Workshop',
    this.locationCity = 'DKI Jakarta',
    this.university = 'Universitas Budi Luhur',
    this.description,
    this.benefits,
    this.additionalInfo,
    this.additionalInfoNote,
    this.orderType,
    this.orderDate,
    this.orderTime,
    this.eventLocation,
    this.eventDate,
    this.eventTime,
    this.contactName,
    this.contactPhone,
    this.contactEmail,
    this.successDateText,
  });

  @override
  List<Object?> get props => [
        id,
        title,
        bannerUrl,
        start,
        end,
        location,
        organizer,
        priceType,
        originalPrice,
        price,
        tags,
        recommended,
        feed,
        categories,
        scheduleCategory,
        eventType,
        locationCity,
        university,
      ];
}
