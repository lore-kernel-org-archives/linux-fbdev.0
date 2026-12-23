Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797992073;
	b=ALEuTMoJSo+1RyWtGvodpv2fEZxwpKmw49bl8IG2Ja+Lu91+Hx7+VJ/ptOQaHRgvlfDA
	 7pLIh1rL4e2ovIZbVA9PFvnncKmEmDNb+uuCPycJl+1ClKBiM0F6tHfe4XTju/WW1SFRF
	 hOU4KUP7Hbn55bruZtRmr9qp5kGm+w7M+VS7HD5fBn2ZyBB2k8f8wiUH20O7yChyWAGj0
	 pmVATiRPLwSDDrTxxzDoY/1z9YzEGDQgJoABUFfZwTPhYCayxVWIpmbtRH7nG/Y+kV65N
	 LQYFEDw+P/9LgNQF1e/eIk8ZmdsZWEbykg/gc4qwSCsc2jHEzaaWqRUuY3ZMsoTC4/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797992073;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer;
	bh=NdAtm2DYmVPB09A21T6nWsPNkpaBTLk8J16wqZtt3GE=;
	b=AxZintrICLzElSB6lySk+sPnKylgphQgx4XzsYQeayhi+rXGYWBK6MU1Y5eL/XYx+0fA
	 Rlw5fKVZAgPDLVUAkqL8m/WXNe1JQw+kWuDfc9jousEe2DfPfKK4uqW0s6axYZe2BjRhi
	 jIhC9Asxk5/TyOzbJXF8MPkl+RkbclfPUlAOBhdRuuOHUjtAhZP67iHmXs+LuI7ykrpmz
	 l0aG2Lp11nM8Z/1gaDGVIQxEDamdj51M8lvrAZQcop+8bBBq63kKDkwX7Bnjkh6j+oAGo
	 Qf5VcYKsp81z1lCo8ZXCKobA5ffuCE4olmDRhoSAwpjjCndcs9pmAKgwb2eZXOEB6Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ivPIEaEo;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95E48606A31A;
	Wed, 23 Dec 2026 02:14:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95E48606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ivPIEaEo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1797992070;
	bh=uwwFF0uPHlFVxKD94CegIB2Fv4yM4+s1H3BcEbYdQqc=;
	h=From:Subject:Date:To:Cc:From;
	b=ivPIEaEoMH4uSOiNVkvayzb7A+jknEgIamM95NhWPusuyD98n7U6qiZqWc6u1uDpL
	 OrXnaBc068IsApizotlNCe25bdBKCSqJ+ywkzxxpBSH4x1W0ltkyq6DzFAlJpJe4gX
	 qaxrFUr4BpZ/obX9ISxkCsButODt5EphngJpiwLZqT/Bj7pF1MuoDQebQ03zUucHZr
	 Hm4toE9dq8Qg3RcYxZStBoCUo4UeuEoGxo5MTu3x7o3KGFERa7voCK5xaL8eyaq5ec
	 w/vgzspJDr1rjsgvfE6v8NZqc0JZs45QSyG6FhDwLaT+wl/mgTsXt4D21arpnD+l9j
	 j1oQ9etHbXPyw==
Received: from localhost (unknown [100.64.0.241])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: cristicc)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 586FC17E0E33;
	Wed, 23 Dec 2026 03:14:30 +0100 (CET)
From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Subject: [PATCH v5 0/5] drm: HDMI connector API cleanup and HDMI 2.0 test
 coverage
Date: Wed, 23 Dec 2026 04:14:13 +0200
Message-Id: <20261223-drm-conn-hdmi-cleanup-v5-0-542723c217b7@collabora.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43R207DMAwA0F+p8kwg196e+A/EQy4eDWrakbTV0
 LR/x22FhtAmeLFiyTm27DPJkAJk0hZnkmAJOYwDJvqhIK4zwxvQ4DEngomSc66oT5G6cRho52O
 grgczzEfqG98oV3PvwBL8e0xwCKfNfXnd8zzbd3DTiq0VXcjTmD63xgtf6/7qsXDKqGBQGymNE
 HX57Ma+N3ZM5tGNkax9FnGVMNyTBErWVF4KrRkYdUuSPyRe3ZMkShJqWXshJLfilqT+JSmUVNU
 o7eWhtBX/LV32NSb4mPFK077b65HaYl8fU7ubnXcYkomWbqeglWZaaSNkyWSLK0fPmgw4S4xha
 ot1rhiye/p+0AFOEza+fAE545h2JgIAAA==
X-Change-ID: 20261114-drm-conn-hdmi-cleanup-d9d94c81dceb
To: Helge Deller <deller@gmx.de>, Sam Ravnborg <sam@ravnborg.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Luca Ceresoli <luca.ceresoli@bootlin.com>
Cc: kernel@collabora.com, linux-fbdev@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2

