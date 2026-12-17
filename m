Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512924;
	b=0Nw93cBWaf1RdrgcaRflYZLYucMy2lRkf9qO49rbE0o0bbnhqRYfJQ0b6xkNb0PU/KLW
	 MUUsZeUFGXI/5AkJ+wgvSGl2vMj/Ah+/CKkSB+zA0wdhj06YVvZ3BvtraMCbV21faZQGe
	 4h7FlCTjl7O39Kbj7XEleF5HxOI3Vp5jrgKPN3ah11rnk/IiSMjTG2lfhP/pCU6158mBN
	 5Nt1Uvpsv+gwxNacITAXi0R3WJNDSmNnAJz8M2Zij8CbkWRybnqV8K9WlUY7atZZpVDFT
	 OMvh2mjKUV0D8umrR/qiLl76dBi6RZfRkcAvJwPlzaABb1etHfXv/OoNM1B7XIc8g9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512924;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=CVJILzRLjrP64u4rQADMYcKm6A1Xk0oAbF/LAxSSsjY=;
	b=vpR8iJ9xMGykSoyWDtkfj2u5+V2wtOh/dKCTN4BGVx9y69KtOMXsR5g1q2F7sHCNEnwO
	 EH5Tx7OM80jmwvADb41fT5M1zEhcPGPgbuojnu1PuViz78bkugBszS/+0t2qGfNVab5+j
	 coMr3Fy/FN+Fu5oJ4HxIZ9rGUH7ew3h0UqIUavwNtamQykgHSb+le5lcrd6KYpyVdZDEB
	 0lRNdYOmOfqRq9JIPskcQe5Xk6krmHewjzoQdI1+R1uaL0/l84Sd66XYTrvKIOi8D1CJ3
	 ap2Fb05fI5Si7wmWxHTl7ZkWFUtrM9wPS4WnlGQk0ghqt2Iev0ZlmTiFM8Dz7z9hmGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=KoHjqfvV;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B439D606A31D;
	Thu, 17 Dec 2026 13:08:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B439D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=KoHjqfvV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797512921;
	bh=GdDjNYWbQTW2VgfOsZotMTYbsXfjBbLoH8wx1HMcC/k=;
	h=From:Subject:Date:To:Cc:From;
	b=KoHjqfvVA92RqZ4uDHrIv4CfDaSBaHLMcrBKOIcAZ9o4WOReSujnyBt3ESyij5VZC
	 sjPH3ehW1C9bPvtI0BZ/cUTO+KzztDFEoaR0YZFjJZR1fsjnsXJUdjQNqdzwlUqko3
	 RKWks/hseB2hfJtQZ9UxHW4Pyj44rdS5qGVgJ1XcB34TerbgY3xm0oH6m3PJcDtDHk
	 XkSr4XLzImAC+xx6Fl6T1BctX0s/xPGqecsXnSe9FXAsvNFJmkoYUAf2ZUrQFf9H/W
	 fTsYhvMq5P99OlgoDNXaO16+34gnroF6j0vSyFZ9yp+AmwB1Z3txfrKEQ7FGLlwO/7
	 4peU+NsBUdIXw==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 9768817E00B2;
	Thu, 17 Dec 2026 14:08:41 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Subject: [PATCH v3 00/24] drm: HDMI connector API cleanup and HDMI 2.0 test
 coverage
Date: Thu, 17 Dec 2026 15:08:33 +0200
Message-Id: <20261217-drm-conn-hdmi-cleanup-v3-0-3e838d2231b2@collabora.com>
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WQzWrDMBCEX8XoXLX6sR3Hp75HyEFabWsVS0ol2
 6SEvHvXNiVQKL0sGlh9M7M3VjB7LKyvbizj4otPkYR+qhgMJr4j9440U0K1Usqauxw4pBj54IL
 nMKKJ84W7ozvW0EkHaBn9vWR889eNezrvusz2A2FaYevG4MuU8tdmvMh17z+PRXLBlcDOaG2U6
 tpXSONobMrmGVJgq8+iHiQaf5EUkaw5OK2aRqCpf5Pue+SMnzNdZNp7PA7SV3tUUe/cAg5oZBM
 s32rzQyOaujFKt0L3VI941hSkLCH4qa/WXMEXePl58IjXiYzv34mb0ACSAQAA
X-Change-ID: 20261114-drm-conn-hdmi-cleanup-d9d94c81dceb
To: Helge Deller <deller@gmx.de>, Sam Ravnborg <sam@ravnborg.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Luca Ceresoli <luca.ceresoli@bootlin.com>
Cc: kernel@collabora.com, linux-fbdev@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Diederik de Haas <diederik@cknow-tech.com>, 
 =?utf-8?q?Robin_R=C3=A4ber?= <robin.raebi@gmail.com>, 
 Igor Paunovic <royalnet026@gmail.com>
