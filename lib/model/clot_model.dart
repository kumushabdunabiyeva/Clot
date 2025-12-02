

class ClotModel {
    bool status;
    int timestamp;
    Data data;

    ClotModel({
        required this.status,
        required this.timestamp,
        required this.data,
    });

    factory ClotModel.fromJson(Map<String, dynamic> json) => ClotModel(
        status: json["status"],
        timestamp: json["timestamp"],
        data: Data.fromJson(json["data"]),
    );

    Map<String, dynamic> toJson() => {
        "status": status,
        "timestamp": timestamp,
        "data": data.toJson(),
    };
}

class Data {
    String searchTerm;
    String categoryName;
    int itemCount;
    String redirectUrl;
    List<DataProduct> products;
    List<Facet> facets;
    Diagnostics diagnostics;
    SearchPassMeta searchPassMeta;
    dynamic queryId;
    List<dynamic> discoverSearchProductTypes;
    Campaigns campaigns;

    Data({
        required this.searchTerm,
        required this.categoryName,
        required this.itemCount,
        required this.redirectUrl,
        required this.products,
        required this.facets,
        required this.diagnostics,
        required this.searchPassMeta,
        required this.queryId,
        required this.discoverSearchProductTypes,
        required this.campaigns,
    });

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        searchTerm: json["searchTerm"],
        categoryName: json["categoryName"],
        itemCount: json["itemCount"],
        redirectUrl: json["redirectUrl"],
        products: List<DataProduct>.from(json["products"].map((x) => DataProduct.fromJson(x))),
        facets: List<Facet>.from(json["facets"].map((x) => Facet.fromJson(x))),
        diagnostics: Diagnostics.fromJson(json["diagnostics"]),
        searchPassMeta: SearchPassMeta.fromJson(json["searchPassMeta"]),
        queryId: json["queryId"],
        discoverSearchProductTypes: List<dynamic>.from(json["discoverSearchProductTypes"].map((x) => x)),
        campaigns: Campaigns.fromJson(json["campaigns"]),
    );

    Map<String, dynamic> toJson() => {
        "searchTerm": searchTerm,
        "categoryName": categoryName,
        "itemCount": itemCount,
        "redirectUrl": redirectUrl,
        "products": List<dynamic>.from(products.map((x) => x.toJson())),
        "facets": List<dynamic>.from(facets.map((x) => x.toJson())),
        "diagnostics": diagnostics.toJson(),
        "searchPassMeta": searchPassMeta.toJson(),
        "queryId": queryId,
        "discoverSearchProductTypes": List<dynamic>.from(discoverSearchProductTypes.map((x) => x)),
        "campaigns": campaigns.toJson(),
    };
}

class Campaigns {
    List<dynamic> imageTiles;
    List<dynamic> promoBanners;
    List<dynamic> sponsoredProducts;

    Campaigns({
        required this.imageTiles,
        required this.promoBanners,
        required this.sponsoredProducts,
    });

    factory Campaigns.fromJson(Map<String, dynamic> json) => Campaigns(
        imageTiles: List<dynamic>.from(json["imageTiles"].map((x) => x)),
        promoBanners: List<dynamic>.from(json["promoBanners"].map((x) => x)),
        sponsoredProducts: List<dynamic>.from(json["sponsoredProducts"].map((x) => x)),
    );

    Map<String, dynamic> toJson() => {
        "imageTiles": List<dynamic>.from(imageTiles.map((x) => x)),
        "promoBanners": List<dynamic>.from(promoBanners.map((x) => x)),
        "sponsoredProducts": List<dynamic>.from(sponsoredProducts.map((x) => x)),
    };
}

class Diagnostics {
    String requestId;
    int processingTime;
    int queryTime;
    bool recommendationsEnabled;
    RecommendationsAnalytics recommendationsAnalytics;
    bool advertisementsEnabled;
    AdvertisementsAnalytics advertisementsAnalytics;
    CurationAnalytics curationAnalytics;

    Diagnostics({
        required this.requestId,
        required this.processingTime,
        required this.queryTime,
        required this.recommendationsEnabled,
        required this.recommendationsAnalytics,
        required this.advertisementsEnabled,
        required this.advertisementsAnalytics,
        required this.curationAnalytics,
    });

    factory Diagnostics.fromJson(Map<String, dynamic> json) => Diagnostics(
        requestId: json["requestId"],
        processingTime: json["processingTime"],
        queryTime: json["queryTime"],
        recommendationsEnabled: json["recommendationsEnabled"],
        recommendationsAnalytics: RecommendationsAnalytics.fromJson(json["recommendationsAnalytics"]),
        advertisementsEnabled: json["advertisementsEnabled"],
        advertisementsAnalytics: AdvertisementsAnalytics.fromJson(json["advertisementsAnalytics"]),
        curationAnalytics: CurationAnalytics.fromJson(json["curationAnalytics"]),
    );

