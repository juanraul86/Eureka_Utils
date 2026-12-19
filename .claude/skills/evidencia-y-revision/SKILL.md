---
name: evidencia-y-revision
description: "Usar al entregar o dar por terminada cualquier tarea en Eureka_Utils: nada se da por hecho sin evidencia y quien implementa no revisa su propio trabajo."
---

# Evidencia y revisión independiente

## 1. Nada se da por hecho sin evidencia
- No escribas «hecho», «funciona», «corregido» o «probado» sin la prueba: salida de `Tests/Run-Tests.ps1`, resultado de GitHub Actions, log, captura o cifra medida.
- Si algo no se ha podido ejecutar, dilo con esas palabras: «sin ejecutar las pruebas (necesitan Windows)», «solo sintaxis comprobada», «sin probar en un equipo real».
- Las cifras van con su origen. Una estimación se marca como estimación.
- Antes de entregar: ¿qué he afirmado? ¿Dónde está la prueba de cada cosa?

## 2. Quien implementa no revisa su propio trabajo
- La revisión la hace el agente `revisor-eureka` en un contexto nuevo, lanzada por quien coordina, no por quien escribió el cambio.
- Lo de núcleo, seguridad o que modifica el equipo: revisión hasta APROBADO. Lo menor (textos, documentación): una vuelta.

## 3. Sin gasto de más
Esta skill no añade pasos caros: solo exige decir con qué se ha comprobado cada cosa. Lee poco (índice, `grep`, secciones), agrupa tareas y usa el modelo más barato que sirva.
