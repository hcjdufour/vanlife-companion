# Voie Libre — compagnon de route en van

App web (PWA) pour excursions en van : geolocalisation, recherche de restos/points de vue/spots de nuit selon le temps de route disponible, calcul d'itineraire reel, et navigation via Waze/Google Maps/Plans.

## Stack

- Frontend : HTML/CSS/JS vanilla, une seule page (index.html)
- - Carte : Leaflet + tuiles OpenStreetMap
  - - Authentification & donnees : Supabase (auth email/mot de passe + table spots)
    - - Recherche de lieux : Overpass API (OpenStreetMap)
      - - Calcul d'itineraire : OSRM
        - - Geocodage : Nominatim (OpenStreetMap)
          - - Hebergement : Cloudflare Pages
           
            - ## Configuration Supabase
           
            - - Project URL : https://jfupkleamdcshqyqgstz.supabase.co
              - - Cle anon integree dans index.html
                - - Schema de base dans supabase/schema.sql
                 
                  - ### Anti-pause du projet gratuit
                 
                  - Le workflow .github/workflows/keep-supabase-alive.yml ping le projet chaque semaine. Ajouter les secrets SUPABASE_URL et SUPABASE_ANON_KEY dans Settings > Secrets and variables > Actions.
                 
                  - ## Deploiement sur Cloudflare Pages
                 
                  - 1. Cloudflare Pages > Create a project > Connect to Git
                    2. 2. Selectionner ce repo
                       3. 3. Aucun build necessaire, output directory : /
                         
                          4. ## Installation sur iPhone (PWA)
                         
                          5. Ouvrir l'URL dans Safari > Partager > Sur l'ecran d'accueil
                         
                          6. ## Structure du repo
                         
                          7. - index.html : App complete
                             - - manifest.json : Config PWA
                               - - icons/icon-192.png, icons/icon-512.png
                                 - - supabase/schema.sql
                                   - - .github/workflows/keep-supabase-alive.yml
                                     - 
