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
         @attack = @attack / 2 #Rogue has half attack power but attacks multiple times based on their speed
        "#{@name} the rouge attacked for #{@attack} dammage #{@speed} times!"
    end
    def speed #changes the speed
        @speed = @speed + 1 #Rogues are faster than base characters
    end
end

class Tank < Character #using inheritence to make a new class
    def hp #changes the hp
        @hp = @hp + 5 #tanks have bonus HP
    end  
    def speed #changes the speed
        @speed = @speed / 2 #tanks are slower to balance their high HP
    end
end

class Paladin < Character #using inheritence to make a new class
    def defense #Paladins have enhanced defense
        @defence = @defence + 3 #Paladins have bonus defense
    end
    def hp #Paladins have reduced HP
        @hp = @hp / 2 #Paladins have reduced HP
    end
end

class Warrior < Character #using inheritence to make a new class
    def attack #Warriors have a standard attack
            @attack = @attack + 2 #Warriors have bonus attack power
            "#{@name} the warrior attacked for #{@attack} dammage!"
    end
    def defence #Warriors have reduced defense
        @defence = @defence / 2 #Warriors have reduced defense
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

#now the tanks turn
tank = Tank.new("Ironclad", 1, 2, 3, 4)
puts tank.attack() #attack roughly the same as base character
puts "The ironclad's speed is #{tank.speed()}"

#now the paladins turn
paladin = Paladin.new("Guardian", 1, 2, 3, 4)
puts paladin.attack() #attack roughly the same as base character
puts "The guardian's speed is #{paladin.speed()}"

#now the warriors turn
warrior = Warrior.new("Braveheart", 1, 2, 3, 4)
puts warrior.attack() #attack roughly the same as base character
puts "The braveheart's speed is #{warrior.speed()}"
