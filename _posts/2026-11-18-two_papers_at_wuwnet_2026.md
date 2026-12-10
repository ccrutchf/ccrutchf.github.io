---
layout: post
title: Two Papers at WUWNet 2026
subtitle: Underwater imaging and sensing in Hong Kong
cover-img:
thumbnail-img:
share-img:
tags: [fishsense, e4e, wuwnet, calibration, depth estimation]
---

Two of our papers will be at [WUWNet 2026](https://wuwnet.acm.org/2026/), the 20th International Conference on Underwater Networks and Systems, in Hong Kong from December 2 to 5. Both are in the same session, S11: Underwater Imaging and Sensing, on the morning of Friday, December 4 (Hong Kong time). That session follows Ryan Kastner's keynote, "Democratizing Underwater Sensing Systems," so it should be a good morning for underwater cameras. The full schedule is on the [program page](https://wuwnet.acm.org/2026/Program.html).

**[Calibrating an Underwater Camera in Air: Removing the Corrective Optic from a Laser–Camera Rig](/assets/pdfs/Crutchfield2026b%20-%20Calibrating%20an%20Underwater%20Camera%20in%20Air_%20Removing%20the%20Corrective%20Optic%20from%20a%20Laser%20Camera%20Rig.pdf)**<br>
*Christopher L. Crutchfield, Curt Schurgers, and Ryan Kastner. Full paper, 10:00 AM.*

To calibrate a FishSense Lite camera today, you have to take a manufactured checkerboard into a pool. That's a big ask for a volunteer diver. This paper models the camera housing's flat port analytically, so the camera can be calibrated in air, with a target you can build from bricks at home. It also asks whether the corrective wet-mount lens is worth carrying at all. Over the range where a laser–camera rig can actually measure, leaving it off costs about 1.2% at the median.

**[Scaling In-Air Monocular Depth Models for Underwater Environments Using Single-Point Ground Truth](/assets/pdfs/Zhang2026%20-%20Scaling%20in%20Air%20Monocular%20Depth%20Models%20for%20Underwater%20Environments%20Using%20Single%20Point%20Ground%20Truth.pdf)**<br>
*Shuzheng Zhang, Christopher L. Crutchfield, Sijan Shrestha, Curt Schurgers, and Ryan Kastner. Short paper, 10:36 AM.*

Shuzheng's paper starts from a useful observation. Depth models trained on land, like Depth Anything 3 and Depth Pro, still get the relative shape of an underwater scene right, even through backscatter and murky water. What they get wrong is the scale. A single known depth, like the one a laser dot gives you, is enough to fix that. The paper trains a small scale predictor on a ConvNeXt backbone to recover metric depth from that one point, at a fraction of the cost of retraining the whole model, and evaluates it on the SeaThru dataset.
