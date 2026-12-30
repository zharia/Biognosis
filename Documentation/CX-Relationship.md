# Relationship to Computational Xenobiology

## Purpose

[Computational Xenobiology (CX)](https://github.com/zharia/computational-xenobiology) investigates biological systems in computational universes, including forms and mechanisms that may not have terrestrial analogues. Biognosis develops reusable mathematical and scientific foundations.

## Division of responsibility

| Concern | Biognosis | Computational Xenobiology |
|---|---|---|
| General mathematical abstractions | Primary responsibility | Consumer and source of questions |
| Scientific literature and evidence policy | Shared foundation | Domain-specific evidence and references |
| General systems, dynamics and information | Reusable formal foundations | Applies and stress-tests abstractions |
| Xenobiological hypotheses | Only when generalisable | Primary research responsibility |
| Computational-universe models | General principles where reusable | Primary implementation and experimentation |
| Lean biological library | BioLib | May depend on BioLib |

## Dependency principle

CX-specific assumptions must not silently enter BioLib's general abstractions. A concept discovered through CX may be promoted into Biognosis when it has a clear general mathematical interpretation and is useful beyond the originating model.

CX implementation details—simulation engines, visualisation and experiment infrastructure—remain in CX unless a clear cross-project reuse case emerges.

## Research feedback loop

1. CX identifies a scientific or mathematical question.
2. Map it to existing BioLib abstractions and literature.
3. Specify any missing general principle as a bounded research task.
4. Develop and review the reusable result in Biognosis.
5. Apply it to CX models where useful.
6. Feed findings back into the evidence register with limitations intact.

## Current connection

CX work on systems, information, communication, dynamics, energy constraints, emergent organisation and multidimensional computational substrates may provide demanding test cases. This does not imply these concepts are already formalised or that every CX hypothesis is scientifically established.
