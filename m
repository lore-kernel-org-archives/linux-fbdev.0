Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.51.188.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798140058;
	b=ueDu6xiC7qb430hv2XKXBBeSOmjRU7p87I51K2maZaW0WhGZ+ZjscHGBF2nBehvUnYVh
	 fWbAmW5QEn2aZ5EKQdyMLyc4dOuawYDq8CyCVAnCuUsTNayJyb5skMbr3u7rw61jEWord
	 BcujRkPqn0TU54JueWdw2lZI3G4QhKGNjMLr63L7ODK9KN3HavxAwKb0haOJp4jU+UwGJ
	 JfY4L0YOihH0i01B14/rQ1dGFcYqV0AvrD01tgnXugGcDYEuQxZeJbtn2Yjycoy/L+i/O
	 xhN8ZJdD8zMX8f3Srvy0cwt9Dhyw96c46Hpqv2QtwoGaxq7N86Mr1bO3cJ7Lt26Vvow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798140058;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:
	 Date:User-Agent:MIME-Version:Content-Type;
	bh=U45m6ygC/iqCRwYo+O4UUEj8rhSF91zQ4gRBa8DJ0GQ=;
	b=1XFp6nGTjKaXcFxItN8iHSPqOyNX4tv2kFD0N/vulZsMslIlW5uDZQ3dsjm+6SiW1jZ6
	 JxR8OTPLU/Kkp/NU8QNsjbyfnzqUdRACv9JyC94CkOahH3piOMg9cr9d+gSBxFGLvo5lD
	 XzhHkH0izl6eJSB+xo5Eaepq+tF3K7Qqx+6ALewfJU4jsdn+WcbaJjhy5n4We9SvUJ8ln
	 nYDmKriMHju3Ck4TAnQFLtBZ/kAp62xOUzazjJwcVO7B4Wb8+2A8cdW3u9Lkal5Z8/kNw
	 YevJAOdMzxwVoSja65vj87ziRLLNvB6aahsf8n/KMOcQ3r0bF75NmJhaP2IPdizOzcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gnu.org;
	spf=pass smtp.mailfrom=gnu.org;
	dkim=pass header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b=bJPnXAFC;
	arc=none smtp.remote-ip=209.51.188.92
