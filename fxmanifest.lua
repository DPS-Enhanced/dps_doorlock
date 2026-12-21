--[[ FX Information ]] --
fx_version 'cerulean'
use_experimental_fxv2_oal 'yes'
lua54 'yes'
game 'gta5'

--[[ Resource Information ]] --
name 'dps_doorlock'
-- The ox_doorlock release this build is made from. The DPS build's own number is the line under it.
version      '1.23.0'
dps_version '1.1.0'
license 'GPL-3.0-or-later'
author 'DPS Enhanced, built on ox_doorlock by Overextended'
repository 'https://github.com/DPS-Enhanced/dps_doorlock'
description 'The DPS door lock, for FiveM for GTAV Enhanced. Built on ox_doorlock by Overextended.'

-- Every other resource asks for this one by the name ox_doorlock.
provide 'ox_doorlock'

--[[ Manifest ]] --
shared_scripts {
    '@ox_lib/init.lua',
    'config.lua',
    'shared/answers.lua',
}

client_scripts {
    'client/main.lua',
    'client/utils.lua',
}

server_scripts {
    '@oxmysql/lib/MySQL.lua',
    'server/main.lua',
}

ui_page 'web/build/index.html'

files {
    'web/build/index.html',
    'web/build/**/*',
    'locales/*.json',
    'textures/*.png',
    'audio/data/oxdoorlock_sounds.dat54.rel',
    'audio/dlc_oxdoorlock/oxdoorlock.awc',
}

data_file 'AUDIO_WAVEPACK' 'audio/dlc_oxdoorlock'
data_file 'AUDIO_SOUNDDATA' 'audio/data/oxdoorlock_sounds.dat'

dependencies {
    'oxmysql',
    'ox_lib',
}

ox_libs {
    'locale',
    'table',
}
