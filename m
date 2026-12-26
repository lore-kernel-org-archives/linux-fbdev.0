Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.51.188.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798283759;
	b=0syrhGeKk5nlL1O+V+YHiwnv2nIgnx02MqS2firmkqM8Wbzqb78UIPXgaxq4uQG3pz0k
	 nu0ENbZfj8fGJU3HKGFIe5HUTp0W/m+rhHPSv3xp7DGQ+U0imQg9VUBWUBu631GF4oyiJ
	 qSEi/PoNLPzBju9AyYQnJZfKrtB9q7+YYk6O12TX5wbsp9iFRYl3Q3Iyxsj4dWp0M6Ypf
	 N6GnNtwYAgpNvPpMYQzTUjzy/EL03oJpOqHesaWtBJdIncxgRRMJ9BN+iu0ru9UpDspLI
	 gKf9+hNETbnM0GWhQ0yEBfOBKVFVNlhBbQWduhFV4LKWGHF3yED3SoZLBljK1ID8miw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798283759;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 Date:Message-ID:References:User-Agent:MIME-Version:Content-Type;
	bh=F4HlrDaT/nn9QevV0qzpUhqPqlzbI7ME63HQNAwkRI4=;
	b=ROkh74lKAfk1hwj1mccji7pLbZ469J4mFKA26seigO5YL62WFFx/BYVTrN+cWsgk0bPh
	 Pc23XE34mxQVbbN+GR7BRvBFFIhbGHlD+rXY8yTq6NQMDWSzxbjVihPKBB+1gvxWhEJSz
	 YX0zGXIIVTtZRidb2KleXYFCyF/9hO+USx8z+WQHCvPAJ1ydHTNwAiYjDX1ECzpLwCTJ4
	 txC1TZNEVFTvBVY8G1VpEF2fjn8Vouw1ZQ/r9Ml+Bl1x3/bA5Bo9qB9FVZhutB/nLTs98
	 wjcy4TEa3mSGkDE43H7VKusfKM0oqXcVf82Mg0DfemD02QcCm1PceGEzjdJEAfnKHlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gnu.org;
	spf=pass smtp.mailfrom=gnu.org;
	dkim=pass header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b=AlOJNdRs;
	arc=none smtp.remote-ip=209.51.188.92