    Map<String, dynamic> toJson() => {
        "requestId": requestId,
        "processingTime": processingTime,
        "queryTime": queryTime,
        "recommendationsEnabled": recommendationsEnabled,
        "recommendationsAnalytics": recommendationsAnalytics.toJson(),
        "advertisementsEnabled": advertisementsEnabled,
        "advertisementsAnalytics": advertisementsAnalytics.toJson(),
        "curationAnalytics": curationAnalytics.toJson(),
    };
}

class AdvertisementsAnalytics {
    int status;
    bool customerOptIn;
    int numberOfItemsFromPartner;
    List<dynamic> items;
    List<dynamic> itemsFromPartner;
    PlacementBeacons placementBeacons;

    AdvertisementsAnalytics({
        required this.status,
        required this.customerOptIn,
        required this.numberOfItemsFromPartner,
        required this.items,
        required this.itemsFromPartner,
        required this.placementBeacons,
    });

    factory AdvertisementsAnalytics.fromJson(Map<String, dynamic> json) => AdvertisementsAnalytics(
        status: json["status"],
        customerOptIn: json["customerOptIn"],
        numberOfItemsFromPartner: json["numberOfItemsFromPartner"],
        items: List<dynamic>.from(json["items"].map((x) => x)),
        itemsFromPartner: List<dynamic>.from(json["itemsFromPartner"].map((x) => x)),
        placementBeacons: PlacementBeacons.fromJson(json["placementBeacons"]),
    );

    Map<String, dynamic> toJson() => {
        "status": status,
        "customerOptIn": customerOptIn,
        "numberOfItemsFromPartner": numberOfItemsFromPartner,
        "items": List<dynamic>.from(items.map((x) => x)),
        "itemsFromPartner": List<dynamic>.from(itemsFromPartner.map((x) => x)),
        "placementBeacons": placementBeacons.toJson(),
    };
}

class PlacementBeacons {
    dynamic onLoadBeacon;
    dynamic onViewBeacon;

    PlacementBeacons({
        required this.onLoadBeacon,
        required this.onViewBeacon,
    });

    factory PlacementBeacons.fromJson(Map<String, dynamic> json) => PlacementBeacons(
        onLoadBeacon: json["onLoadBeacon"],
        onViewBeacon: json["onViewBeacon"],
    );

    Map<String, dynamic> toJson() => {
        "onLoadBeacon": onLoadBeacon,
        "onViewBeacon": onViewBeacon,
    };
}

class CurationAnalytics {
    int status;
    int numberOfCuratedItems;
    List<dynamic> elevatedItems;
    List<dynamic> fixedItems;
    List<dynamic> comingSoonItems;
    List<dynamic> advertisementPositions;
    List<dynamic> marketingItems;

    CurationAnalytics({
        required this.status,
        required this.numberOfCuratedItems,
        required this.elevatedItems,
        required this.fixedItems,
        required this.comingSoonItems,
        required this.advertisementPositions,
        required this.marketingItems,
    });

    factory CurationAnalytics.fromJson(Map<String, dynamic> json) => CurationAnalytics(
        status: json["status"],
        numberOfCuratedItems: json["numberOfCuratedItems"],
        elevatedItems: List<dynamic>.from(json["elevatedItems"].map((x) => x)),
        fixedItems: List<dynamic>.from(json["fixedItems"].map((x) => x)),
        comingSoonItems: List<dynamic>.from(json["comingSoonItems"].map((x) => x)),
        advertisementPositions: List<dynamic>.from(json["advertisementPositions"].map((x) => x)),
        marketingItems: List<dynamic>.from(json["marketingItems"].map((x) => x)),
    );

    Map<String, dynamic> toJson() => {
        "status": status,
        "numberOfCuratedItems": numberOfCuratedItems,
        "elevatedItems": List<dynamic>.from(elevatedItems.map((x) => x)),
        "fixedItems": List<dynamic>.from(fixedItems.map((x) => x)),
        "comingSoonItems": List<dynamic>.from(comingSoonItems.map((x) => x)),
        "advertisementPositions": List<dynamic>.from(advertisementPositions.map((x) => x)),
        "marketingItems": List<dynamic>.from(marketingItems.map((x) => x)),
    };
}

class RecommendationsAnalytics {
    int personalisationStatus;
    int numberOfItems;
    int numberOfRecs;
    String personalisationType;
    String experimentTrackerkey;
    List<dynamic> items;

    RecommendationsAnalytics({
        required this.personalisationStatus,
        required this.numberOfItems,
        required this.numberOfRecs,
        required this.personalisationType,
        required this.experimentTrackerkey,
        required this.items,
    });

