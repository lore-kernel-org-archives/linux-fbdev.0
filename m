Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798622656;
	b=SYI67D/AG+5OL9tbqqJ1ZX8zvsuHEfExHPpbfZuS9Bn/hNxLLN9C7KDqV+Dcn9b6wDAc
	 Xb9loizzcGyweC1jos0TRt+234CT03dLZBeuBSfr81I50aiyyMsVnqDP1XIitxO3SyGsA
	 UId5yPRh8RF3AhEKfoyOWumEJAjznij1fOIFZtAOczvuQwwslGa5cs62ZKjh31HTuosv4
	 VXe9cgJ1D8gJx4dZh326FhNYZTWSF0UNjJGPNYRZMft4kLqM1+lSu6G8AOFFnuG7/r+Og
	 YOkVyXMiX4+UPHwwdqNSBLZvph4089Ec5j9CG5HW85htzW+SD+om6StYF7TwBcc45qg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622656;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4vUrhScmwun/Lf6lD0yhcJmlLpH9mIMX/r/PWCrdywI=;
	b=t70YBQlRR8zWetjNdeS8uAXvigl+xil2k6/RLd5g3stoQbkasvjUbqkn5Poxh9tquWDW
	 6FEbUri1zxM2jTtk4A1HAtEAIFV735IhdWZURKaqySB1NZwPgNsaXcqtIwthakGeXe7cG
	 37xj7nvvGkLspJILtI2hGb4VYRO0fCuX4nCN+MT5cou4ONJF6Ieu7Smo8dT2ez38dkKhO
	 a61bF3fYfs91dnyDqy0rtQ69AIgXJJBONWUJyAkSHQQXecTp0Vjfu9dfagNDnV2FMGMv0
	 YLdEwG4uUBwPihEqys8Hj9gxEffBZh1J+D3GKeIzfRORCrMx5kq5tkfBf6zh2lIlR1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D1AywjSm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8D7E606A31F;
	Wed, 30 Dec 2026 09:24:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D1AywjSm
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798622655;
	b=xSbnq3tqC+RXfZyIwrDrhMtCom2ThVsOCC7NWyJMdqyEm1GiyWhkdY8+dE61jOudjcZJ
	 XVQWbURHw+aV/QkTZ/IIaUXh1iTiOd6FPioNLf9D/ajHcbrM+W684l9DUBREeRR8MdJ/4
	 rMnSgBkSih/AIJevP5yuarjgrYgeu4c3nvl6Q9qQOyqmiEjPS6IvtRiaJnXj2PFEZwHxC
	 5+EVjDSixZW4xG9lU09vkVUjLdUddw493g9o55F+P3NOE2xBQb8eFkRac8HE1WDxieQtQ
	 y4tIdYvnu7yLr3Vsn9Tz6IMU8bWT6KiqIIIAu0D5MWlMXOA5kV0Ktq+1XO+Psb2sPRA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798622655;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=4vUrhScmwun/Lf6lD0yhcJmlLpH9mIMX/r/PWCrdywI=;
	b=xkUZdjxfAdhWEGF6jX+pLmMztNd9xetQLwWB7HhSm9HarRGs2sl+ONhmmv07ikBSt120
	 f7KqD162Di7hznzOZIcFcGvu6Lot7BZ4yb9WfpsO8PiHch7m/1QHH5KvUDHYeLzanGLof
	 7vZZK668vre9KlfWRcPMSV7Qvfx6d39YVFQ6YYwN/5eNDzoYtwGfDgQQRTTzHFaLHMieC
	 dh+iECxrmegwfRYqb03prerUZnnq1RocjHkTWYx+KEZWRBRmbd9becarZuDybv9kNCW+K
	 fDxUJhBz3tBmTpp5w0GbYEE5uWtEmcYlvJCEQahsXkvAjFEZYTPCQNUWa2Ie35rkeCw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3687B1F000DA;
	Wed, 30 Dec 2026 09:24:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798622655;
	bh=4vUrhScmwun/Lf6lD0yhcJmlLpH9mIMX/r/PWCrdywI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=D1AywjSmEB89GT1i4BUmGZeS1lAcPq4Kqdow3V5fpcTnUDFqwyieeGqGZ8s0e6If6
	 txEdvE5OXtABXlMM5akPwbsvImTXKb9fPvxx9MZ6RVTcnOmNQC4Dtj8lDZqf7AB1oc
	 y2J80B38ZrHAvkYwNzzbp6LE3HCUVTC/dDjAH7Q9AFLt3cDphLJoKWhTyZxOGliWfz
	 qLsm2JS/ONH/h9Epvflvg8ajlbasf2K8rlyGnb6FUGMZNu8fq/zB4H9/xL/HRIu+5v
	 LgtogBW7mwBYUrPMQwxcIZQWEd0rg52y+521betOisimrjgFFRsXMQG0pKt7F7Ky5f
	 EIvbweGclincw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 902ED58A7B;
	Wed, 30 Dec 2026 09:24:14 +0000 (UTC)
