class Machine
  attr_accessor :light_diagram
  attr_accessor :wiring_schematics
  attr_accessor :joltage_requirements

  def initialize
    @wiring_schematics = []
    @joltage_requirements = []
  end

  def blank_diagram
    "0" * light_diagram.size
  end

  def joltage_requirements_to_i
    joltage_requirements.join('').to_i
  end

  def wiring_schematics_to_i
    wiring_schematics.map do |schem|
      s = blank_diagram
      schem.each {|i| s[i] = '1'}
      s.to_i
    end
  end

  def fewest_button_presses
    result = joltage_requirements_to_i
    buttons = wiring_schematics_to_i.sort.reverse

    find_press_combos(result, buttons)
  end

  def find_press_combos(target, buttons)
    return -1 if buttons.size == 0

    puts buttons.inspect
    puts target
    button = buttons[0]
    remaining_buttons = buttons[1..-1]

    max_presses = target / button
puts "max_presses #{max_presses} for #{button}"
    max_presses.downto(1) do |i|
      remainder = target % (i * button)

      return i if remainder == 0

      other_presses = find_press_combos(remainder, remaining_buttons)

      if other_presses > 0
        return other_presses + i
      end
    end

    find_press_combos(target, remaining_buttons)
  end
end

machines = []

$stdin.each_line do |line|
  line.chomp!

  next if line.size == 0

  machine = Machine.new
  line.split(/ /).each do |input|
    case input[0]
    when '['
      machine.light_diagram = input.match(/\[(.*)\]/)[1]
    when '('
      machine.wiring_schematics << input.match(/\((.*)\)/)[1].split(/,/).map(&:to_i)
    when '{'
      machine.joltage_requirements << input.match(/\{(.*)\}/)[1].split(/,/).map(&:to_i)
    end
  end

  machines << machine
end

puts machines.map(&:fewest_button_presses).inspect
#puts machines.map(&:fewest_button_presses).sum