    factory RecommendationsAnalytics.fromJson(Map<String, dynamic> json) => RecommendationsAnalytics(
        personalisationStatus: json["personalisationStatus"],
        numberOfItems: json["numberOfItems"],
        numberOfRecs: json["numberOfRecs"],
        personalisationType: json["personalisationType"],
        experimentTrackerkey: json["experimentTrackerkey"],
        items: List<dynamic>.from(json["items"].map((x) => x)),
    );

    Map<String, dynamic> toJson() => {
        "personalisationStatus": personalisationStatus,
        "numberOfItems": numberOfItems,
        "numberOfRecs": numberOfRecs,
        "personalisationType": personalisationType,
        "experimentTrackerkey": experimentTrackerkey,
        "items": List<dynamic>.from(items.map((x) => x)),
    };
}

class Facet {
    String id;
    String name;
    List<FacetValue> facetValues;
    String facetType;
    bool hasSelectedValues;

    Facet({
        required this.id,
        required this.name,
        required this.facetValues,
        required this.facetType,
        required this.hasSelectedValues,
    });

    factory Facet.fromJson(Map<String, dynamic> json) => Facet(
        id: json["id"],
        name: json["name"],
        facetValues: List<FacetValue>.from(json["facetValues"].map((x) => FacetValue.fromJson(x))),
        facetType: json["facetType"],
        hasSelectedValues: json["hasSelectedValues"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "facetValues": List<dynamic>.from(facetValues.map((x) => x.toJson())),
        "facetType": facetType,
        "hasSelectedValues": hasSelectedValues,
    };
}

class FacetValue {
    int count;
    String id;
    String name;
    bool isSelected;

    FacetValue({
        required this.count,
        required this.id,
        required this.name,
        required this.isSelected,
    });

    factory FacetValue.fromJson(Map<String, dynamic> json) => FacetValue(
        count: json["count"],
        id: json["id"],
        name: json["name"],
        isSelected: json["isSelected"],
    );

    Map<String, dynamic> toJson() => {
        "count": count,
        "id": id,
        "name": name,
        "isSelected": isSelected,
    };
}

class DataProduct {
    int id;
    String name;
    Price price;
    String colour;
    int colourWayId;
    String brandName;
    bool hasVariantColours;
    bool hasMultiplePrices;
    int? groupId;
    int productCode;
    String productType;
    String url;
    String imageUrl;
    List<String> additionalImageUrls;
    String? videoUrl;
    dynamic videoAssetId;
    bool showVideo;
    bool isSellingFast;
    bool isRestockingSoon;
    bool isPromotion;
    dynamic sponsoredCampaignId;
    List<FacetGrouping> facetGroupings;
    dynamic advertisement;
    dynamic earlyAccess;

    DataProduct({
        required this.id,
        required this.name,
        required this.price,
        required this.colour,
        required this.colourWayId,
        required this.brandName,
        required this.hasVariantColours,
        required this.hasMultiplePrices,
        required this.groupId,
        required this.productCode,
        required this.productType,
        required this.url,
        required this.imageUrl,
        required this.additionalImageUrls,
        required this.videoUrl,
        required this.videoAssetId,
        required this.showVideo,
        required this.isSellingFast,
        required this.isRestockingSoon,
        required this.isPromotion,
        required this.sponsoredCampaignId,
        required this.facetGroupings,
        required this.advertisement,
        required this.earlyAccess,
    });

    factory DataProduct.fromJson(Map<String, dynamic> json) => DataProduct(
        id: json["id"],
        name: json["name"],
        price: Price.fromJson(json["price"]),
        colour: json["colour"],
        colourWayId: json["colourWayId"],
        brandName: json["brandName"],
        hasVariantColours: json["hasVariantColours"],
        hasMultiplePrices: json["hasMultiplePrices"],
        groupId: json["groupId"],
        productCode: json["productCode"],
        productType: json["productType"],
        url: json["url"],
        imageUrl: json["imageUrl"],
        additionalImageUrls: List<String>.from(json["additionalImageUrls"].map((x) => x)),
        videoUrl: json["videoUrl"],
        videoAssetId: json["videoAssetId"],
        showVideo: json["showVideo"],
        isSellingFast: json["isSellingFast"],
        isRestockingSoon: json["isRestockingSoon"],
        isPromotion: json["isPromotion"],
        sponsoredCampaignId: json["sponsoredCampaignId"],
        facetGroupings: List<FacetGrouping>.from(json["facetGroupings"].map((x) => FacetGrouping.fromJson(x))),
        advertisement: json["advertisement"],
        earlyAccess: json["earlyAccess"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "price": price.toJson(),
        "colour": colour,
        "colourWayId": colourWayId,
        "brandName": brandName,
        "hasVariantColours": hasVariantColours,
        "hasMultiplePrices": hasMultiplePrices,
        "groupId": groupId,
        "productCode": productCode,
        "productType": productType,
        "url": url,
        "imageUrl": imageUrl,
        "additionalImageUrls": List<dynamic>.from(additionalImageUrls.map((x) => x)),
        "videoUrl": videoUrl,
        "videoAssetId": videoAssetId,
        "showVideo": showVideo,
        "isSellingFast": isSellingFast,
        "isRestockingSoon": isRestockingSoon,
        "isPromotion": isPromotion,
        "sponsoredCampaignId": sponsoredCampaignId,
        "facetGroupings": List<dynamic>.from(facetGroupings.map((x) => x.toJson())),
        "advertisement": advertisement,
        "earlyAccess": earlyAccess,
    };
}

class FacetGrouping {
    List<FacetGroupingProduct> products;
    String type;

