Config = {}

-- Display duration in ms / Czas wyświetlania w ms
Config.DisplayDuration = 4500

-- Zone poll interval in ms / Co ile ms sprawdzać zmianę strefy
Config.CheckInterval = 1200

-- Position: 'top-left', 'top-right', 'top-center' / Pozycja na ekranie
Config.Position = 'top-center'

Config.ShowGameTime = true
Config.ShowStreet = true

Config.DefaultStatus = {
    label = 'PUBLIC AREA',
    color = '#F5B041'
}

-- GTA zone codes / Kody stref GTA: https://docs.fivem.net/natives/?_0xCD90657D4C30E1CA
Config.Zones = {
    ['VESP'] = { label = 'Vespucci Beach', status = 'BEACHFRONT', color = '#38BDF8' },
    ['VINE'] = { label = 'Vinewood', status = 'HIGH SOCIETY', color = '#F5B041' },
    ['DAVI'] = { label = 'Davis', status = 'HIGH CRIME', color = '#EF4444' },
    ['SANDY'] = { label = 'Sandy Shores', status = 'COUNTY', color = '#F97316' },
    ['PALETO'] = { label = 'Paleto Bay', status = 'SAFEZONE', color = '#22C55E' },
    ['AIRP'] = { label = 'LSIA Airport', status = 'RESTRICTED', color = '#EAB308' }
}
