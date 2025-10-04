class ProfileDataModel {
  num id;
  String firstName;
  String lastName;
  String email;
  String status;
  dynamic featuredImageId;
  String role;
  dynamic deletedAt;
  String createdAt;
  String updatedAt;

  ProfileDataModel(this.id, this.firstName, this.lastName, this.email,
      this.status, this.featuredImageId, this.role, this.deletedAt,
      this.createdAt, this.updatedAt);

}
class DeleteAccountModel {
  DeleteAccountModel(
    this.delete);
  String delete;

}