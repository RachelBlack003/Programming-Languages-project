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

  def attack(target) #attacks very normally
    puts "#{@name} attacked for #{@attack} dammage!"
    target.takeDammage(@attack)
  end

  def takeDammage(damage)
    puts "   #{@name} received #{damage - @defence} dammage!"
    @hp = @hp - (damage - @defence)
    puts "   #{@name} has #{@hp} left.\n"
  end

  def self.speed #return speed
    @speed
  end

  def getHealth
    return @hp
  end

  def printStats
        puts "Name: #{@name}"
        puts "Total hitpoints: #{@hp}"
        puts "Attack: #{@attack}"
        puts "Defense: #{@defence}"
        puts "Speed: #{@speed}"
  end
end

class Rogue < Character #using inheritence to make a new class
    def initialize(name, hp, attack, defence, speed)
      @name = name
      @hp = hp
      @attack = attack / 2 #Rogue has half attack power but attacks multiple times based on their speed
      @defence = defence
      @speed = speed + 1 #Rogues are faster than base characters
    end

    def attack(target) #changes the attack
        puts "#{@name} the rouge attacked for #{@attack} dammage #{@speed} times!"
        for _ in 1..@speed do
          target.takeDammage(@attack)
        end
    end

    def printStats
        puts "Name: #{@name}"
        puts "Total hitpoints: #{@hp}"
        puts "Attack: #{@attack}. Rogues get -2 attack."
        puts "Defense: #{@defence}"
        puts "Speed: #{@speed} Rogues get +1 speed"
    end
end

class Tank < Character #using inheritence to make a new class
    def initialize(name, hp, attack, defence, speed)
    @name = name
    @hp = hp + 5 #tanks get a boost to health
    @attack = attack
    @defence = defence
    @speed = speed / 2 #tanks are slower
    end
  def printStats
        puts "Name: #{@name}"
        puts "Total hitpoints: #{@hp}. Tanks get +5 hitpoints."
        puts "Attack: #{@attack}"
        puts "Defense: #{@defence}"
        puts "Speed: #{@speed}. Tanks speed is halved."
  end
end

class Paladin < Character #using inheritence to make a new class
    def initialize(name, hp, attack, defence, speed)
    @name = name
    @hp = hp / 2 #Paladins have reduced HP
    @attack = attack
    @defence = defence + 3 #paladins have enhanced defense
    @speed = speed
    end
    def printStats
        puts "Name: #{@name}"
        puts "Total hitpoints: #{@hp}. Paladins hitpoints are halved."
        puts "Attack: #{@attack}"
        puts "Defense: #{@defence}. Paladins get +3 defense."
        puts "Speed: #{@speed}"
    end
end

class Warrior < Character #using inheritence to make a new class
    def initialize(name, hp, attack, defence, speed)
    @name = name
    @hp = hp
    @attack = attack + 2 #Warriors have bonus attack power
    @defence = defence / 2 #Warriors have reduced defense
    @speed = speed
    end
    def printStats
        puts "Name: #{@name}"
        puts "Total hitpoints: #{@hp}"
        puts "Attack: #{@attack}. Warriors get +2 attack."
        puts "Defense: #{@defence}. Warriors defence is halved."
        puts "Speed: #{@speed}"
    end
end
