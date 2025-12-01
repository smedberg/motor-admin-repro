module Motor
  class Ability
    include CanCan::Ability

    def initialize(user, _request)
      can :manage, :all
      can :read, Customer, [:lifetime_value]
    end
  end
end