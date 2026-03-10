-- =============================================================
-- FILE: counter.vhd
-- DESC: A simple 4-bit up-counter
--
-- Every time the clock ticks (rising edge), the counter
-- increments by 1. When it reaches 15 (1111 in binary),
-- it wraps back around to 0 automatically.
--
-- PORTS:
--   clk   : Clock signal — drives all timing
--   rst   : Reset — forces counter back to 0 when high
--   count : 4-bit output showing the current count value
-- =============================================================

-- The "library" and "use" lines import standard VHDL packages.
-- ieee.std_logic_1164 gives us std_logic (single bit: 0, 1, Z, X...)
-- ieee.numeric_std gives us unsigned arithmetic (so we can do count + 1)
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;


-- The ENTITY describes the "black box" interface —
-- what goes in and what comes out. Think of it as the chip's pin diagram.
entity counter is
  port (
    clk   : in  std_logic;           -- Clock input (1 bit)
    rst   : in  std_logic;           -- Synchronous reset (1 bit), active-high
    count : out std_logic_vector(3 downto 0)  -- 4-bit output (bits 3,2,1,0)
  );
end entity counter;


-- The ARCHITECTURE describes the actual behavior inside the black box.
-- "rtl" is a conventional name meaning Register Transfer Level.
architecture rtl of counter is

  -- We need an internal signal to hold the current count value.
  -- We can't read back an "out" port directly in VHDL-93, so we use
  -- an internal signal and then assign it to the output at the end.
  signal count_reg : unsigned(3 downto 0) := (others => '0');
  --                 ^^^^^^^^              ^^^^^^^^^^^^^^^^^^^^^
  --                 4-bit unsigned type   initialise to 0000

begin

  -- This is a PROCESS — a block of code that runs whenever
  -- something in the sensitivity list changes.
  -- Here: "clk" is in the list, so this runs on every clock edge.
  process(clk)
  begin

    -- We only want to act on the RISING edge of the clock
    -- (the moment it transitions from 0 → 1).
    if rising_edge(clk) then

      if rst = '1' then
        -- If reset is high, force the counter back to zero.
        count_reg <= (others => '0');  -- (others => '0') means all bits = 0

      else
        -- Otherwise, add 1 to the counter.
        -- unsigned wraps automatically: 1111 + 1 = 0000
        count_reg <= count_reg + 1;

      end if;

    end if;
  end process;

  -- Connect the internal signal to the output port.
  -- std_logic_vector() converts unsigned → std_logic_vector for the port.
  count <= std_logic_vector(count_reg);

end architecture rtl;