From: Shahak Morag via B4 Relay <devnull+smorag.akamai.com@kernel.org>
Date: Wed, 30 Dec 2026 11:24:13 +0200
Subject: [PATCH] fbcon: fix growing the consoles from another console than
 the first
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
Message-Id: <20261230-p-32-v1-1-64799f558a57@akamai.com>
X-B4-Tracking: v=1; b=H4sIALzNNGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI2MD3QJdYyNdQ0MDEzMLi2RL8zRzJaDSgqLUtMwKsDHRsRB+cWlSVmp
 yCUivUm0tAAdGBRRoAAAA
X-Change-ID: 20261230-p-32-1104688c97f7
To: Helge Deller <deller@gmx.de>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Simona Vetter <simona@ffwll.ch>, Arad Cohen <arcohen@akamai.com>
Cc: dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org, 
 stable@vger.kernel.org, Shahak Morag <smorag@akamai.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798622652; l=5127;
 i=smorag@akamai.com; s=20261228; h=from:subject:message-id;
 bh=EW+pgaKC3OrzlQBh7al+h3L+TxWaUKFCmdcP5G1TU3w=;
 b=ds0/NRN9jVLaKRnDJJAeHv63cKq4BEh90fyZ4nwLeYCk6KLN66PRRQ0x1I0nRcX4MOn5Ftonn
 bBoDbbkUhwsA+EeEj6RLqtp3Xb4ovJj8WcQ08UpjD7xZkBXnVPtQVgq
X-Developer-Key: i=smorag@akamai.com; a=ed25519;
 pk=q1prGq9QL1BKPmff6tqQEAiGPqJMbq6axbIXMryVotQ=
X-Endpoint-Received: by B4 Relay for smorag@akamai.com/20261228 with
 auth_id=2027
X-Original-From: Shahak Morag <smorag@akamai.com>
Reply-To: smorag@akamai.com
Content-Transfer-Encoding: 7bit

From: Shahak Morag <smorag@akamai.com>

