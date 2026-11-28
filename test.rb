class Character
  attr_accessor :name
  attr_accessor :hp
  attr_accessor :attack
  attr_accessor :defence
  attr_accessor :speed

  def initialize(name, hp, attack, defence, speed)
    @name = name
    @hp = hp
    @attack = attack
    @defence = defence
    @speed = speed
  end

  def attack
    "#{@name} attacked for #{@attack} dammage!"
  end

  def self.speed
    @speed
  end
end

character = Character.new("Hero", 1, 2, 3, 4)
puts character.attack() 