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

  def light_diagram_to_i
    light_diagram.gsub(/#/, '1').gsub(/\./, '0').to_i(2)
  end

  def wiring_schematics_to_i

    wiring_schematics.map do |schem|
      s = blank_diagram
      schem.each {|i| s[i] = '1'}
      s.to_i(2)
    end
  end

  def fewest_button_presses
    result = light_diagram_to_i
    buttons = wiring_schematics_to_i

    i = 1

    while true
      buttons.combination(i).to_a.each do |presses|
        return i if presses.inject(0) {|p, v| p ^ v }  == result
      end

      i += 1
    end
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

puts machines.map(&:fewest_button_presses).sum
