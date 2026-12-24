Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.51.188.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798140249;
	b=S05IgaYP21pTOJQMhcRW+QRN+qupbB+33NgZIMvQgDbT9KsVYGyYzm7wj0S6AaGUM3ob
	 TIrgUMmb9VX9GGwJZLviWPRwyPGEhFEpmMZGcYSkaE1/V62gUWk+F7Zn9C0/uiwolEjyx
	 ChR+uUTDESvh4zexInvy3CBHIK5Q/2OlrTheqvUslNcE+pJ86qGSGOFFkS5XPmkUASjme
	 4jYgkGZZN2pLPxQBI7i9XOJnL4E+xmXul6zQGaSMelBw8OvK6TOI+nmfUceYL8BCdi+pP
	 xVx2JVLTl6HRX75Yi2+TAQ3YdxdDPzFNjLcXpa2zUVRD5uso71Rc/Gx/YZkIDQE91Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798140249;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 Date:Message-ID:References:User-Agent:MIME-Version:Content-Type;
	bh=5xezLTx8qNrtmr140EamZ68dCjpO5TioVFmW40TMK5A=;
	b=nhc/9UNiK46WPxsabvjpZtqt9yCNEhRMsMLx66CXz2V0mKDM3k3o375XnXTcUhK8P40c
	 pPsF4K1qiD+l90R7MlsMKyzuqLSnkk/LTJ85H1Sup40dVgHahaA1+sBFV6HubYAfxIZ7n
	 xc5EN59HgkKKJluY39IKlaRzrCNP3CWB8N7INkBHCIFFqxLxPUdVXLCt9yISYjjxib+Yl
	 qraFipbXRGUn+7Df3v5kLtzMzES5+MsOzvA8kRc5xt8bYIybIEPa8da+sBT+W6rHQ2Trx
	 s+Z2zVMBV6ynkACMig6lqZXgBoddiQZWxopYUfvej6aVks0wkAMVIkArtOIq8CRjikg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gnu.org;
	spf=pass smtp.mailfrom=gnu.org;
	dkim=pass header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b=QzHthTUZ;
	arc=none smtp.remote-ip=209.51.188.92