X-Mailer: b4 0.15.2

This is the remaining part of "[PATCH v11 00/74] Add HDMI 2.0 support to
DW HDMI QP TX" [1], to clean up the DRM HDMI connector infrastructure
and extend the KUnit coverage of the HDMI connector, bridge and
probe-helper code.

Patch series structure
======================

Patches 1-2 fix the SPD InfoFrame vendor/product copies by using
strtomem_pad(), so that non-NUL-terminated data is no longer read past
its end, and define the related field lengths.

Patch 3 drops drm_atomic_helper_connector_hdmi_force(), which has no
users left now that drivers use .force_ctx().

Patches 4-6 convert the connector and HDMI tests to
drmm_connector_hdmi_init() and remove the transitional
drmm_connector_hdmi_ini2().

Patches 7-11 drop the redundant HDMI vendor/product, supported_formats
and max_bpc fields from the connector, use the SPD InfoFrame field
length defines, and fix a comment in drmm_connector_hdmi_init().

Patches 12-14 fix the conformity of two existing EDID test blobs and add
a 4K@60Hz EDID with a 600MHz TMDS limit.

Patches 15-21 add connector and HDMI state helper tests:
max_tmds_char_rate initialization and limits, the source-side scrambling
decision, SPD InfoFrame vendor/product generation, HDMI 2.0 scrambling
helpers and SCDC resync on hotplug.

Patches 22-23 set the supported HDMI version in the bridge tests and add
HDMI 2.0 bridge connector coverage.

Patch 24 adds .force_ctx() connector callback coverage to the probe
helper tests.

KUnit runtime dependency
========================

Please note that a few unit tests are expected to fail until the
following commits from drm-misc-fixes land in drm-misc-next:

- 59d532e39ea7 ("drm/display: hdmi: Use committed state to decide on SCDC resync")
- b4146c6155b1 ("drm/display: hdmi: Reset sink scrambling on non-scrambled modesets")

For now I added them as a dependency in b4 to help with Sashiko's review.

[1] https://lore.kernel.org/all/20260901-dw-hdmi-qp-scramb-v11-0-bc12954a0688@collabora.com/

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
Changes in v3:
- Dropped patch "drm/display: hdmi-state-helper: Reject connectors lacking
  HDMI funcs" (Maxime)
- Updated 'drm/tests: hdmi: Add HDMI 2.0 scrambling helpers coverage'
  * Moved fake DDC adapter registration to a dedicated function and
    called it unconditionally in __connector_hdmi_init()
  * Replaced dummy accept_scrambler_{enable,disable}() callbacks with
    count_scrambler_{enable,disable}()
  * Reused connector states in test cases instead of creating new ones
  * Created dedicated set of functions to avoid modifying input data,
    including an alternative DDC algorithm where .master_xfer() is
    always failing
- Reworked sync_scdc_test_init() helper in "drm/tests: hdmi: Verify SCDC
  resync on hotplug") to make use of the alternative DDC algo for
  testing the IO error conditions
- Added the aforementioned patches required for the KUnit runtime as b4
  dependencies to help with Sashiko's review
- Rebased onto the most recent drm-misc-next
- Link to v2: https://patch.msgid.link/20261202-drm-conn-hdmi-cleanup-v2-0-ba7d32550ea4@collabora.com

Changes in v2:
- Collected R-b and A-b trailers from Maxime
- Pointed the Fixes tag in "video/hdmi: Copy SPD vendor/product with
  strtomem_pad()" to the actual commit introducing the unbounded
  strlen() calls (Sashiko)
- Reworked "drm/display: hdmi-state-helper: Reject connectors lacking
  HDMI funcs" to bail out in hdmi_compute_format_bpc() instead of
  drm_atomic_helper_connector_hdmi_check() (Maxime)
- Rebased series onto latest drm-misc-next; note the two fixes from
  drm-misc-fixes still didn't show up, so Sashiko will continue to
  complain about a few unit tests in the last patches
- Link to v1: https://patch.msgid.link/20261114-drm-conn-hdmi-cleanup-v1-0-20e8a33a2286@collabora.com

Changes since [1]:
- Added new patch 'drm/display: hdmi-state-helper: Reject connectors
  lacking HDMI funcs'
- Split 'video/hdmi: Define SPD InfoFrame field lengths and use
  strtomem_pad()' into
  * Copy SPD vendor/product with strtomem_pad()
  * Define SPD InfoFrame vendor/product field lengths
- Fixed comment block in drmm_connector_hdmi_init()
- Dropped the now redundant !connector->hdmi.funcs check in
  'drm/connector: Drop redundant hdmi supported_formats field'
