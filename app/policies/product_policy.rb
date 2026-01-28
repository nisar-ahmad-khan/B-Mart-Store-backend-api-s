class ProductPolicy < ApplicationPolicy
  def index?
    true
  end

  def show?
    true
  end

  def create?
    user.present? && (user.admin? || user.vendor?)
  end

  def update?
    user.present? && (user.admin? || user.vendor?)
  end

  def destroy?
    user.present? && (user.admin? || user.vendor?)
  end

  class Scope < Scope
    def resolve
      if user&.admin?
        scope.all
      elsif user&.vendor?
        scope.where(user_id: user.id)
      else
        scope.where(active: true)
      end
    end
  end
end