Commit 325077081703 ("fbcon: do not grow the text grid beyond the active
video mode") rejects a grid that does not fit in the active mode.
VT_RESIZE and VT_RESIZEX resize all consoles and stop at the first
error. If another console than the first one is visible, a hidden
console comes first. Its new grid does not fit in the old mode, so the
ioctl now fails with -EINVAL before the mode is changed.

Before that commit the ioctl worked, but the hidden console remembered
the old mode, and switching to it set the old mode again with a grid
that was too large for it.

Ask the driver for the new mode with FB_ACTIVATE_TEST before anything is
changed, and reject the resize if the driver refuses the mode or if the
grid does not fit in what the driver makes of it. Let a hidden console
remember the new mode, which fbcon_switch() then sets when the console
gets visible. For a hidden console also use its own rotation and not the
one of the visible console. A visible console is still checked against
the mode that is really set.

The regression was found by the Sashiko review of that commit. This fix
was written with AI assistance.

Fixes: 325077081703 ("fbcon: do not grow the text grid beyond the active video mode")
Cc: stable@vger.kernel.org
Co-developed-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Arad Cohen <arcohen@akamai.com>
Signed-off-by: Shahak Morag <smorag@akamai.com>
---
Tested on linux-next 20261221 (x86_64, KASAN, QEMU/KVM) with vfb, not
rotated and rotated by 90 degrees: VT_RESIZE from tty2 to a larger mode
works again, tty1 and tty2 both get the new mode, a grid that is too
large is refused, and the out-of-bounds write that the first commit
fixes does not come back. Not tested on real hardware.

Helge, this is on top of your for-next branch. If you prefer to drop
325077081703, I can send both as one patch.
---
 drivers/video/fbdev/core/fbcon.c | 41 +++++++++++++++++++++++++---------------
 1 file changed, 26 insertions(+), 15 deletions(-)

diff --git a/drivers/video/fbdev/core/fbcon.c b/drivers/video/fbdev/core/fbcon.c
index 1597394af5c8..fa4c49a680ec 100644
--- a/drivers/video/fbdev/core/fbcon.c
+++ b/drivers/video/fbdev/core/fbcon.c
@@ -2114,6 +2114,8 @@ static int fbcon_resize(struct vc_data *vc, unsigned int width,
 	struct fbcon_display *p = &fb_display[vc->vc_num];
 	struct fb_var_screeninfo var = info->var;
 	int x_diff, y_diff, virt_w, virt_h, virt_fw, virt_fh;
+	bool visible = con_is_visible(vc);
+	int rotate = visible ? par->rotate : fbcon_display_rotation(info, p);
 
 	if (font_data_size(p->fontdata)) {
 		unsigned int size = vc_font_size(&vc->vc_font);
@@ -2129,10 +2131,10 @@ static int fbcon_resize(struct vc_data *vc, unsigned int width,
 			return -EINVAL;
 	}
 
-	virt_w = FBCON_SWAP(par->rotate, width, height);
-	virt_h = FBCON_SWAP(par->rotate, height, width);
-	virt_fw = FBCON_SWAP(par->rotate, vc->vc_font.width, vc->vc_font.height);
-	virt_fh = FBCON_SWAP(par->rotate, vc->vc_font.height, vc->vc_font.width);
+	virt_w = FBCON_SWAP(rotate, width, height);
+	virt_h = FBCON_SWAP(rotate, height, width);
+	virt_fw = FBCON_SWAP(rotate, vc->vc_font.width, vc->vc_font.height);
+	virt_fh = FBCON_SWAP(rotate, vc->vc_font.height, vc->vc_font.width);
 	var.xres = virt_w * virt_fw;
 	var.yres = virt_h * virt_fh;
 	x_diff = info->var.xres - var.xres;
@@ -2151,22 +2153,31 @@ static int fbcon_resize(struct vc_data *vc, unsigned int width,
 		if (virt_w > var.xres/virt_fw || virt_h > var.yres/virt_fh)
 			return -EINVAL;
 
+		/*
+		 * The drawing helpers do not clip, so the text grid must never
+		 * outgrow the mode it is shown in. Ask the driver for the mode
+		 * before anything is changed; it can refuse or shrink it.
+		 */
+		var.activate = FB_ACTIVATE_TEST;
+		if (fb_set_var(info, &var) ||
+		    virt_w > var.xres / virt_fw || virt_h > var.yres / virt_fh)
+			return -EINVAL;
+
 		pr_debug("resize now %ix%i\n", var.xres, var.yres);
-		if (con_is_visible(vc) && vc->vc_mode == KD_TEXT) {
+		if (visible && vc->vc_mode == KD_TEXT) {
 			var.activate = FB_ACTIVATE_NOW |
 				FB_ACTIVATE_FORCE;
 			fb_set_var(info, &var);
 		}
-		/*
-		 * The mode is only changed for a visible text console, and
-		 * fb_set_var() may fail. Never let the text grid outgrow the
-		 * mode that is actually set: the putcs/clear/bmove helpers
-		 * (in particular the rotated ones) do not clip to it.
-		 */
-		if (virt_w > info->var.xres / virt_fw ||
-		    virt_h > info->var.yres / virt_fh)
-			return -EINVAL;
-		var_to_display(p, &info->var, info);
+		if (visible) {
+			if (virt_w > info->var.xres / virt_fw ||
+			    virt_h > info->var.yres / virt_fh)
+				return -EINVAL;
+			var_to_display(p, &info->var, info);
+		} else {
+			/* fbcon_switch() sets this mode when vc gets visible */
+			var_to_display(p, &var, info);
+		}
 		par->var = info->var;
 	}
 	updatescrollmode(p, info, vc);

---
base-commit: 128c08f95455e47b13e11a5535530b3fd99339d2
change-id: 20261230-p-32-1104688c97f7

Best regards,
--  
Shahak Morag <smorag@akamai.com>


