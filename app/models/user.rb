class User < ApplicationRecord
  belongs_to :warehouse, optional: true

  has_secure_password

  ROLES = ["admin", "warehouse_manager", "viewer"]

  validates :name, presence: true
  validates :email, presence: true, uniqueness: true
  validates :role, inclusion: { in: ROLES }
  before_validation :normalise_email

  def admin?
    role == "admin"
  end

  def warehouse_manager?
    role == "warehouse_manager"
  end

  def viewer?
    role == "viewer"
  end
 
  private

  def normalise_email
    self.email = email.to_s.strip.downcase
  end

end