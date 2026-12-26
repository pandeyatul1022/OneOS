sleep 20
busctl --user call org.kde.plasmashell /PlasmaShell org.kde.PlasmaShell evaluateScript s 'panels().forEach(function(p){p.widgets().forEach(function(w){if(w.type=="org.kde.plasma.kickoff"){w.currentConfigGroup=["General"];w.writeConfig("icon","/usr/share/pixmaps/oneos-ring.png");w.writeConfig("menuLabel","OneOS");w.reloadConfig()}})})'