- Updated some of the existing test cases
  * connector: test NULL hdmi_funcs rejection, max_tmds_char_rate
    inference for all HDMI versions, HDMI 2.0 rate capping, and
    scrambler callbacks being ignored below HDMI 2.0
  * hdmi_state_helper: verify the scrambling decision accounts for
    output format and bpc, and gets cleared when switching to a low TMDS
    rate mode
  * SPD InfoFrame: also check the packed buffer handed over to
    .write_infoframe(), and drop the redundant atomic check that
    triggered drm_WARN_ON(state->checked)
- New patch adding HDMI 2.0 scrambling helpers coverage, using a fake
  SCDC sink on the DDC bus: drm_hdmi_mode_needs_scrambling(),
  drm_connector_hdmi_{enable,disable}_scrambling() including error paths
  and rollback, and the SCDC status monitoring work
- New patch adding SCDC resync on hotplug coverage, i.e.
  drm_connector_hdmi_sync_scdc() via the hotplug and .force_ctx()
  helpers
- New patch adding probe helper .force_ctx() coverage, including the
  -EDEADLK backoff and retry path
- New patch adding HDMI 2.0 bridge connector coverage: scrambler
  callback forwarding, missing ops rejection, and version and max TMDS
  character rate propagation

---
Cristian Ciocaltea (24):
      video/hdmi: Copy SPD vendor/product with strtomem_pad()
      video/hdmi: Define SPD InfoFrame vendor/product field lengths
      drm/display: hdmi-state-helper: Drop drm_atomic_helper_connector_hdmi_force()
      drm/tests: connector: Convert to drmm_connector_hdmi_init()
      drm/tests: hdmi: Convert to drmm_connector_hdmi_init()
      drm/connector: Remove drmm_connector_hdmi_ini2()
      drm/connector: Drop redundant hdmi vendor/product fields
      drm/connector: Drop redundant hdmi supported_formats field
      drm/connector: Drop redundant max_bpc field
      drm/connector: Use the SPD InfoFrame field length defines
      drm/connector: Fix comment in drmm_connector_hdmi_init()
      drm/tests: edid: Fix conformity for 1080p+4K YUV420 200MHz EDID
      drm/tests: edid: Fix conformity for 4K RGB/YUV 340MHz EDID
      drm/tests: edid: Add 4K@60Hz EDID with 600MHz TMDS
      drm/tests: connector: Add HDMI max_tmds_char_rate init coverage
      drm/tests: connector: Add HDMI source-side scrambler coverage
      drm/tests: hdmi: Cover mode validation against connector max_tmds_char_rate
      drm/tests: hdmi: Verify scrambler_needed computation
      drm/tests: hdmi: Add SPD InfoFrame vendor/product coverage
      drm/tests: hdmi: Add HDMI 2.0 scrambling helpers coverage
      drm/tests: hdmi: Verify SCDC resync on hotplug
      drm/tests: bridge: Set supported HDMI version
      drm/tests: bridge: Add HDMI 2.0 bridge connector coverage
      drm/tests: probe-helper: Add .force_ctx() callback coverage

 drivers/gpu/drm/display/drm_hdmi_state_helper.c    |   27 +-
 drivers/gpu/drm/drm_connector.c                    |  123 +-
 drivers/gpu/drm/tests/drm_bridge_test.c            |  185 +-
 drivers/gpu/drm/tests/drm_connector_test.c         |  643 +++++--
 drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c | 2019 ++++++++++++++++++--
 drivers/gpu/drm/tests/drm_kunit_edid.c             |  251 ++-
 drivers/gpu/drm/tests/drm_kunit_edid.h             |    1 +
 drivers/gpu/drm/tests/drm_probe_helper_test.c      |  296 +++
 drivers/video/hdmi.c                               |   31 +-
 include/drm/display/drm_hdmi_state_helper.h        |    1 -
 include/drm/drm_connector.h                        |   38 +-
 include/linux/hdmi.h                               |    7 +-
 12 files changed, 3048 insertions(+), 574 deletions(-)
---
base-commit: 57df5570d4f04579ff125a095b1dfedc80d9f3c2
change-id: 20261114-drm-conn-hdmi-cleanup-d9d94c81dceb
prerequisite-change-id: 20261104-hdmi-scdc-scramb-fixes-750545a23603:v1
prerequisite-patch-id: acfccd9b8cd0a20c56afa2a8f6fa48a82078ea87
prerequisite-patch-id: fee8a647b129c5f7e8e5d193c24904853c7caad3
prerequisite-patch-id: 0b96a56fb3874c7912914d8fb5f31a12819dfa02