This is the remaining part of "[PATCH v11 00/74] Add HDMI 2.0 support to
DW HDMI QP TX" [1], to clean up the DRM HDMI connector infrastructure
and extend the KUnit coverage of the HDMI connector, bridge and
probe-helper code.

Please note that a few unit tests are expected to fail until the
following commits from drm-misc-fixes land in drm-misc-next:

- 59d532e39ea7 ("drm/display: hdmi: Use committed state to decide on SCDC resync")
- b4146c6155b1 ("drm/display: hdmi: Reset sink scrambling on non-scrambled modesets")

For now I added them as a dependency in b4 to help with Sashiko's review.

[1] https://lore.kernel.org/all/20260901-dw-hdmi-qp-scramb-v11-0-bc12954a0688@collabora.com/

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
---
Changes in v5:
- Rebased onto the most recent drm-misc-next and dropped the already
  merged patches, while fixing some conflicts on the remaining ones
- Updated "drm/tests: hdmi: Add HDMI 2.0 scrambling helpers coverage" to
  check the SCDC work got armed via the cancel_delayed_work_sync()
  result instead of flush_delayed_work(), which could miss a re-armed
  work and forced an extra run masking the initial sink setup (Sashiko)
- Modelled an active scrambling setup via SCDC_TMDS_CONFIG_SCRAMBLED,
  i.e. including the TMDS bit clock ratio required by VIC 97, in patch
  "drm/tests: hdmi: Verify SCDC resync on hotplug" (Sashiko)
- Link to v4: https://patch.msgid.link/20261217-drm-conn-hdmi-cleanup-v4-0-47945d3f6b71@collabora.com

Changes in v4:
- Collected R-b and A-b tags from Luca
- Corrected the helper name in "drm/connector: Remove
  drmm_connector_hdmi_ini2()" commit message (Sashiko)
- Referred to YCbCr 4:2:0 Capability Map Data Block instead of Video
  Data Block in "drm/tests: edid: Fix conformity for 4K RGB/YUV 340MHz
  EDID" commit message (Sashiko)
- Addressed Sashiko findings in "drm/tests: edid: Add 4K@60Hz EDID with
  600MHz TMDS":
  * Kept HDMI 1.4b VSDB Max_TMDS_Clock at 340 MHz, as required by spec
  * Updated commit message to reflect the actual delta from the parent
    EDID
- Partially handled Sashiko report on "drm/tests: hdmi: Add HDMI 2.0
  scrambling helpers coverage"
  * Used .xfer instead of the deprecated .master_xfer in fake DDC algos
  * Registered the fake DDC adapter only when a DDC algo is provided
  * Replaced racy work_busy() checks with flush_delayed_work() and
    stopped the SCDC work before inspecting the fake sink registers
- Fixed Sashiko findings in "drm/tests: probe-helper: Add .force_ctx()
  callback coverage"
  * Handled -EDEADLK injected by CONFIG_DEBUG_WW_MUTEX_SLOWPATH in the
    contender kthread
  * Collected the contender result and wait for its exit via
    kthread_stop_put(), to avoid UAF on timeout, module text UAF on exit
    and a data race on the shared result field
- Link to v3: https://patch.msgid.link/20261217-drm-conn-hdmi-cleanup-v3-0-3e838d2231b2@collabora.com

Changes in v3:
- Dropped patch "drm/display: hdmi-state-helper: Reject connectors
  lacking HDMI funcs" (Maxime)
- Updated "drm/tests: hdmi: Add HDMI 2.0 scrambling helpers coverage"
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
Cristian Ciocaltea (5):
      drm/tests: hdmi: Add HDMI 2.0 scrambling helpers coverage
      drm/tests: hdmi: Verify SCDC resync on hotplug
      drm/tests: bridge: Set supported HDMI version
      drm/tests: bridge: Add HDMI 2.0 bridge connector coverage
      drm/tests: probe-helper: Add .force_ctx() callback coverage

 drivers/gpu/drm/tests/drm_bridge_test.c            |  185 +++-
 drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c | 1030 +++++++++++++++++++-
 drivers/gpu/drm/tests/drm_probe_helper_test.c      |  310 ++++++
 3 files changed, 1516 insertions(+), 9 deletions(-)
---
base-commit: a1759ac578acbc52d6ad1513bb5caee47387b114
change-id: 20261114-drm-conn-hdmi-cleanup-d9d94c81dceb
prerequisite-change-id: 20261104-hdmi-scdc-scramb-fixes-750545a23603:v1
prerequisite-patch-id: acfccd9b8cd0a20c56afa2a8f6fa48a82078ea87
prerequisite-patch-id: fee8a647b129c5f7e8e5d193c24904853c7caad3
prerequisite-patch-id: 0b96a56fb3874c7912914d8fb5f31a12819dfa02

