
// SaveSystem.dm - Handles .sav file persistence
// Replaces previous SQL database system

mob
    var/tmp/save_cooldown = 0

    // Define what gets saved
    Write(savefile/F)
        ..()
        
        // Save coordinates
        F["saved_x"] << x
        F["saved_y"] << y
        F["saved_z"] << z
        
        // Save core stats
        F["house"] << house
        F["level"] << level
        F["exp"] << exp
        F["gold"] << gold
        
        // Save lists
        F["spells"] << known_spells
        F["inventory"] << inventory_list
        F["quests_active"] << quests_active
        F["quests_completed"] << quests_completed
        F["pets"] << pets
        
        // Add other variables here as needed

    // Define what gets loaded
    Read(savefile/F)
        ..()
        
        // Read stats back
        F["house"] >> house
        F["level"] >> level
        F["exp"] >> exp
        F["gold"] >> gold
        
        // Read lists back
        F["spells"] >> known_spells
        F["inventory"] >> inventory_list
        F["quests_active"] >> quests_active
        F["quests_completed"] >> quests_completed
        F["pets"] >> pets

    proc/Save()
        if(save_cooldown > world.time) return
        save_cooldown = world.time + 100 // 10 seconds cooldown
        
        if(!ckey) return
        
        var/first_letter = copytext(ckey, 1, 2)
        var/save_path = "saves/[first_letter]/[ckey].sav"
        
        var/savefile/F = new(save_path)
        Write(F)

    proc/AutoSave()
        if(client)
            Save()
            spawn(3000) AutoSave() // Save every 5 minutes

    Logout()
        Save()
        ..()

// Hook into Login/Logout in Login.dm or here if replaced
