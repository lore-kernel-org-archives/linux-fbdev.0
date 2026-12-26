Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.51.188.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798283779;
	b=bswI03Q5gKqz/9XOERidsHstFI2A7eP9jTq/qs7X35EuxluU7E3yUTMxH63KiLro8h80
	 r9DaBRLBSJ4U2keibTRa5hFDOsYbbEeC+98d+9cG87a/B5/kNVReQsfpPnAlbaaKSjUUH
	 r5T/s1DtxQ6nphfbFQLxOVucCjCNtbqtEgM3TUd2iKn8ubJ0qziipTfnyrHKlsSGX+vwc
	 ovbX+lAm4VEQEP9t5o8RW1amDiWY8mUDmjX1qnRHI/2xMXq/P+ylPhsPm/1czrQkSQ/c6
	 RCWwkLaxVfJ0RmLlKUtD5xNS6+mHigLu7ytE7sJtoLqohIw3wv8jb1tHA8KpLl+lymQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798283779;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 Date:Message-ID:References:User-Agent:MIME-Version:Content-Type;
	bh=Ylecy2aPwO0xMukJpyCuGScHlPu76mj6qdchK0KcPh8=;
	b=s1LLmJkkd94YpjGefX4tIKnWNt50mT8BnxzXx82tXktnb+6dsWuj/IcaCYsDI4PDmrlS
	 PUUMo5/JzHExOeZNswopjn5lCww62Y0/+qksbCZPjctFS6iiybAMVjdPr0FW+CBEmdvJ6
	 3yUdP7e1XJ/oHntM/zBuqtcaFt4rpjC64SQwBjv7MVCUuW7r7ymBAUq88NOPOOdYHB5DR
	 rSzxGzm86bd6cNf52Zqm5NgvP9kgbemD6iRb+pBpuvNQMVou7d/IsX+vmwd+Tzjb4oTUI
	 iHejcweMSJfOzn5aNbwmNNgOiUVT72k9ZsYThjna5h+UefqzCNMwmXr/CQxMz4sp2SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gnu.org;
	spf=pass smtp.mailfrom=gnu.org;
	dkim=pass header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b="kMwv/49H";
	arc=none smtp.remote-ip=209.51.188.92
