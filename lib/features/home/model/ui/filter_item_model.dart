class FilterItemModel {
  String? name;
  List<String>? subItems;

  FilterItemModel({
    this.name,
    this.subItems,
  });

  static FilterItemModel initData() => FilterItemModel(
        name: "",
        subItems: [],
      );
}