    FacetGrouping({
        required this.products,
        required this.type,
    });

    factory FacetGrouping.fromJson(Map<String, dynamic> json) => FacetGrouping(
        products: List<FacetGroupingProduct>.from(json["products"].map((x) => FacetGroupingProduct.fromJson(x))),
        type: json["type"],
    );

    Map<String, dynamic> toJson() => {
        "products": List<dynamic>.from(products.map((x) => x.toJson())),
        "type": type,
    };
}

class FacetGroupingProduct {
    int productId;

    FacetGroupingProduct({
        required this.productId,
    });

    factory FacetGroupingProduct.fromJson(Map<String, dynamic> json) => FacetGroupingProduct(
        productId: json["productId"],
    );

    Map<String, dynamic> toJson() => {
        "productId": productId,
    };
}

class Price {
    Current current;
    Current previous;
    Current rrp;
    Current lowestPriceInLast30Days;
    bool isMarkedDown;
    bool isOutletPrice;
    String currency;
    dynamic context;
    List<dynamic> additionalContexts;

    Price({
        required this.current,
        required this.previous,
        required this.rrp,
        required this.lowestPriceInLast30Days,
        required this.isMarkedDown,
        required this.isOutletPrice,
        required this.currency,
        required this.context,
        required this.additionalContexts,
    });

    factory Price.fromJson(Map<String, dynamic> json) => Price(
        current: Current.fromJson(json["current"]),
        previous: Current.fromJson(json["previous"]),
        rrp: Current.fromJson(json["rrp"]),
        lowestPriceInLast30Days: Current.fromJson(json["lowestPriceInLast30Days"]),
        isMarkedDown: json["isMarkedDown"],
        isOutletPrice: json["isOutletPrice"],
        currency: json["currency"],
        context: json["context"],
        additionalContexts: List<dynamic>.from(json["additionalContexts"].map((x) => x)),
    );

    Map<String, dynamic> toJson() => {
        "current": current.toJson(),
        "previous": previous.toJson(),
        "rrp": rrp.toJson(),
        "lowestPriceInLast30Days": lowestPriceInLast30Days.toJson(),
        "isMarkedDown": isMarkedDown,
        "isOutletPrice": isOutletPrice,
        "currency": currency,
        "context": context,
        "additionalContexts": List<dynamic>.from(additionalContexts.map((x) => x)),
    };
}

class Current {
    double? value;
    String text;

    Current({
        required this.value,
        required this.text,
    });

    factory Current.fromJson(Map<String, dynamic> json) => Current(
        value: json["value"]?.toDouble(),
        text: json["text"],
    );

    Map<String, dynamic> toJson() => {
        "value": value,
        "text": text,
    };
}

class SearchPassMeta {
    bool isPartial;
    bool isSpellcheck;
    List<dynamic> searchPass;
    List<dynamic> alternateSearchTerms;

    SearchPassMeta({
        required this.isPartial,
        required this.isSpellcheck,
        required this.searchPass,
        required this.alternateSearchTerms,
    });

    factory SearchPassMeta.fromJson(Map<String, dynamic> json) => SearchPassMeta(
        isPartial: json["isPartial"],
        isSpellcheck: json["isSpellcheck"],
        searchPass: List<dynamic>.from(json["searchPass"].map((x) => x)),
        alternateSearchTerms: List<dynamic>.from(json["alternateSearchTerms"].map((x) => x)),
    );

    Map<String, dynamic> toJson() => {
        "isPartial": isPartial,
        "isSpellcheck": isSpellcheck,
        "searchPass": List<dynamic>.from(searchPass.map((x) => x)),
        "alternateSearchTerms": List<dynamic>.from(alternateSearchTerms.map((x) => x)),
    };
}
