# GeneralUser GS for Kiri

[GeneralUser GS](https://www.schristiancollins.com/generaluser) by S. Christian Collins is a General MIDI and Roland GS compatible SoundFont bank (261 instrument presets, 13 drum kits,
about 31 MB of memory). The licence allows use in software projects and packaging of the bank; it asks not to link its download files directly (so the package script takes the file
from one pinned commit of the project's GitHub repository and checks its SHA-256) and says that the origin of some of the samples cannot be vouched for 100 %. The licence text is in
the package (`data/licenses/GeneralUser GS License`, `documentation/packages/generaluser_gs`).

```sh
./package.sh          # run on Haiku; makes ./out/generaluser_gs-<version>-<revision>-any.hpkg
```

The package is data only (architecture `any`): `data/synth/GeneralUser-GS.sf2`. Haiku looks for SoundFonts there (the Midi preferences list it), and **SEN Flow** loads it by itself
when it is present (a file `GeneralUser*.sf2` in a `synth` data folder), without changing the SoundFont that the user chose in the Midi preferences for the rest of the system. Without it,
Flow plays with the SoundFont of Haiku (`timgmsoundfont`).
