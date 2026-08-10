Not currently working.

Trying to get OrangeFox working on the XT2429-1 version of the Motorola Edge 50 Fusion. Codename Cusco, SoC SM7435 "parrot". Device is Virtual AB with recovery partition.

Had help from some robo friends to check some stuff, still isnt working however. Currently Hangs on the splashscreen, logs mention unable to mount data/ and some key related thing by Dmesg, so probably some blobs are missing from the tree i put together.

The files used for the device tree were obtained with the XT2429-1 Android 16 rom from Lol inet.

Look at https://gitlab.com/OrangeFox/device/garnet if you want to see a working "sibling". IE also parrot.

Not sure if ill finish it.

Copyright:

```
 /*
 *  Copyright (C) 2024 The OrangeFox Recovery Project
 *
 * This program is free software: you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation, either version 3 of the License, or
 * (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program.  If not, see <http://www.gnu.org/licenses/>.
 *
 */
```
