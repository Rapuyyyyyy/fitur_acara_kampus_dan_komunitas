import 'package:equatable/equatable.dart';

enum EventPriceType { free, paid }

enum EventFeed { kampus, komunitas }

class EventTag extends Equatable {
  final String label;
  final String icon; // emoji or icon key
  const EventTag(this.label, {this.icon = ''});
  @override
  List<Object?> get props => [label, icon];
}

class EventItem extends Equatable {
  final String id;
  final String title;
  final String bannerUrl;
  final DateTime start;
  final DateTime? end;
  final String location;
  final String organizer;
  final EventPriceType priceType;
  final int price; // in IDR
  final List<EventTag> tags;
  final bool recommended;
  final EventFeed feed; // <— TAMBAH

  // >>> Tambahan untuk konten detail:
  final String? description; // Deskripsi panjang
  final List<String>? benefits; // List bullet “Apa yang didapat”
  final List<String>? additionalInfo; // List info tambahan
  final String? orderType; // 'Online' / 'Offline' (opsional)
  final String? contactName;
  final String? contactPhone;
  final String? contactEmail;
  final String? descriptionImage;
  final String? informationImage;
  final String? contactImage;

  const EventItem({
    required this.id,
    required this.title,
    required this.bannerUrl,
    required this.start,
    this.end,
    required this.location,
    required this.organizer,
    required this.priceType,
    required this.price,
    this.tags = const [],
    this.recommended = false,
    this.description,
    this.benefits,
    this.additionalInfo,
    this.orderType,
    this.contactName,
    this.contactPhone,
    this.contactEmail,
    this.descriptionImage,
    this.informationImage,
    this.contactImage,
    this.feed = EventFeed.kampus,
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
        price,
        tags,
        recommended,
      ];
}
