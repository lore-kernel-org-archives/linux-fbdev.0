Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.51.188.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798140259;
	b=oXxov4Yau7yI4+C2umTpCz3+sAmKuRmjA/EyXOVrgUYrmpawOc6FzuLiIakXq+JvS2gH
	 sW19L7Uw20GCGER7H+xDNQtf8KGmIheHDoVpwwAE8oHUsuFztisYXI9UkE7SGjojMOIfW
	 Pxskqn6i93YziFI1TF+AtNT2L566kLRPdWN6W52ssjAqC9TT2Nxwmj0eWmQb/LrsgUhw4
	 cv+IsQLscmr3UNcg4vk2FjJNjAz9IJzhSojmglE3W5VF+gaMF6qF/j2Yqchy/M7crJi6/
	 6rCw9q1PIu03zOE+fonlr3VHAhpDr5TtaPPc46lD1Gttk9Fo+NsIt++odESoMAHg+Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798140259;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 Date:Message-ID:References:User-Agent:MIME-Version:Content-Type;
	bh=Jn0K+fudUzjIPf+5yoLgDWOqHPfQRm5RoumGBl07X0c=;
	b=wM4oJKQnEB+4Ek6FXz6EXQsApl3Gj8l02nt4MOoMV0dQ8I08ghnzprTYObXvTq5ehu06
	 xZWrGsYu1qaw+kStQDvjE2pedBYfc/V6zSp7yTs60Uv44wGHaHfyBUjbQGGNS6+PcEsTt
	 HeFQYEFGedeLnLKjpQHKPgSjTOdhewej3EhKATr96xmdbNhOeqhDDfn0saRJge3R1oR5R
	 i3u3zCf+87PCtHQd5kZQEeQr5BUh1+drpKn+TKYUhyu5HXRjQvQbPQiyp6ZNWJl1G2bzg
	 Cvp3jRR2mWArXiairZ9qVBITO/E/I+4Pf/wMiBRUauF2bzozTFbwFqv0CrIb8kIwMfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gnu.org;
	spf=pass smtp.mailfrom=gnu.org;
	dkim=pass header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b=d+iCLsJL;
	arc=none smtp.remote-ip=209.51.188.92
Received: from eggs.gnu.org (eggs.gnu.org [209.51.188.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB254606A31F;
	Thu, 24 Dec 2026 19:24:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB254606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gnu.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gnu.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b=d+iCLsJL
Received: from fencepost.gnu.org ([2001:470:142:3::e])
	by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
	(Exim 4.90_1)
	(envelope-from <j@gnu.org>)
	id 1xgoQD-0003d7-GK; Thu, 24 Dec 2026 14:24:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=gnu.org;
	s=fencepost-gnu-org; h=MIME-Version:References:Date:In-Reply-To:Subject:To:
	From; bh=Jn0K+fudUzjIPf+5yoLgDWOqHPfQRm5RoumGBl07X0c=; b=d+iCLsJLVS3p/WM6BbMK
	utFu9FQv5g5qieA3v1UhqTPkesqKw1kEhVqhN/nKYSISDzHSeiJEP/W3NtDCfT2Wa9M6moEwOMDSa
	Sq2qdSaO9iJC6G+vnnTLKGAgSwgk1JYrJyOG0I4ry3Fnii8UldhZ50qGl3xDxkgh6OYYB4unJqeL2
	NYVbmPYd8LHbOk9HOJTPr2bdw75Lt3uCUGmeLEL9ZGgHHHNBk6qJAhHaIJrhXqZgCCGe0J+I+0w9q
	egNEy+/qX/9nG5c31NX23lYUdjbU7VTvfMwKT7NYpTOWNiv4vnHT+q3qtGpyjohSV4AeWmuymkYhS
	4e1B4FbSHzKkdw==;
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
Subject: [PATCH v6 3/3] drm/fb-helper: Keep blanked outputs off across pans
In-Reply-To: <cover.1798137943.git.j@gnu.org>
Date: Fri, 25 Dec 2026 00:53:27 +0530
Message-ID: <25758dd64b9ea382357863a8bb40499a023e2334.1798137943.git.j@gnu.org>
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
Cc: stable@vger.kernel.org
Signed-off-by: Anush Veeranala <j@gnu.org>
---
 drivers/gpu/drm/clients/drm_fbdev_helper.c | 14 +++++++++++++-
 include/drm/clients/drm_fbdev_helper.h     |  6 +++---
 2 files changed, 16 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/clients/drm_fbdev_helper.c b/drivers/gpu/drm/clients/drm_fbdev_helper.c
index 003609aa9..8dcabfbd4 100644
--- a/drivers/gpu/drm/clients/drm_fbdev_helper.c
+++ b/drivers/gpu/drm/clients/drm_fbdev_helper.c
@@ -1285,7 +1285,16 @@ static int pan_display_atomic(struct fb_var_screeninfo *var,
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
@@ -1327,6 +1336,9 @@ static int pan_display_legacy(struct fb_var_screeninfo *var,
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