Received: from eggs.gnu.org (eggs.gnu.org [209.51.188.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAD69606A326;
	Thu, 24 Dec 2026 19:24:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAD69606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gnu.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gnu.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b=QzHthTUZ
Received: from fencepost.gnu.org ([2001:470:142:3::e])
	by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
	(Exim 4.90_1)
	(envelope-from <j@gnu.org>)
	id 1xgoQ2-0002Ct-Fq; Thu, 24 Dec 2026 14:24:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=gnu.org;
	s=fencepost-gnu-org; h=MIME-Version:References:Date:In-Reply-To:Subject:To:
	From; bh=5xezLTx8qNrtmr140EamZ68dCjpO5TioVFmW40TMK5A=; b=QzHthTUZQLOh2dLXHXzA
	5IRuZoGe7RwABzmLf4k3hPwSvsTLEl+d1yCk4Nmz7XrOvFakYQXTN43iUlbpmdg6LylljQsCaAYmk
	sCoIfz/tGsKWVFqvSK2LK4fwTnmaQ4CBa7D6W5NH52P3a4N6NXGbUV6rtLFA0hPdtH03H1TaPCmvJ
	Jn07+HGTco64CdvOQqL9aMjZM7oIu6wy1bkRS1V60nmaVCF9AbPgAIWqGkTWVIOW0HTh07hQMJLgx
	KSxsIKy1eMGO7PsbslDsXJ5FhW8oKS3ivGLy8SSM6yOa8QE3M1I0NnHm+PwkMR5P9McjN4qd3ztJ/
	O9tcSW8/S2kfrg==;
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
Subject: [PATCH v6 2/3] drm/fb-helper: Keep blanked outputs off across
 restores
In-Reply-To: <cover.1798137943.git.j@gnu.org>
Date: Fri, 25 Dec 2026 00:52:28 +0530
Message-ID: <ec8188d5a559c4e219f3ac3aaaf0606a37d5fa52.1798137943.git.j@gnu.org>
References: <cover.1798137943.git.j@gnu.org>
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

When fbdev is blanked, drm_fb_helper_blank() commits the fbdev client's
modeset with the CRTCs inactive. A restore commits it again with them
active: drm_lastclose() runs one when the device's last user closes it,
and a hotplug event ends in one. fbcon isn't told and still counts the
console as blanked, so the display stays lit until a key is pressed.
Opening and closing the DRM device, as fwupd does, or plugging in a
display is enough.

Remember the DPMS mode of the last blank request, and on atomic drivers
have unforced restores commit in that mode. Remember it during an oops
too, which unblanks the console without a commit, so that the next
restore lights the outputs. Forced restores, from fbcon's switch back to
text mode and from sysrq, still light the outputs, and set the mode back
to on. Have a hotplug event restore unforced rather than through
drm_fb_helper_set_par(), which forces the restore while a switch to text
mode has left FB_ACTIVATE_KD_TEXT set. Legacy drivers keep committing
with the outputs on, as their DPMS wouldn't apply a configuration that a
hotplug changed.

This depends on "fbcon: Keep a framebuffer's blank state in step with
the console", without which a restore can leave an unblanked console's
display dark.

Claude Code (Claude Opus 5.5) helped me identify the cause and write
this patch and its description, in a session I started to find out why
a blanked laptop panel stayed lit.

Fixes: bbb1e52402b2 ("drm/fb-helper: atomic restore_fbdev_mode()..")
Link: https://lore.kernel.org/r/jxSZB-mm5RDRBSJ5T_QZQ8fpytL0-9CGfU5YvGulxWrGAzaMem1KF_NacZXs49bsxONzoAZYNecuH4CEno9hFmQ3iqXnT1CCN4gs0vVUv_Q=@protonmail.com
Reported-by: Craig Andrews <candrews@integralblue.com>
Closes: https://lore.kernel.org/r/20261219004622.269963-1-candrews@integralblue.com
Tested-by: John Mehawej <john.mehawej@gmail.com>
Cc: stable@vger.kernel.org
Signed-off-by: Anush Veeranala <j@gnu.org>
---
 drivers/gpu/drm/clients/drm_fbdev_helper.c | 68 +++++++++++++++++-----
 include/drm/clients/drm_fbdev_helper.h     | 13 +++++
 2 files changed, 68 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/clients/drm_fbdev_helper.c b/drivers/gpu/drm/clients/drm_fbdev_helper.c
index 415764ee0..003609aa9 100644
--- a/drivers/gpu/drm/clients/drm_fbdev_helper.c
+++ b/drivers/gpu/drm/clients/drm_fbdev_helper.c
@@ -89,6 +89,7 @@ __drm_fb_helper_restore_fbdev_mode_unlocked(struct drm_fb_helper *fb_helper,
 					    bool force)
 {
 	bool do_delayed;
+	int dpms_mode;
 	int ret;
 
 	if (!drm_fbdev_emulation || !fb_helper)
@@ -98,6 +99,7 @@ __drm_fb_helper_restore_fbdev_mode_unlocked(struct drm_fb_helper *fb_helper,
 		return 0;
 
 	mutex_lock(&fb_helper->lock);
+	dpms_mode = READ_ONCE(fb_helper->dpms_mode);
 	if (force) {
 		/*
 		 * Yes this is the _locked version which expects the master lock
@@ -105,6 +107,23 @@ __drm_fb_helper_restore_fbdev_mode_unlocked(struct drm_fb_helper *fb_helper,
 		 * racing here, see drm_fb_helper_set_par().
 		 */
 		ret = drm_client_modeset_commit_locked(&fb_helper->client);
+		/*
+		 * Forced restores light the outputs, blanked or not: fbcon
+		 * forces one when switching back to text mode and then
+		 * unblanks, and sysrq forces one to show the console. Later
+		 * restores, such as the delayed hotplug's below, keep them on.
+		 * A failed commit leaves them as they were.
+		 */
+		if (!ret)
+			WRITE_ONCE(fb_helper->dpms_mode, DRM_MODE_DPMS_ON);
+	} else if (dpms_mode != DRM_MODE_DPMS_ON &&
+		   drm_drv_uses_atomic_modeset(fb_helper->dev)) {
+		/*
+		 * Keep blanked outputs off. Legacy DPMS doesn't commit the
+		 * configuration, so legacy drivers keep committing it with the
+		 * outputs on.
+		 */
+		ret = drm_client_modeset_dpms(&fb_helper->client, dpms_mode);
 	} else {
 		ret = drm_client_modeset_commit(&fb_helper->client);
 	}
@@ -130,7 +149,9 @@ __drm_fb_helper_restore_fbdev_mode_unlocked(struct drm_fb_helper *fb_helper,
  *
  * This helper should be called from fbdev emulation's &drm_client_funcs.restore
  * callback. It ensures that the user isn't greeted with a black screen when the
- * userspace compositor releases the display device.
+ * userspace compositor releases the display device. On atomic drivers, if
+ * fbdev is blanked, the outputs stay off unless @force is set, which turns them
+ * on until the next blank request.
  *
  * Returns:
  * 0 on success, or a negative errno code otherwise.
@@ -141,13 +162,27 @@ int drm_fb_helper_restore_fbdev_mode_unlocked(struct drm_fb_helper *fb_helper, b
 }
 EXPORT_SYMBOL(drm_fb_helper_restore_fbdev_mode_unlocked);
 
-static void drm_fb_helper_dpms(struct fb_info *info, int dpms_mode)
+static int drm_fb_helper_dpms(struct fb_info *info, int dpms_mode)
 {
 	struct drm_fb_helper *fb_helper = info->par;
 
+	/*
+	 * Record the mode even when an oops or a DRM master keeps it from
+	 * being committed: fbcon counts the console blanked or unblanked all
+	 * the same, and the next restore applies it. An oops can't take the
+	 * lock.
+	 */
+	if (oops_in_progress) {
+		WRITE_ONCE(fb_helper->dpms_mode, dpms_mode);
+		return -EBUSY;
+	}
+
 	mutex_lock(&fb_helper->lock);
+	WRITE_ONCE(fb_helper->dpms_mode, dpms_mode);
 	drm_client_modeset_dpms(&fb_helper->client, dpms_mode);
 	mutex_unlock(&fb_helper->lock);
+
+	return 0;
 }
 
 /**
@@ -157,32 +192,31 @@ static void drm_fb_helper_dpms(struct fb_info *info, int dpms_mode)
  */
 int drm_fb_helper_blank(int blank, struct fb_info *info)
 {
-	if (oops_in_progress)
-		return -EBUSY;
+	int ret = 0;
 
 	switch (blank) {
 	/* Display: On; HSync: On, VSync: On */
 	case FB_BLANK_UNBLANK:
-		drm_fb_helper_dpms(info, DRM_MODE_DPMS_ON);
+		ret = drm_fb_helper_dpms(info, DRM_MODE_DPMS_ON);
 		break;
 	/* Display: Off; HSync: On, VSync: On */
 	case FB_BLANK_NORMAL:
-		drm_fb_helper_dpms(info, DRM_MODE_DPMS_STANDBY);
+		ret = drm_fb_helper_dpms(info, DRM_MODE_DPMS_STANDBY);
 		break;
 	/* Display: Off; HSync: Off, VSync: On */
 	case FB_BLANK_HSYNC_SUSPEND:
-		drm_fb_helper_dpms(info, DRM_MODE_DPMS_STANDBY);
+		ret = drm_fb_helper_dpms(info, DRM_MODE_DPMS_STANDBY);
 		break;
 	/* Display: Off; HSync: On, VSync: Off */
 	case FB_BLANK_VSYNC_SUSPEND:
-		drm_fb_helper_dpms(info, DRM_MODE_DPMS_SUSPEND);
+		ret = drm_fb_helper_dpms(info, DRM_MODE_DPMS_SUSPEND);
 		break;
 	/* Display: Off; HSync: Off, VSync: Off */
 	case FB_BLANK_POWERDOWN:
-		drm_fb_helper_dpms(info, DRM_MODE_DPMS_OFF);
+		ret = drm_fb_helper_dpms(info, DRM_MODE_DPMS_OFF);
 		break;
 	}
-	return 0;
+	return ret;
 }
 EXPORT_SYMBOL(drm_fb_helper_blank);
 
@@ -372,6 +406,7 @@ void drm_fb_helper_prepare(struct drm_device *dev, struct drm_fb_helper *helper,
 	helper->funcs = funcs;
 	helper->dev = dev;
 	helper->preferred_bpp = preferred_bpp;
+	helper->dpms_mode = DRM_MODE_DPMS_ON;
 }
 EXPORT_SYMBOL(drm_fb_helper_prepare);
 
@@ -1193,8 +1228,7 @@ EXPORT_SYMBOL(drm_fb_helper_check_var);
  * @info: fbdev registered by the helper
  *
  * This will let fbcon do the mode init and is called at initialization time by
- * the fbdev core when registering the driver, and later on through the hotplug
- * callback.
+ * the fbdev core when registering the driver.
  */
 int drm_fb_helper_set_par(struct fb_info *info)
 {
@@ -1826,7 +1860,15 @@ int drm_fb_helper_hotplug_event(struct drm_fb_helper *fb_helper)
 	drm_setup_crtcs_fb(fb_helper);
 	mutex_unlock(&fb_helper->lock);
 
-	drm_fb_helper_set_par(fb_helper->info);
+	/*
+	 * Not drm_fb_helper_set_par(), which forces the restore while
+	 * FB_ACTIVATE_KD_TEXT is set in info->var.activate. fbcon clears it
+	 * only when it next draws, so a switch to text mode while fbcon is
+	 * suspended leaves it set, and a forced restore lights blanked
+	 * outputs.
+	 */
+	if (!oops_in_progress)
+		__drm_fb_helper_restore_fbdev_mode_unlocked(fb_helper, false);
 
 	return 0;
 }
diff --git a/include/drm/clients/drm_fbdev_helper.h b/include/drm/clients/drm_fbdev_helper.h
index 7575aaf34..5debf6a4e 100644
--- a/include/drm/clients/drm_fbdev_helper.h
+++ b/include/drm/clients/drm_fbdev_helper.h
@@ -187,6 +187,19 @@ struct drm_fb_helper {
 	 */
 	bool deferred_setup;
 
+	/**
+	 * @dpms_mode:
+	 *
+	 * DPMS mode of the last blank request, or %DRM_MODE_DPMS_ON after a
+	 * forced restore that committed. On atomic drivers, restores that
+	 * aren't forced keep the outputs in this mode, as nothing tells fbcon
+	 * that they turned them on.
+	 *
+	 * Protected by @lock, but written without it during an oops, so read
+	 * with READ_ONCE() and written with WRITE_ONCE().
+	 */
+	int dpms_mode;
+
 	/**
 	 * @preferred_bpp:
 	 *
-- 
2.47.3

