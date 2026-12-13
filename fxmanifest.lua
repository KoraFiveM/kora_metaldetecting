fx_version 'cerulean'
game 'gta5'
lua54 'yes'

files {
    'locales/*.lua',
}

name 'kora_metaldetecting'
author 'Kora'
version '1.0.0'
description 'Kora metal detecting with kora_lib minigames and kora_skills progression'

dependencies {
    'kora_core',
    'kora_inventory',
    'kora_lib',
    'kora_skills',
}

shared_scripts {
    '@kora_lib/init.lua',
    '@kora_core/init.lua',
    'shared/config.lua',
}

server_scripts {
    'server/main.lua',
}

client_scripts {
    'client/main.lua',
    'client/catalog.lua',
    'client/shop.lua',
}

server_script 'server/kora_versioncheck.lua'
