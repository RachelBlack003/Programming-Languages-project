require_relative 'classes'

#Todo: improve dialog
#have both classes stats printed before the gameplay loop to make the game make more sense

#Program flow:
#Call main
#-> call initializePlayer
#-> plug the player and enemy into the main gameplay loop
#-> gameplay loop checks if the game has ended (player or enemy has no health)
#-> then it uses the turn queue to determine the next character to go
#-> the attack the other
#
#Repeat until one dies

$pointsToSpend = 10

def initializePlayer #first thing that runs
  # Returns:
  #   playerChar, enemy classes
  
  puts "Please enter your name:"
  name = gets.chomp
  puts "Hello, #{name}!"

  puts "Please select your class:\n(P)aladin, (T)ank, (W)arrior, and (R)ogue"
  classInput = gets.chomp.downcase

  #Player decides the class
  if ["p", "t", "w", "r"].include?(classInput)
  else
    raise InvalidInput "Input not valid"
  end

  puts "Now it's time to choose your stats!"

  puts "Total points available to spend: #{$pointsToSpend}"

  puts "\nPlease select your health stat:"

  health = gets.chomp

  begin
    health = Integer(health)
    puts "You have #{$pointsToSpend - health} points left to spend."
  rescue ArgumentError
    raise InvalidInput, "Health must be a valid integer"
  end

  puts "\nPlease select your attack stat:"

  attack = gets.chomp

  begin
    attack = Integer(attack)
    puts "You have #{$pointsToSpend - health - attack} points left to spend."
  rescue ArgumentError
    raise InvalidInput, "Attack must be a valid integer"
  end

  puts "\nPlease select your defence stat:"

  defense = gets.chomp

  begin
    defense = Integer(defense)
    puts "You have #{$pointsToSpend - health - attack - defense} points left to spend."
  rescue ArgumentError
    raise InvalidInput, "Defence must be a valid integer"
  end

  puts "\nPlease select your speed stat:"

  speed = gets.chomp

  begin
    speed = Integer(speed)
    puts "You have #{$pointsToSpend - health - attack - defense - speed} points left to spend."
  rescue ArgumentError
    raise InvalidInput, "Speed must be a valid integer"
  end

  if (health + attack + defense + speed) > $pointsToSpend
        raise CharacterTooPowerful, "Your character cannot have that high of stats, sorry."
  else
    if classInput == "p"
      player = Paladin.new(name, health, attack, defense, speed)
    elsif classInput == "t"
      player = Tank.new(name, health, attack, defense, speed)
    elsif classInput == "w"
      player = Warrior.new(name, health, attack, defense, speed)
    elsif classInput == "r"
      player = Rogue.new(name, health, attack, defense, speed)
    else
      raise ClassInputError, "Something went wrong with the class input."
    end

    enemy = Character.new("Enemy", 5, 2, 1, 2)

    return player, enemy
  end

  #NOT FINISHED
  puts "The rest is not implemented yet."
end

def gameplayLoop(player, enemy) #ones we have characters, the gameplay

  sleep 2
  #loop starts
  turnQueue = TurnQueue.new(player, enemy)

    while not endGame?(player, enemy)
      if turnQueue.getNextInTurn == player
        player.attack(enemy)
      else
        enemy.attack(player)
      end
      puts "\n-------------------------\n"
      sleep 1.5
      puts "Press enter to continue to next turn."
      _ = gets.chomp
      sleep 0.5
    end
end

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
  def getNextInTurn
    if @turnQueue.first.speed > @speedOfLast
      @speedOfLast += 1
      return @turnQueue.first
    else
      nextToMove = @turnQueue.shift
      @turnQueue = @turnQueue.push(nextToMove)
      @speedOfLast = nextToMove.speed
      return nextToMove
    end
  end
end

def endGame?(player, enemy) #checks and handles if game is ended
    if enemy.getHealth < 1
      puts "Your opponent fell..."
      sleep 1.2
      puts "Congrats! You won!!!"
      return true
    elsif player.getHealth < 1
      puts "You took a fatel blow..."
      sleep 1.2
      puts "You lost."
      return true
    else
      return false
    end
end

def main #does all of the stuff
    player, enemy = initializePlayer()

    sleep 2
    puts ""

    puts "Your character stats:\n"
    sleep 1
    player.printStats
    sleep 8

    puts ""

    puts "Your opponents stats:\n"
    sleep 1
    enemy.printStats
    sleep 8
    puts "\n***BEGIN COMBAT***\n"

    gameplayLoop(player, enemy)
end



main