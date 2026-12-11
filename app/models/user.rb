class User < ApplicationRecord
  # Deviseの機能
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable,
         authentication_keys: [:name]

  # 名前と自己紹介
  validates :name, presence: true, uniqueness: true
  validates :content, length: { maximum: 500 }

  # モデルの関連付け
  has_many :posts, dependent: :destroy
  has_many :favorites, dependent: :destroy
end