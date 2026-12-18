Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.51.188.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591039;
	b=0ReQcyj0zcXbWAsS3GvkCwbSSYp62/fcVhcs+zoh45e9yTfEPqlzH8eg5IMq8JsusfYe
	 xRZxK3P7HyoGTVXir5Z/Bfb4mE3DwrIw3KSPkoRM2n/Avn/TnEPeG8MfE1fFmUuswLWnj
	 5BI2hPfg9BphnZm0yH0St8BXHiyHp0T+BXwnp+BRe51Sq9LCHmqQvP21JFlPjigWnxAO+
	 mzziJ3hESiIeuHHXbYgt/ckBuUQONYnqZYEEvLx5hqSP0S7oo7NzeDrX3Z4ItVWhvnSW9
	 Yd6dvQ8uTmiP4xsiJKwdFRXqQyEWg2epTa4zvwazvwEsbl9lEvjkzRjyXVYrVI0Q6Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591039;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 Date:Message-ID:References:User-Agent:MIME-Version:Content-Type;
	bh=HzanHd8rMOqkNGG7itv7aYyyANKIwqGl30/ugq/eDPA=;
	b=y7tYjkAl9Muey6gM988rEjQtCDZ99pi6Id4J2UdYvPDQPoFehrmCYXwo3zCFqYLnFrzi
	 qUWQtdpXNr6rreA9yLPkczECW7F6Pt+aSSMsIReAxk48PllGWQGNQHeYbHXu9nosv8+g9
	 ejfj4JlMnCRGBxTzdejDsU/8vbLWbTpcQ/EG/7fRlwgXXjCfuL4Nn8smYuzDiTLYri0SL
	 jdOltAWzrVoZsntXXfn+NSY552kkx8Dr3nexESdrv1OD126PeAZRonvXLN3MPqy4ExuLF
	 ISa7XTcpjY9y2KnX3XcixNv/Mg6MYLg0CpP9nT5OCALf8wRZ6qHeCxzPb7XkNEvpo0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gnu.org;
	spf=pass smtp.mailfrom=gnu.org;
	dkim=pass header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b=MD78uyrY;
	arc=none smtp.remote-ip=209.51.188.92