Received: from eggs.gnu.org (eggs.gnu.org [209.51.188.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B90F606A31F;
	Sat, 26 Dec 2026 11:16:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B90F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gnu.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gnu.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b=kMwv/49H
Received: from fencepost.gnu.org ([2001:470:142:3::e])
	by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
	(Exim 4.90_1)
	(envelope-from <j@gnu.org>)
	id 1xhPl4-00081M-4h; Sat, 26 Dec 2026 06:16:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=gnu.org;
	s=fencepost-gnu-org; h=MIME-Version:References:Date:In-Reply-To:Subject:To:
	From; bh=Ylecy2aPwO0xMukJpyCuGScHlPu76mj6qdchK0KcPh8=; b=kMwv/49HO6jDOzyt9yVs
	B3/k6FYbgdVvnp0wknAftCVtZ2W9bG3iq1rXiAKOuU/gNquKe9LMDlS+840+Q0AdST47CxAN5cYnJ
	ahIVYSVTrx3o3NT759IQD+BTGXqLQxsjr74LwprGJFsPsfUahr+c6LL2zFqDxDqH0uJphUi9mWkR2
	DYkm9+DyolTe345iTE2umbU+WzRmXvK3rU+U4XY6JOoSdDSuuBuMQ6R3VsHZ21G2pP9yoEeInEEKu
	UbfVVP3h9WOAApMGdZmQINfsUmOCQAZpk3EaVThiJE62so0IECbuW+wFHaf4aw+GIaum/IazcNI2+
	LK6SuIi2MwUxhQ==;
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
Subject: [PATCH v7 3/3] drm/fb-helper: Keep blanked outputs off across pans
In-Reply-To: <cover.1798282399.git.j@gnu.org>
Date: Sat, 26 Dec 2026 16:45:21 +0530
Message-ID: <a8f65033a3bf7e48a12a7c48c01d93560578f7b5.1798282399.git.j@gnu.org>
References: <cover.1798282399.git.j@gnu.org>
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

On atomic drivers, a pan commits the fbdev client's modeset with the
CRTCs active, which lights a blanked fbdev's outputs without telling
fbcon. fbcon pans on a switch between text consoles, which doesn't
unblank the console, and fb_set_var() pans after each mode set, so
running chvt is enough to light a blanked display until a key is
pressed.

This depends on "drm/fb-helper: Keep blanked outputs off across
restores" for fb_helper->dpms_mode.

While that mode isn't on, check the new offsets with
drm_client_modeset_check(), so that offsets a CRTC can't show are still
refused, and skip the commit, leaving the offsets stored in the
client's modesets. Committing them with the CRTCs inactive would need a
drm_client_modeset_dpms() for callers that hold the master lock, as
drm_fb_helper_pan_display() does.

Claude Code (Claude Opus 5.5) helped me identify the cause and write
this patch and its description, in a session I started to find out why
a blanked laptop panel stayed lit.

Fixes: 1edf0269f02d ("drm/fb-helper: atomic pan_display()..")
Tested-by: Craig Andrews <candrews@integralblue.com>
Cc: stable@vger.kernel.org
Signed-off-by: Anush Veeranala <j@gnu.org>
---
 drivers/gpu/drm/clients/drm_fbdev_helper.c | 14 +++++++++++++-
 include/drm/clients/drm_fbdev_helper.h     |  6 +++---
 2 files changed, 16 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/clients/drm_fbdev_helper.c b/drivers/gpu/drm/clients/drm_fbdev_helper.c
index 73f0db14c..31f947835 100644
--- a/drivers/gpu/drm/clients/drm_fbdev_helper.c
+++ b/drivers/gpu/drm/clients/drm_fbdev_helper.c
@@ -1294,7 +1294,16 @@ static int pan_display_atomic(struct fb_var_screeninfo *var,
 	dy = var->yoffset - info->var.yoffset;
 	pan_set(fb_helper, dx, dy);
 
-	ret = drm_client_modeset_commit_locked(&fb_helper->client);
+	/*
+	 * Keep blanked outputs off, leaving the new offsets stored in the
+	 * client's modesets. Check them now, so that offsets a CRTC can't show
+	 * are refused here, as a commit refuses them, rather than making the
+	 * unblank's commit fail and leaving the outputs off.
+	 */
+	if (READ_ONCE(fb_helper->dpms_mode) == DRM_MODE_DPMS_ON)
+		ret = drm_client_modeset_commit_locked(&fb_helper->client);
+	else
+		ret = drm_client_modeset_check(&fb_helper->client);
 	if (!ret) {
 		info->var.xoffset = var->xoffset;
 		info->var.yoffset = var->yoffset;
@@ -1336,6 +1345,9 @@ static int pan_display_legacy(struct fb_var_screeninfo *var,
  * drm_fb_helper_pan_display - implementation for &fb_ops.fb_pan_display
  * @var: updated screen information
  * @info: fbdev registered by the helper
+ *
+ * On atomic drivers, the outputs of a blanked fbdev stay off, and the new
+ * offsets are stored without a commit.
  */
 int drm_fb_helper_pan_display(struct fb_var_screeninfo *var,
 			      struct fb_info *info)
diff --git a/include/drm/clients/drm_fbdev_helper.h b/include/drm/clients/drm_fbdev_helper.h
index 5debf6a4e..6826cbe37 100644
--- a/include/drm/clients/drm_fbdev_helper.h
+++ b/include/drm/clients/drm_fbdev_helper.h
@@ -191,9 +191,9 @@ struct drm_fb_helper {
 	 * @dpms_mode:
 	 *
 	 * DPMS mode of the last blank request, or %DRM_MODE_DPMS_ON after a
-	 * forced restore that committed. On atomic drivers, restores that
-	 * aren't forced keep the outputs in this mode, as nothing tells fbcon
-	 * that they turned them on.
+	 * forced restore that committed. On atomic drivers, pans and restores
+	 * that aren't forced keep the outputs in this mode, as nothing tells
+	 * fbcon that they turned them on.
 	 *
 	 * Protected by @lock, but written without it during an oops, so read
 	 * with READ_ONCE() and written with WRITE_ONCE().
-- 
2.47.3

