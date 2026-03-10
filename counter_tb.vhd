-- =============================================================
-- FILE: counter_tb.vhd
-- DESC: Testbench for the simple up-counter
--
-- A testbench is NOT real hardware — it has no ports.
-- It exists only for simulation. It:
--   1. Instantiates the design under test (DUT)
--   2. Generates a clock signal
--   3. Applies stimulus (reset, then free-run)
--   4. You watch the waveform in ModelSim to verify behaviour
-- =============================================================

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;


-- Testbenches always have an EMPTY entity — no pins, no ports.
entity counter_tb is
end entity counter_tb;


architecture sim of counter_tb is

  -- -------------------------------------------------------
  -- 1. Declare local signals to connect to the DUT's ports
  -- -------------------------------------------------------
  signal clk   : std_logic := '0';  -- Start clock at 0
  signal rst   : std_logic := '0';  -- Start with reset de-asserted
  signal count : std_logic_vector(3 downto 0);

  -- -------------------------------------------------------
  -- 2. Define the clock period as a constant
  --    10 ns → 100 MHz clock. Easy to change here.
  -- -------------------------------------------------------
  constant CLK_PERIOD : time := 10 ns;

begin

  -- -------------------------------------------------------
  -- 3. Instantiate the Device Under Test (DUT)
  --    This wires our local signals to counter's ports.
  -- -------------------------------------------------------
  DUT : entity work.counter
    port map (
      clk   => clk,
      rst   => rst,
      count => count
    );


  -- -------------------------------------------------------
  -- 4. Clock generator process
  --    Runs forever (no sensitivity list = free-running).
  --    Toggles clk every half-period → square wave.
  -- -------------------------------------------------------
  clk_gen : process
  begin
    clk <= '0';
    wait for CLK_PERIOD / 2;  -- Low for 5 ns
    clk <= '1';
    wait for CLK_PERIOD / 2;  -- High for 5 ns
    -- Loop repeats forever
  end process;


  -- -------------------------------------------------------
  -- 5. Stimulus process — applies test inputs over time
  -- -------------------------------------------------------
  stimulus : process
  begin

    -- == PHASE 1: Apply reset ==
    -- Hold reset high for 3 full clock cycles.
    -- Counter should stay at 0000 throughout.
    rst <= '1';
    wait for CLK_PERIOD * 3;

    -- == PHASE 2: Release reset, let counter run ==
    -- Counter should now increment: 0, 1, 2, 3 ... 15, 0, 1 ...
    rst <= '0';
    wait for CLK_PERIOD * 20;  -- Watch it count for 20 cycles

    -- == PHASE 3: Assert reset mid-count ==
    -- Counter should immediately snap back to 0 on next clock edge.
    rst <= '1';
    wait for CLK_PERIOD * 2;

    -- == PHASE 4: Release and count again ==
    rst <= '0';
    wait for CLK_PERIOD * 10;

    -- == Done ==
    -- Tell ModelSim the simulation is finished.
    -- "report" prints a message in the transcript window.
    report "Simulation complete!" severity note;

    -- This stops the simulation cleanly.
    wait;

  end process;

end architecture sim;