Received: from eggs.gnu.org (eggs.gnu.org [209.51.188.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F449606A31A;
	Sat, 26 Dec 2026 11:15:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F449606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gnu.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gnu.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b=AlOJNdRs
Received: from fencepost.gnu.org ([2001:470:142:3::e])
	by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
	(Exim 4.90_1)
	(envelope-from <j@gnu.org>)
	id 1xhPkh-0006FK-UO; Sat, 26 Dec 2026 06:15:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=gnu.org;
	s=fencepost-gnu-org; h=MIME-Version:References:Date:In-Reply-To:Subject:To:
	From; bh=F4HlrDaT/nn9QevV0qzpUhqPqlzbI7ME63HQNAwkRI4=; b=AlOJNdRsp5H2LTUucU5p
	AXgXt3XtdkiXSxuyxMV7Vx3DXEWVoVT+lQW25OkyJkzUhMSYr8Ny6fU+cDEtiCIBgDSSEFGlc9tlp
	PMMGK0G6qzF2JavCM4R+N6I/vAMlTo60KNOkocUXnfBk8NuAwdfQEj6zgDWKrUB8uVNGr8iKNHNbz
	2eaoGRF0vewaROrb28s5XCLevtKnzjlqspnVy0OgIs3YWqAh3BrcmZ6bG3IwMv3cVTr/di32ca0lE
	YoVNmbz4mMud1BZjsLoNFoInwLkKzlYYB8RKNKbWgU7X8+mZb1zgasDh6ZXifelhikKb4v6cEGb/b
	5KBYhwVLP25cgg==;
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
Subject: [PATCH v7 1/3] fbcon: Keep a framebuffer's blank state in step with
 the console
In-Reply-To: <cover.1798282399.git.j@gnu.org>
Date: Sat, 26 Dec 2026 16:44:11 +0530
Message-ID: <97bd0ebac43c555b446134dc0f446fa6848b3f77.1798282399.git.j@gnu.org>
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

fbcon blanks and unblanks only the framebuffer of the console in front,
in text mode, and doesn't act on a blank of any other made through sysfs
or FBIOBLANK. So a framebuffer can stay blanked under an unblanked
console: after an unblank while another framebuffer's console is in
front or while the framebuffer is suspended, after such a blank, or
after fbcon gives the framebuffer up and takes it back. Neither a switch
to its console nor a key press unblanks it.

On atomic DRM drivers, the switch's fb_set_par() and pan light it
anyway, but in the first case fbcon still counts it blanked and skips
it at the next blank, so it stays lit.

Record in fbcon's state each blank and unblank made through sysfs or
FBIOBLANK that fb_blank() applies, whichever console is in front, and
have fbcon_switch() unblank a framebuffer that state says is blanked
while the console isn't. Keep the state in a new fb_info field while
fbcon isn't using the framebuffer, rather than in fb_info's blank, which
register_framebuffer() sets to powered down for a driver with fb_blank.
With fbcon on only some VTs (fbcon=vc:), the VT it last drew on can be
deallocated while another is in front: record a blank made then too,
rather than dereferencing that VT's NULL vc_data.

Claude Code (Claude Opus 5.5) helped me write this patch and its
description.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Tested-by: Craig Andrews <candrews@integralblue.com>
Cc: stable@vger.kernel.org
Signed-off-by: Anush Veeranala <j@gnu.org>
---
 drivers/video/fbdev/core/fbcon.c | 39 +++++++++++++++++++++++++-------
 drivers/video/fbdev/core/fbcon.h |  5 ++--
 drivers/video/fbdev/core/fbmem.c |  2 +-
 include/linux/fb.h               |  2 ++
 4 files changed, 37 insertions(+), 11 deletions(-)

diff --git a/drivers/video/fbdev/core/fbcon.c b/drivers/video/fbdev/core/fbcon.c
index 7720dfc80..49422cd3d 100644
--- a/drivers/video/fbdev/core/fbcon.c
+++ b/drivers/video/fbdev/core/fbcon.c
@@ -765,6 +765,7 @@ static void fbcon_release(struct fb_info *info)
 	if (info->fbcon_par) {
 		struct fbcon_par *par = info->fbcon_par;
 
+		info->fbcon_blank_state = par->blank_state;
 		fbcon_del_cursor_work(info);
 		kfree(par->cursor_state.mask);
 		kfree(par->cursor_data);
@@ -801,6 +802,7 @@ static int fbcon_open(struct fb_info *info)
 
 	INIT_DELAYED_WORK(&par->cursor_work, fb_flashcursor);
 	par->info = info;
+	par->blank_state = info->fbcon_blank_state;
 	info->fbcon_par = par;
 	par->cur_blink_jiffies = HZ / 5;
 
@@ -2189,6 +2191,19 @@ static bool fbcon_switch(struct vc_data *vc)
 			fbcon_del_cursor_work(old_info);
 	}
 
+	/*
+	 * fbcon blanks and unblanks only the framebuffer of the console in
+	 * front, so this one can be blanked while the console isn't. Where
+	 * fb_blank() failed, fbcon blanked it in software, which the switch's
+	 * redraw undoes, so it counts as unblanked either way, as in
+	 * fbcon_unblank().
+	 */
+	if (!console_blanked && fbcon_is_active(vc, info) &&
+	    par->blank_state != FB_BLANK_UNBLANK) {
+		par->blank_state = FB_BLANK_UNBLANK;
+		fb_blank(info, FB_BLANK_UNBLANK);
+	}
+
 	if (!fbcon_is_active(vc, info) || par->blank_state != FB_BLANK_UNBLANK)
 		fbcon_del_cursor_work(info);
 	else
@@ -3080,25 +3095,33 @@ int fbcon_fb_registered(struct fb_info *info)
 	return ret;
 }
 
-void fbcon_fb_blanked(struct fb_info *info, int blank)
+void fbcon_fb_blanked(struct fb_info *info, int blank, int ret)
 {
 	struct fbcon_par *par = info->fbcon_par;
 	struct vc_data *vc;
 
-	if (!par || par->currcon < 0)
-		return;
-
-	vc = vc_cons[par->currcon].d;
-	if (vc->vc_mode != KD_TEXT || fbcon_info_from_console(par->currcon) != info)
+	/*
+	 * Record the state fb_blank() left, as fbcon_blank() and
+	 * fbcon_unblank() record theirs only while fbcon draws on the
+	 * framebuffer.
+	 */
+	if (!par) {
+		if (!ret)
+			info->fbcon_blank_state = info->blank;
 		return;
+	}
 
-	if (con_is_visible(vc)) {
+	vc = par->currcon < 0 ? NULL : vc_cons[par->currcon].d;
+	if (vc && vc->vc_mode == KD_TEXT && con_is_visible(vc) &&
+	    fbcon_info_from_console(par->currcon) == info) {
 		if (blank)
 			do_blank_screen(0);
 		else
 			do_unblank_screen(0);
 	}
-	par->blank_state = blank;
+
+	if (!ret)
+		par->blank_state = info->blank;
 }
 
 void fbcon_new_modelist(struct fb_info *info)
diff --git a/drivers/video/fbdev/core/fbcon.h b/drivers/video/fbdev/core/fbcon.h
index d93a89877..6c3a5d977 100644
--- a/drivers/video/fbdev/core/fbcon.h
+++ b/drivers/video/fbdev/core/fbcon.h
@@ -260,7 +260,7 @@ void fbcon_delete_modelist(struct list_head *head);
 void fbcon_new_modelist(struct fb_info *info);
 void fbcon_get_requirement(struct fb_info *info,
 			   struct fb_blit_caps *caps);
-void fbcon_fb_blanked(struct fb_info *info, int blank);
+void fbcon_fb_blanked(struct fb_info *info, int blank, int ret);
 int  fbcon_modechange_possible(struct fb_info *info,
 			       struct fb_var_screeninfo *var);
 void fbcon_update_vcs(struct fb_info *info, bool all);
@@ -281,7 +281,8 @@ static inline void fbcon_delete_modelist(struct list_head *head) {}
 static inline void fbcon_new_modelist(struct fb_info *info) {}
 static inline void fbcon_get_requirement(struct fb_info *info,
 					 struct fb_blit_caps *caps) {}
-static inline void fbcon_fb_blanked(struct fb_info *info, int blank) {}
+static inline void fbcon_fb_blanked(struct fb_info *info, int blank,
+				    int ret) {}
 static inline int  fbcon_modechange_possible(struct fb_info *info,
 				struct fb_var_screeninfo *var) { return 0; }
 static inline void fbcon_update_vcs(struct fb_info *info, bool all) {}
diff --git a/drivers/video/fbdev/core/fbmem.c b/drivers/video/fbdev/core/fbmem.c
index c8aa163b0..44c46b510 100644
--- a/drivers/video/fbdev/core/fbmem.c
+++ b/drivers/video/fbdev/core/fbmem.c
@@ -430,7 +430,7 @@ int fb_blank_from_user(struct fb_info *info, int blank)
 	int ret = fb_blank(info, blank);
 
 	/* might again call into fb_blank */
-	fbcon_fb_blanked(info, blank);
+	fbcon_fb_blanked(info, blank, ret);
 
 	return ret;
 }
diff --git a/include/linux/fb.h b/include/linux/fb.h
index e9a26e823..50e3fb960 100644
--- a/include/linux/fb.h
+++ b/include/linux/fb.h
@@ -503,6 +503,8 @@ struct fb_info {
 #define FBINFO_STATE_RUNNING	0
 #define FBINFO_STATE_SUSPENDED	1
 	u32 state;			/* Hardware state i.e suspend */
+	/* fbcon use-only: blank state while fbcon_par is NULL */
+	int fbcon_blank_state;
 	struct fbcon_par *fbcon_par;    /* fbcon use-only private area */
 	/* From here on everything is device dependent */
 	void *par;
-- 
2.47.3

