local _, addon = ...

addon.Changelog["1.4"] = {
    version_string = "1.4",
    release_date = "2026/12/16",
    header = {
        enUS = {
            title = "Version 1.4 - Readable popovers and a tidier window",
            text = "Version 1.4 gives the window a readability pass and updates the TOC for patch 12.1.7. [Filters], [Order by], [Group by], [Blacklist] and [Changelog] now open as opaque panels over a dimmed background, the open menu stays bright, and interactive highlights share one turquoise accent, with violet kept for the [Disenchantum] name.",
        },
        frFR = {
            title = "Version 1.4 - Panneaux lisibles et fenêtre plus nette",
            text = "La version 1.4 améliore la lisibilité de la fenêtre et met à jour le TOC pour le patch 12.1.7. [Filtres], [Trier], [Grouper], [Liste noire] et [Changelog] s'ouvrent désormais en panneaux opaques sur un fond assombri, le menu ouvert reste lumineux, et les surbrillances partagent un seul accent turquoise, le violet étant réservé au nom [Disenchantum].",
        },
    },
    important = {
        enUS = {},
        frFR = {}
    },
    new = {
        enUS = {},
        frFR = {}
    },
    bugfix = {
        enUS = {
            "A long item name on the [Disenchant] button could overlap the keybind; the label now fits beside it.",
            "The queue help now says to double-click an item, matching how items are added.",
        },
        frFR = {
            "Un nom d'objet long sur le bouton [Désenchanter] pouvait chevaucher le raccourci ; le texte s'adapte désormais à l'espace disponible.",
            "L'aide de la file indique désormais le double-clic, comme pour ajouter un objet.",
        },
    },
    improvement = {
        enUS = {
            "Popovers are opaque and easier to read, with a dimmed background behind them.",
            "Bag, queue and session rows share one alignment, and the session counter no longer truncates.",
            "[Add all], [Clear] and [Reset] look disabled while their list is empty.",
            "The [Disenchant] button only tracks cast progress while casting.",
            "The [Changelog] has clearer headings, highlighted bracket terms and a larger version title.",
            "TOC bump for patch [12.1.7].",
        },
        frFR = {
            "Les panneaux sont opaques et plus lisibles, sur un fond assombri.",
            "Les lignes des sacs, de la file et de la session partagent un même alignement, et le compteur de session n'est plus tronqué.",
            "[Tout ajouter], [Vider] et [Réinitialiser] paraissent inactifs quand leur liste est vide.",
            "Le bouton [Désenchanter] ne suit la progression du sort que pendant l'incantation.",
            "Le [Changelog] a des titres plus clairs, des termes entre crochets surlignés et un titre de version plus grand.",
            "Mise à jour du TOC pour le patch [12.1.7].",
        },
    },
}