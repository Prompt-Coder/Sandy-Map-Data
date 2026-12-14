fx_version "cerulean"
games { 'gta5', 'gta5enhanced' }

author 'Prompt Mods'
description 'Christmas+Roads+Downtown+Flywheels+Firestation2+Hospital2+Joshua+Uni+Corner+Apts+Gym+Hornys+Bank+Market+Motel+Gas+Mechanic+Church+Dealer+Cityhall+Houses1+Trainstation+Marina+Boathouse+Sheriff+Airfield'
version '1.0.0'

this_is_a_map 'yes'

escrow_ignore {
    'stream_enhanced/**'
}

-- scripts --
lua54 'yes'

data_file 'DLC_ITYP_REQUEST' 'stream_enhanced/prompt_props/prompt_sandy_props.ytyp'

client_scripts {
    'client.js',
    'prompt_sandy_lod/zones.lua',
    'prompt_sandy_lod/client.lua'
}

server_scripts{
    'sv_MapDataHandler.lua',
    'server.js'
}
