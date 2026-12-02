Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796178027;
	b=BMdcJy56PjM8IHaBdOK9BBldRMlmxe8EnGJW+2Envusjaw3GSWcFUw6UWJkuHKm1Vx5W
	 wTXbXGDW0JUQ+EcLAaGpOgWYuomEFijuNlVAV7qVZCru+TsCy4dV44r+y1r8bceqhsMQi
	 f2EXJjuIDLP1fM3WaU/sRHab+Ww+WlHfT+o/ILDpLcM4Ur3/WhILczcmFQ0MsLLBTNkib
	 etiIHP6Tcj1CXf5Aw2BWvxLbqG1FOkTiVBNcXfUrdZ/gzEwj8u/r50SBiJzg3B2b2Y18B
	 ErX1cwvgPs0mPJx9zExM8Gxe+YBemZ9kU9TdB6VtA1m6wNlSVKD0YZ3oxbmSLL37dmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796178027;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=1KUI8T9e8JNhm6up0wg5lhps7Gc0NBqAuMzVJMGlSjE=;
	b=RJ3PX7xhr5C/+gObc68QIVJNC7lWucUCVsvQpEZWP8VJ1yIKXJCWdSxIXyx7JVI3P+QC
	 8qjba0EyDMupNu0wD6y+61S3NpSsJl9hnDRXBEGEevkSiP22EgLrCDNS6ca0jDVh4GCb5
	 Pdi2Lja8sdQMPYqcsvwvmgbeVtBI8/HiXOEKxaDoALJ4e8YEMD1RLOb+RgUMx0Q1TNcKi
	 YnMejbeOUvGnmj/7U1oznOJPs+PB7PUYFHzcGuZe7qY/7MCgEtJcZPptDbTPI9zdpzCm5
	 ARxIpxSDjATCybaEbdweDTtiCZcFOnHlCp0u69yLiBFThZ3X5lx6zfFAW8v4umjt1fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b="oSaM/vmb";
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47349606A31A;
	Wed,  2 Dec 2026 02:20:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47349606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=oSaM/vmb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796178018;
	bh=vkfn5cqvxn6cQb7EAMl6X2PTUsJ8ubeilQp2QY59Pb4=;
	h=From:Subject:Date:To:Cc:From;
	b=oSaM/vmbtcTVURSMAruM5C7fCJXvbjnNnZoaLaeWp0PXPWkb3FjsudByr1zdUnvLq
	 szaVIvh44w9fAghZP+PiVGjG8REC8CKQ5qz98rrObQxHsCBotcBHyAXsA/aEl8AxkB
	 aMW2qAa34igYNlmmBKVg8XhJwk7rdskQc/vnE7esLPfrfN2Nx9Ft95+Sv8LoE+rI+1
	 5amNAdjuj4RYXCbPcGtDNXLfNSsxN3Lq8N3td2cg47V8Wz/RhZJ1CfZy3IPkub1Q6t
	 mq4gkhdKDUlJcxa7QVIgiBUrZV67FzUEur4j4VGaiqxZs59cuEvmK3qJzC3aMM06ai
	 sQqI7bLXE6ejQ==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id EAAEA17E0648;
	Wed, 02 Dec 2026 03:20:17 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Subject: [PATCH v2 00/25] drm: HDMI connector API cleanup and HDMI 2.0 test
 coverage
Date: Wed, 02 Dec 2026 04:19:54 +0200
Message-Id: <20261202-drm-conn-hdmi-cleanup-v2-0-ba7d32550ea4@collabora.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNQQ6CMBBFr0Jm7RhaCAFX3oOwKNNRxkBLWiAaw
 t0FPIDLl7z//gqRg3CEW7JC4EWieLeDviRAnXFPRrE7g051oZTK0YYByTuHnR0EqWfj5hFtZau
 cSmWJW9i3Y+CHvM9u3fw4zu2LaTpih9FJnHz4nMeLOrx/H4vCFHXKpckyo3VZ3Mn3vWl9MFfyA
 zTbtn0Bi/TbTNAAAAA=
X-Change-ID: 20261114-drm-conn-hdmi-cleanup-d9d94c81dceb
To: Helge Deller <deller@gmx.de>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Sam Ravnborg <sam@ravnborg.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>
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

Patches 3-4 drop drm_atomic_helper_connector_hdmi_force(), which has no
users left now that drivers use .force_ctx(), and make the state helper
reject connectors that lack HDMI funcs instead of dereferencing them.

Patches 5-7 convert the connector and HDMI tests to
drmm_connector_hdmi_init() and remove the transitional
drmm_connector_hdmi_ini2().

Patches 8-12 drop the redundant HDMI vendor/product, supported_formats
and max_bpc fields from the connector, use the SPD InfoFrame field
length defines, and fix a comment in drmm_connector_hdmi_init().

Patches 13-15 fix the conformity of two existing EDID test blobs and add
a 4K@60Hz EDID with a 600MHz TMDS limit.

Patches 16-22 add connector and HDMI state helper tests:
max_tmds_char_rate initialization and limits, the source-side scrambling
decision, SPD InfoFrame vendor/product generation, HDMI 2.0 scrambling
helpers and SCDC resync on hotplug.

Patches 23-24 set the supported HDMI version in the bridge tests and add
HDMI 2.0 bridge connector coverage.

Patch 25 adds .force_ctx() connector callback coverage to the probe
helper tests.

Changes since [1]
=================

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

KUnit runtime dependency
========================

Please note that a few unit tests are expected to fail until the
following commits from drm-misc-fixes land in drm-misc-next:

- 59d532e39ea7 ("drm/display: hdmi: Use committed state to decide on SCDC resync")
- b4146c6155b1 ("drm/display: hdmi: Reset sink scrambling on non-scrambled modesets")

[1] https://lore.kernel.org/all/20260901-dw-hdmi-qp-scramb-v11-0-bc12954a0688@collabora.com/

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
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

---
Cristian Ciocaltea (25):
      video/hdmi: Copy SPD vendor/product with strtomem_pad()
      video/hdmi: Define SPD InfoFrame vendor/product field lengths
      drm/display: hdmi-state-helper: Drop drm_atomic_helper_connector_hdmi_force()
      drm/display: hdmi-state-helper: Reject connectors lacking HDMI funcs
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

 drivers/gpu/drm/display/drm_hdmi_state_helper.c    |   39 +-
 drivers/gpu/drm/drm_connector.c                    |  123 +-
 drivers/gpu/drm/tests/drm_bridge_test.c            |  185 +-
 drivers/gpu/drm/tests/drm_connector_test.c         |  643 +++++--
 drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c | 2015 ++++++++++++++++++--
 drivers/gpu/drm/tests/drm_kunit_edid.c             |  251 ++-
 drivers/gpu/drm/tests/drm_kunit_edid.h             |    1 +
 drivers/gpu/drm/tests/drm_probe_helper_test.c      |  296 +++
 drivers/video/hdmi.c                               |   31 +-
 include/drm/display/drm_hdmi_state_helper.h        |    1 -
 include/drm/drm_connector.h                        |   38 +-
 include/linux/hdmi.h                               |    7 +-
 12 files changed, 3053 insertions(+), 577 deletions(-)
---
base-commit: 28f286b0dfa9610d4ee2447415e964e8bc603056
change-id: 20261114-drm-conn-hdmi-cleanup-d9d94c81dceb

