class Character #base class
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

  def attack #attacks very normally
    "#{@name} attacked for #{@attack} dammage!"
  end

  def self.speed #return speed
    @speed
  end
end

class Rouge < Character #using inheritence to make a new class
    def attack #changes the attack
            "#{@name} the rouge attacked for #{@attack} dammage 5 times!"
    end
end

#does base stuff for hero
character = Character.new("Hero", 1, 2, 3, 4)
puts character.attack() 

puts "The hero's speed is #{character.speed()}"

#now the rouges turn
rouge = Rouge.new("Backstabber", 1, 2, 3, 4)
puts rouge.attack() #attack does something different

#.speed() still works even though it wasn't declared by Rouge
puts "The backstabber's speed is #{character.speed()}"