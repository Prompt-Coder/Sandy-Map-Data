fx_version "cerulean"
games { 'gta5' }
 
author 'Prompt Mods'
description 'Houses1+Trainstation+Marina+Boathouse+Sheriff+Hospital+Airfield+Firestation+Cityhall'
version '1.0.0'
 
this_is_a_map 'yes'
 
escrow_ignore {
    'stream/**'
}
 
-- scripts --
lua54 'yes'

data_file 'DLC_ITYP_REQUEST' 'stream/prompt_props/prompt_sandy_props.ytyp'
 
server_scripts{
    'sv_lodlights.lua',
    'sv_MapDataHandler.lua'
}