Received: from eggs.gnu.org (eggs.gnu.org [209.51.188.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE726606A31A;
	Thu, 24 Dec 2026 19:20:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE726606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gnu.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gnu.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b=bJPnXAFC
Received: from fencepost.gnu.org ([2001:470:142:3::e])
	by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
	(Exim 4.90_1)
	(envelope-from <j@gnu.org>)
	id 1xgoMv-0001uW-CF; Thu, 24 Dec 2026 14:20:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=gnu.org;
	s=fencepost-gnu-org; h=MIME-Version:Date:Subject:To:From:in-reply-to:
	references; bh=U45m6ygC/iqCRwYo+O4UUEj8rhSF91zQ4gRBa8DJ0GQ=; b=bJPnXAFCkRq2mk
	nzkcXf2i0TBh5o5pLz9SEmCB16RqI+L457R8NfrtaWpOOyK0SubwRbKZf6bQV5Mnyen5dZ0fyRUb4
	Q0+LijzYevZQldVaMCF0ZwY0iEHl2iLDe+OyBAVVBe4PIAHZFz5Z3rAxkiPH4/lpI4MwhZaoAFffB
	MjW6Wmvu9xqeOFc8favvvymNgG7xcz+CxzUXUkCTwpkPxKrt3C+Ah+gfGQ946vystX/iodq2z+dk0
	pg3m1ypvfyqr9M5K+dVRaxHUM7EpBScpmyjMiECVCncLzQJw0rF2oqMBW4evhHNke9bRP8J1S57/I
	/NZWmLEgA3GSW4sDPH6w==;
From: Anush Veeranala <j@gnu.org>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
    Maxime Ripard <mripard@kernel.org>,
    Thomas Zimmermann <tzimmermann@suse.de>,
    Helge Deller <deller@gmx.de>
Cc: David Airlie <airlied@gmail.com>,
    Simona Vetter <simona@ffwll.ch>,
    Rob Clark <robin.clark@oss.qualcomm.com>,
    Scott Wells <gscottwells@protonmail.com>,
    Craig Andrews <candrews@integralblue.com>,
    John Mehawej <john.mehawej@gmail.com>,
    dri-devel@lists.freedesktop.org,
    linux-fbdev@vger.kernel.org,
    linux-kernel@vger.kernel.org
Subject: [PATCH v6 0/3] drm/fb-helper: Keep blanked outputs off across
 restores and pans
Message-ID: <cover.1798137943.git.j@gnu.org>
Date: Fri, 25 Dec 2026 00:50:41 +0530
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

A blanked fbdev's outputs come back on without fbcon knowing when the
DRM device's last user closes it, on a hotplug, and on a pan, so a
blanked console's display stays lit until a key is pressed. Patch 2
keeps them off across restores, patch 3 across pans.

Patch 1 fixes fbcon, which can leave a framebuffer blanked under an
unblanked console. Until now a restore or a pan happened to light such
a framebuffer; with patches 2 and 3 alone it would stay dark.

Scott Wells hit the restore case on an NVIDIA GTX 1060 with nvidia-drm's
fbdev, blanked through sysfs, Craig Andrews on amdgpu, when a
render-node client closed the device's last open file, and John
Mehawej on i915:
https://lore.kernel.org/r/jxSZB-mm5RDRBSJ5T_QZQ8fpytL0-9CGfU5YvGulxWrGAzaMem1KF_NacZXs49bsxONzoAZYNecuH4CEno9hFmQ3iqXnT1CCN4gs0vVUv_Q=@protonmail.com
https://lore.kernel.org/r/20261219004622.269963-1-candrews@integralblue.com

Changes in v6:
- Patch 1: Keep fbcon's blank state for a framebuffer it isn't using in
  a new fb_info field, rather than reading fb_info's blank, which
  register_framebuffer() sets to FB_BLANK_POWERDOWN for a driver with
  fb_blank: Sashiko found v5's patch called fb_blank() at every
  takeover. Record only the blanks and unblanks fb_blank() applies, and
  don't read a deallocated VT's vc_data.
- Patch 2: Remember the DPMS mode during an oops too, marking its
  accesses as the oops writes it without the lock, and set it back to
  on only when a forced restore commits.
- Patch 2: Add Craig's Reported-by, and John's Tested-by, given for v4
  backported to 6.18.68. The last-close behavior he tested is unchanged.
- Cc stable, as John asked.
- Rebase onto drm-misc-next at 5eb3613c6c87.

v5: https://lore.kernel.org/r/cover.1797587418.git.j@gnu.org
v4: https://lore.kernel.org/r/87y0a1vbsx.fsf@gnu.org
v3: https://lore.kernel.org/r/877bhm3wyi.fsf@gnu.org
v2: https://lore.kernel.org/r/87fqwbit6c.fsf@gnu.org
v1: https://lore.kernel.org/r/875wx7rfwp.fsf@gnu.org

I tested each patch on drm-misc-next, at the base-commit below, in QEMU
with qxl and PROVE_LOCKING, reading each CRTC's active from debugfs and
counting fb_blank() calls with kprobes, and with vfb for a framebuffer
without fb_blank. Closing the device, a hotplug, a switch between text
consoles, and a pan or a mode set of /dev/fb0 light a blanked console's
CRTCs in drm-misc-next and leave them off with the series. With consoles
on two qxl devices, or across a suspend and resume, drm-misc-next can
leave fb0 lit after a blank, and the series turns it off. With the
series, a blank through sysfs of a framebuffer no console is on, as in
Scott's report, lasts across a close too. Registering and rebinding a
framebuffer make no fb_blank() call with the series, as on
drm-misc-next, and taking one over makes one only to unblank a
framebuffer blanked before it; v5's patch 1 made one at each
registration. With fbcon=vc:2-63, a blank through sysfs after VT 2 was
deallocated oopses in fbcon_fb_blanked() on drm-misc-next, and not with
the series. Not tested: legacy DRM drivers, other fbdev drivers, and
real hardware.

Two visible changes. When a program holding the device blanks /dev/fb0
with FBIOBLANK and dies in graphics mode under VT_PROCESS, the series
turns the display off at its exit, where drm-misc-next leaves it lit.
On both, fbcon then draws nothing there until a newly allocated VT
comes to the front, as reset_vc() doesn't unblank; that vt bug is left
alone here. And when fbcon is unbound while the console is blanked, the
series keeps the display off until fbcon is bound again, where
drm-misc-next lights it at the device's next close.

To reproduce, from a serial console or SSH once the console has blanked
(a key press on the console would unblank it):

  s=/sys/kernel/debug/dri/0/state
  grep -E '^[[:space:]]*(enable|active)=' $s   # enable=1, active=0
  : <> /dev/dri/card0                          # open and close it
  grep -E '^[[:space:]]*(enable|active)=' $s   # enable=1, active=1

Claude Code also helped me write this cover letter and the program
I used for testing.

Anush Veeranala (3):
  fbcon: Keep a framebuffer's blank state in step with the console
  drm/fb-helper: Keep blanked outputs off across restores
  drm/fb-helper: Keep blanked outputs off across pans

 drivers/gpu/drm/clients/drm_fbdev_helper.c | 82 ++++++++++++++++++----
 drivers/video/fbdev/core/fbcon.c           | 44 +++++++++---
 drivers/video/fbdev/core/fbcon.h           |  5 +-
 drivers/video/fbdev/core/fbmem.c           |  2 +-
 include/drm/clients/drm_fbdev_helper.h     | 13 ++++
 include/linux/fb.h                         |  2 +
 6 files changed, 121 insertions(+), 27 deletions(-)


base-commit: 5eb3613c6c87bfb44d8c5758d021aee28320622b
-- 
2.47.3

