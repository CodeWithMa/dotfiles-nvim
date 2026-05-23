require('onedark').setup {
    style = 'darker',
    colors = {
        -- black was 0x0e1013 and I made it all 0. I substracted the same amount from the other colors:
        -- in python: hex(0xe8c88c - 0x0e1013) returns the new color
        black = "#111316",
        bg0 = "#000000",
        bg1 = "#1a1c21",
        bg2 = "#22262c",
        bg3 = "#24262e",
        bg_d = "#0a0b0d",
        bg_blue = "#539fdc",
        bg_yellow = "#dab879"
    }
}
require('onedark').load()
