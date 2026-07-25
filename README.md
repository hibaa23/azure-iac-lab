\## Manuel vs Terraform — retour d'expérience



| Critère                     | Manuel (portail/CLI)                          | Terraform                                   |

|------------------------------|------------------------------------------------|------------------------------------------------|

| Temps de déploiement          | \~1h (avec débogage région + capacité SKU)      | \~1min30 (une seule commande `terraform apply`) |

| Temps de suppression           | Quelques secondes (`az group delete --no-wait`, asynchrone, pas de confirmation visible) | \~2 min (`terraform destroy`, séquentiel, avec confirmation à chaque ressource) |

| Nombre de commandes             | \~10 commandes distinctes à taper et enchaîner   | 1 commande (`terraform apply`)                 |

| Erreurs rencontrées              | Policy de région (`RequestDisallowedByAzure`) + capacité SKU indisponible (`SkuNotAvailable`) à déboguer manuellement, une par une | 0 erreur — la configuration correcte (région + taille de VM) a été directement injectée dans `variables.tf` grâce aux leçons apprises en manuel |

| Reproductibilité                 | Faible — dépend de la mémoire et de la rigueur de la personne | Totale — même résultat garanti à chaque exécution |

| Documentation de l'infra          | Manuelle, à écrire à part (`MANUAL\_SETUP.md`)  | Le code (`main.tf`) \*\*est\*\* la documentation   |

| Nettoyage / suppression           | Manuel, une ressource dépend de l'ordre logique | `terraform destroy` gère automatiquement l'ordre de suppression (dépendances) |

| Passage à l'échelle (ex: 10 VMs)  | Répétitif, source d'erreurs à chaque répétition | Une variable `count` ou `for\_each`, zéro effort supplémentaire |



\*\*Le point le plus marquant\*\* : les deux erreurs rencontrées en manuel (policy de région Azure for Students limitée à `swedencentral`, et capacité `SkuNotAvailable` sur plusieurs tailles de VM avant de trouver `Standard\_B2ats\_v2`) auraient été tout aussi bloquantes avec Terraform — mais une fois comprises et corrigées une seule fois dans `variables.tf`, elles ne se reproduisent plus jamais. Le manuel demande de se souvenir de la solution à chaque nouvelle tentative ; Terraform l'encode une fois pour toutes.

