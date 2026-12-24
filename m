Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.51.188.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798140240;
	b=ixZFfmEAewb3nVlRbHi/28uZLKrL0KLu3m+U7jNySzeRQqQkwWC6yq0OIbv3vvUzq0Rk
	 UftWMetgQzOcQnBQAbedRAJ8Fe2R+sm/hKW225W0nfdazNYZPQSGvAiWqnw0SWQ/82Ona
	 8HK9543XxWhXxi7lZIMBRk3XcJm4Hj3SqIWZEg0+ATYyfoRLopEMA2IGoBHYYgRA1xd1Q
	 sUIh1B3v0MzmqomGgfGUTazVguM6uEEJhuKbkIYEdzfx8azsqabr6PK7MXcWGd7mhym4G
	 izLoJI6eAbAEAq8LYb53EnwqWvJzPyiQbXEE4Axvl9iYSzqXGEWwloZw5SIvwvdIG6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798140240;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 Date:Message-ID:References:User-Agent:MIME-Version:Content-Type;
	bh=3HqTvWinoy1n8buX/zlN5VwSez8fXIq0dfJ66IHdYXU=;
	b=Cf+mpOzN9tVoEIfs2M40t+7KLytWYkc/s61mBp+uyFDy5BeLrO42oFvZDePRtk82i51g
	 vItB2tvX9SxnPF4WNEWS5lkq3tv5YkTKNnD+R8exlLt0yMzrMUG5xE/maq45e8UP2Hcqj
	 wM2sx5Rhx7OPWBci8WjEKiNbU33yh0HQUoY0Xssk/EjGSAhmL83b0E71D/tOYDxrQK3Wr
	 0EpDMQGloWDKp0w+NqTfPdaoi4IjzylgfStlO0DH2ZGCUW/Wl8K934i+BEUPTaA3M4J64
	 M7K29E5BhzVSR7ZymUSLN5P+6AVi2sA22VYPh1mwF6GCgHGxJUCv8ZTQGf9KpWN2Dkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gnu.org;
	spf=pass smtp.mailfrom=gnu.org;
	dkim=pass header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b=MWp271Vk;
	arc=none smtp.remote-ip=209.51.188.92
Received: from eggs.gnu.org (eggs.gnu.org [209.51.188.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C292E606A687;
	Thu, 24 Dec 2026 19:23:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C292E606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gnu.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gnu.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=fencepost-gnu-org header.b=MWp271Vk
Received: from fencepost.gnu.org ([2001:470:142:3::e])
	by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
	(Exim 4.90_1)
	(envelope-from <j@gnu.org>)
	id 1xgoPr-0000sS-Tg; Thu, 24 Dec 2026 14:23:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=gnu.org;
	s=fencepost-gnu-org; h=MIME-Version:References:Date:In-Reply-To:Subject:To:
	From; bh=3HqTvWinoy1n8buX/zlN5VwSez8fXIq0dfJ66IHdYXU=; b=MWp271VkpZ0zm3WDERR8
	d19mpOY8ONX36IYSulZEJEqm3OnsRwYUfQgZQvlimicUy96jWNigLvT9gwMzTp/z0gYqfklTT4JUg
	wQ1TmQftieT/FtKAJamHG1ZjXg84wo2C5Sq3oBnvDmARatbuqbBSMa6Xo9Bfxrf9ITtSe5rwhsRVK
	pjP6t8GN4VXfvqE/tzr+eb2dJLOPIIl09+XgGGQDpWr8BhjHCLgZ9gbmABz2QqF1g0EtXpo2T5UEJ
	qcabsAHLDiR7gzU1RwZq8t7pTgqXhBHyL/rSaaEIglVKGtdLT7+G2kAww/f3HBqf7WU3FJeic1VRz
	su0KF6HWLM5EpQ==;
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
Subject: [PATCH v6 1/3] fbcon: Keep a framebuffer's blank state in step with
 the console
In-Reply-To: <cover.1798137943.git.j@gnu.org>
Date: Fri, 25 Dec 2026 00:52:00 +0530
Message-ID: <4924a756bbd3b382e621958fa224a0f2dcf5b38f.1798137943.git.j@gnu.org>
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

Record in fbcon's state each blank and unblank that fb_blank() applies
to a framebuffer fbcon isn't drawing on, and have fbcon_switch() unblank
a framebuffer that state says is blanked while the console isn't. Keep
the state in a new fb_info field while fbcon isn't using the
framebuffer, rather than in fb_info's blank, which
register_framebuffer() sets to powered down for a driver with fb_blank.
With fbcon on only some VTs (fbcon=vc:), the VT it last drew on can be
deallocated while another is in front: record a blank made then too,
rather than dereferencing that VT's NULL vc_data.

Claude Code (Claude Opus 5.5) helped me write this patch and its
description.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Anush Veeranala <j@gnu.org>
---
 drivers/video/fbdev/core/fbcon.c | 44 ++++++++++++++++++++++++--------
 drivers/video/fbdev/core/fbcon.h |  5 ++--
 drivers/video/fbdev/core/fbmem.c |  2 +-
 include/linux/fb.h               |  2 ++
 4 files changed, 40 insertions(+), 13 deletions(-)

diff --git a/drivers/video/fbdev/core/fbcon.c b/drivers/video/fbdev/core/fbcon.c
index 7720dfc80..55f3f0acf 100644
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
@@ -3080,24 +3095,33 @@ int fbcon_fb_registered(struct fb_info *info)
 	return ret;
 }
 
-void fbcon_fb_blanked(struct fb_info *info, int blank)
+void fbcon_fb_blanked(struct fb_info *info, int blank, int ret)
 {
 	struct fbcon_par *par = info->fbcon_par;
 	struct vc_data *vc;
 
-	if (!par || par->currcon < 0)
+	/*
+	 * Record what fb_blank() applied to a framebuffer fbcon isn't drawing
+	 * on, which fbcon_open(), fbcon_switch() and fbcon_unblank() go by.
+	 */
+	if (!par) {
+		if (!ret)
+			info->fbcon_blank_state = info->blank;
 		return;
+	}
 
-	vc = vc_cons[par->currcon].d;
-	if (vc->vc_mode != KD_TEXT || fbcon_info_from_console(par->currcon) != info)
+	vc = par->currcon < 0 ? NULL : vc_cons[par->currcon].d;
+	if (!vc || vc->vc_mode != KD_TEXT || !con_is_visible(vc) ||
+	    fbcon_info_from_console(par->currcon) != info) {
+		if (!ret)
+			par->blank_state = info->blank;
 		return;
-
-	if (con_is_visible(vc)) {
-		if (blank)
-			do_blank_screen(0);
-		else
-			do_unblank_screen(0);
 	}
+
+	if (blank)
+		do_blank_screen(0);
+	else
+		do_unblank_screen(0);
 	par->blank_state = blank;
 }
 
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

