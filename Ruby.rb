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
end

class Tank < Character #using inheritence to make a new class
    def initialize(name, hp, attack, defence, speed)
    @name = name
    @hp = hp + 5
    @attack = attack
    @defence = defence
    @speed = speed / 2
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

tank = Tank.new("Ironclad", 1, 2, 3, 4)
puts tank.attack() #attack roughly the same as base character
puts "The ironclad's speed is #{tank.speed()}"

# def insert_by_speed(queue, entry)
#   return [entry] if queue.empty?
#   return [entry] + queue if entry[1] >= queue.first[1]

#   [queue.first] + insert_by_speed(queue.drop(1), entry)
# end

# def make_speed_queue(characters)
#   return [] if characters.empty?

#   queue = make_speed_queue(characters.drop(1))
#   character = characters.first
#   insert_by_speed(queue, [character, character.speed])
# end

# speed_queue = make_speed_queue([character, rouge, tank])
# 
# puts "Speed queue (fastest first):"
# speed_queue.each do |fighter, fighter_speed|
#   puts "#{fighter.name}: speed #{fighter_speed}"
# end
# 

class TurnQueue 
  #keeps track of the turn order. A player with twice
  #the speed of the enemy should move twice as often
  #
  #Keeps a list with JUST the player and enemy. The one at the
  #front of the list moves next
  #
  #After, the one that just moved will go first if it's speed
  #is high enough
  #
  #Otherwise it will go to the back of the list and the speedOfLast
  #will be set to the new one in the back
  #
  #Each turn, speedOfLast increments by 1, to keep track of how long
  #It's been since the character moved.
  attr_reader :player
  attr_reader :enemy
  attr_accessor :turnQueue
  attr_accessor :speedOfLast


  def initialize(player, enemy)
    @player = player
    @enemy = enemy

    if player.speed() > enemy.speed()
      @turnQueue = [player, enemy]
      @speedOfLast = enemy.speed() + 1
    else
      @turnQueue = [enemy, player]
      @speedOfLast = player.speed() + 1
    end
  end

#call this whenever you want to figure out who is next. It will
#return the whole character class.
  def getNextInTurn()
    if @turnQueue.first.speed > @speedOfLast
      @speedOfLast += 1
      return @turnQueue.first
    else
      nextToMove = @turnQueue.shift
      @turnQueue = @turnQueue.push(nextToMove)
      @speedOfLast = nextToMove.speed + 1
      return nextToMove
    end
  end
end

turnQueue = TurnQueue.new(tank, rouge) 
puts "Speed of tank: #{tank.speed}"
puts "#{turnQueue.getNextInTurn.name}"
puts "#{turnQueue.getNextInTurn.name}"
puts "#{turnQueue.getNextInTurn.name}"
puts "#{turnQueue.getNextInTurn.name}"
puts "#{turnQueue.getNextInTurn.name}"
puts "#{turnQueue.getNextInTurn.name}"
puts "#{turnQueue.getNextInTurn.name}"