Received: from eggs.gnu.org (eggs.gnu.org [209.51.188.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36E1D606A333;
	Fri, 18 Dec 2026 10:50:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36E1D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gnu.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gnu.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b=MD78uyrY
Received: from fencepost.gnu.org ([2001:470:142:3::e])
	by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
	(Exim 4.90_1)
	(envelope-from <j@gnu.org>)
	id 1xeVXp-0001ac-Ql; Fri, 18 Dec 2026 05:50:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=gnu.org;
	s=fencepost-gnu-org; h=MIME-Version:References:Date:In-Reply-To:Subject:To:
	From; bh=HzanHd8rMOqkNGG7itv7aYyyANKIwqGl30/ugq/eDPA=; b=MD78uyrYnzqNDazn0vk/
	Kibl7wAqDiJj3OXLFReueEON8SX48ik7iQ2ZJv1yUu+Y+TRBtMfV80Nqr6OPgY1fC4ylAo0BDVOFW
	K5M+TtN1QQrInt/JBPDqHR4/ev4IDa7dqrgNnP+RUpMx+IWKXy4k2FE85UFolayz9xK4QzgDuFmmC
	ySKJx0ovUHAKj1QJD4/ehCQh5aw75XHirzn/FXqWKVcntuy402ZlggKyDTcvwrWhPQXsFLE61jHx5
	RqUiE5C1pO+B9LBh4hKaKhAediZd6u1Xt+epzc9JOAQO7UGlYy33VIY4iwzOAnqZXn5aQHijleEIL
	x1oURHXN7IkLVg==;
From: Anush Veeranala <j@gnu.org>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
    Maxime Ripard <mripard@kernel.org>,
    Thomas Zimmermann <tzimmermann@suse.de>,
    Helge Deller <deller@gmx.de>
Cc: David Airlie <airlied@gmail.com>,
    Simona Vetter <simona@ffwll.ch>,
    Rob Clark <robin.clark@oss.qualcomm.com>,
    Scott Wells <gscottwells@protonmail.com>,
    dri-devel@lists.freedesktop.org,
    linux-fbdev@vger.kernel.org,
    linux-kernel@vger.kernel.org
Subject: [PATCH v5 3/3] drm/fb-helper: Keep blanked outputs off across pans
In-Reply-To: <cover.1797587418.git.j@gnu.org>
Date: Fri, 18 Dec 2026 16:18:25 +0530
Message-ID: <c962204d5f4efd2f319dc244edf6e29231373ebd.1797587418.git.j@gnu.org>
References: <cover.1797587418.git.j@gnu.org>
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

While fb_helper->dpms_mode isn't on, check the new offsets with
drm_client_modeset_check(), so that offsets a CRTC can't show are still
refused, and skip the commit, leaving the offsets stored in the
client's modesets. Committing them with the CRTCs inactive would need a
drm_client_modeset_dpms() for callers that hold the master lock, as
drm_fb_helper_pan_display() does.

Claude Code (Claude Opus 5.5) helped me identify the cause and write
this patch and its description, in a session I started to find out why
a blanked laptop panel stayed lit.

Fixes: 1edf0269f02d ("drm/fb-helper: atomic pan_display()..")
Signed-off-by: Anush Veeranala <j@gnu.org>
---
 drivers/gpu/drm/clients/drm_fbdev_helper.c | 14 +++++++++++++-
 include/drm/clients/drm_fbdev_helper.h     |  6 +++---
 2 files changed, 16 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/clients/drm_fbdev_helper.c b/drivers/gpu/drm/clients/drm_fbdev_helper.c
index 63bc96cff..7b9d2ee54 100644
--- a/drivers/gpu/drm/clients/drm_fbdev_helper.c
+++ b/drivers/gpu/drm/clients/drm_fbdev_helper.c
@@ -1275,7 +1275,16 @@ static int pan_display_atomic(struct fb_var_screeninfo *var,
 	dy = var->yoffset - info->var.yoffset;
 	pan_set(fb_helper, dx, dy);
 
-	ret = drm_client_modeset_commit_locked(&fb_helper->client);
+	/*
+	 * Keep blanked outputs off, leaving the new offsets stored in the
+	 * client's modesets. Check them now, so that offsets a CRTC can't show
+	 * are refused here, as a commit refuses them, rather than making the
+	 * unblank's commit fail and leaving the outputs off.
+	 */
+	if (fb_helper->dpms_mode == DRM_MODE_DPMS_ON)
+		ret = drm_client_modeset_commit_locked(&fb_helper->client);
+	else
+		ret = drm_client_modeset_check(&fb_helper->client);
 	if (!ret) {
 		info->var.xoffset = var->xoffset;
 		info->var.yoffset = var->yoffset;
@@ -1317,6 +1326,9 @@ static int pan_display_legacy(struct fb_var_screeninfo *var,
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
index 7f598d9d2..95349ee4c 100644
--- a/include/drm/clients/drm_fbdev_helper.h
+++ b/include/drm/clients/drm_fbdev_helper.h
@@ -191,9 +191,9 @@ struct drm_fb_helper {
 	 * @dpms_mode:
 	 *
 	 * DPMS mode of the last blank request, or %DRM_MODE_DPMS_ON after a
-	 * forced restore. On atomic drivers, restores that aren't forced keep
-	 * the outputs in this mode, as nothing tells fbcon that they turned
-	 * them on.
+	 * forced restore. On atomic drivers, pans and restores that aren't
+	 * forced keep the outputs in this mode, as nothing tells fbcon that
+	 * they turned them on.
 	 *
 	 * Protected by @lock.
 	 */
-- 
2.47.3

