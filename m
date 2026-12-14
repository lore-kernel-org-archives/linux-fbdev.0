Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254722;
	b=WiWvYflZtJumcUydpK56KMdekxmwrktiQWg9Epsji9iqHaKK7+YsDNT11v/yhQw7j5KV
	 dTG5cDSKTycI0SSV7kwH8vR4vkCXVu8UR49nLJq+7QJMoPDPAAUdOdYKVzBnlyfnz0x6H
	 bY5H2cBfzOlf8NdSQ573aQPjAI3QWF2rhGuEYq71csUrQB1n85D4YorvVDsX9btno+229
	 Z1hGlzFYduXtSX/kZHmp0PcbqU/K34p3ZWg8wraiFM2R9usGWpU5MCBnGn+GoX5OB8U3c
	 zQFGFJSLKgd8abn4aOwF5KHanSrHV8AlKoy7UOscEnI9RXy1YD06sJ7hGhLfiaQp6jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254722;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Spamd-Result:
	 X-Rspamd-Action:X-Rspamd-Server:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=nsOXnFuYCthT3x1/7INB7kzUADcXsqX38uhy9mAdatQ=;
	b=elmDKV3uwl8199H0dl62XK/RzpEb0kh1wMzcpS0GjtBI+S0tZVeBoL3CbmGaI5kpDS0a
	 E+a9tcJuIPQNKt1rNIXydHiAMydu5ntbr5slq5kgtsT8msX/pdDS4160y2dDpD3ZnCSNg
	 D4g42Gwj82I+w9scZjS0ZdF6ssqrVDH/SxSNAuKYX3raSKe5drB55gjNS8lfYEed3Yrx2
	 aqPnwQRcs3LZyuxbua9wzr2pwy17BaAe2s0D7ugNgWB0J2oX5U0Kbn2C55pUQS2qYda9G
	 vTRKbJB03e1FGzr2ddaSw7TP6rCC/f1qRkn32gFvdi7YqYd49JXuWa2fdc0g2MON6fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=tJgpL77h;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=YdrQZRaA;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=tJgpL77h;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=YdrQZRaA;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C97A2606A334;
	Mon, 14 Dec 2026 13:25:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C97A2606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=tJgpL77h;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=YdrQZRaA;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=tJgpL77h;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=YdrQZRaA
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id CDD1221E15;
	Mon, 14 Dec 2026 13:25:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797254712; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=nsOXnFuYCthT3x1/7INB7kzUADcXsqX38uhy9mAdatQ=;
	b=tJgpL77hNALbg8mMh5kVTTeCHTVuP69f4ONVnn8HhbZgvovMm4oFHnYeP92vOtcxhDUvIg
	rlcQ4sD1SV5AV5gLF6S4Zv7Jco8RQogFh7Y2gGxGga0hDp99dwjrUPJmO8SdMSOT35u+/r
	R/0wYVPDwhG75O4MabEiBzGPscHNGaE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797254712;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=nsOXnFuYCthT3x1/7INB7kzUADcXsqX38uhy9mAdatQ=;
	b=YdrQZRaAb2SsGhlGqUEjikmSjl63UuBs6VFljgE0eodQjNah8n6AL5BLraSQ1BMaTWp1uD
	6JEmS6fBOIfHIdAw==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=tJgpL77h;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=YdrQZRaA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797254712; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=nsOXnFuYCthT3x1/7INB7kzUADcXsqX38uhy9mAdatQ=;
	b=tJgpL77hNALbg8mMh5kVTTeCHTVuP69f4ONVnn8HhbZgvovMm4oFHnYeP92vOtcxhDUvIg
	rlcQ4sD1SV5AV5gLF6S4Zv7Jco8RQogFh7Y2gGxGga0hDp99dwjrUPJmO8SdMSOT35u+/r
	R/0wYVPDwhG75O4MabEiBzGPscHNGaE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797254712;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=nsOXnFuYCthT3x1/7INB7kzUADcXsqX38uhy9mAdatQ=;
	b=YdrQZRaAb2SsGhlGqUEjikmSjl63UuBs6VFljgE0eodQjNah8n6AL5BLraSQ1BMaTWp1uD
	6JEmS6fBOIfHIdAw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 5A7E313353;
	Mon, 14 Dec 2026 13:25:11 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id fDhNAzfuH2tIdwAAD6G6ig
	(envelope-from <tzimmermann@suse.de>); Mon, 14 Dec 2026 13:25:11 +0000
From: Thomas Zimmermann <tzimmermann@suse.de>
To: deller@gmx.de,
	javierm@redhat.com,
	bhelgaas@google.com,
	gregkh@linuxfoundation.org
Cc: linux-fbdev@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-pci@vger.kernel.org,
	Thomas Zimmermann <tzimmermann@suse.de>
Subject: [PATCH v2] vgacon, PCI/VGA: Remove vgacon with dedicated helper function
Date: Mon, 14 Dec 2026 14:24:50 +0100
Message-ID: <20261214132504.27275-1-tzimmermann@suse.de>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-12.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FREEMAIL_TO(0.00)[gmx.de,redhat.com,google.com,linuxfoundation.org];
	RCVD_TLS_ALL(0.00)[];
	DKIM_TRACE(0.00)[suse.de:+];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,suse.de:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCPT_COUNT_SEVEN(0.00)[8];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmx.de]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: CDD1221E15
X-Spam-Flag: NO

Add vgacon_remove() to vgacon. The new helper unbinds vgacon from all
virtual consoles. Remove identical functionality in vga_remove_vgacon()
from vgaarb. Managing the VGA console is unrelated to VGA arbitration.
Adapt vga_remove_vgacon()'s only caller in aperture helpers to the new
interface.

Keep the removal logic as before: if dummycon is available, rebind the
console to dummycon. Without dummycon, fail the removal. If vgacon has
been disabled, do nothing and return success.

The old code used to test if the given PCI device is the legacy VGA
device. Now perform this test in the aperture helpers before removing
any VGA drivers.

v2:
- vgaarb: no longer include <linux/vt.h> (Sashiko)

Signed-off-by: Thomas Zimmermann <tzimmermann@suse.de>
---
 drivers/pci/vgaarb.c           | 48 ----------------------------------
 drivers/video/aperture.c       | 27 ++++++++++---------
 drivers/video/console/vgacon.c | 35 +++++++++++++++++++++++++
 include/linux/console.h        |  6 +++++
 include/linux/vgaarb.h         |  5 ----
 5 files changed, 55 insertions(+), 66 deletions(-)

diff --git a/drivers/pci/vgaarb.c b/drivers/pci/vgaarb.c
index 3e58b2c05c85..3e22535a43eb 100644
--- a/drivers/pci/vgaarb.c
+++ b/drivers/pci/vgaarb.c
@@ -27,8 +27,6 @@
 #include <linux/miscdevice.h>
 #include <linux/slab.h>
 #include <linux/sysfb.h>
-#include <linux/vt.h>
-#include <linux/console.h>
 #include <linux/acpi.h>
 #include <linux/uaccess.h>
 #include <linux/vgaarb.h>
@@ -145,52 +143,6 @@ void vga_set_default_device(struct pci_dev *pdev)
 	vga_default = pci_dev_get(pdev);
 }
 
-/**
- * vga_remove_vgacon - deactivate VGA console
- *
- * Unbind and unregister vgacon in case pdev is the default VGA device.
- * Can be called by GPU drivers on initialization to make sure VGA register
- * access done by vgacon will not disturb the device.
- *
- * @pdev: PCI device.
- */
-#if !defined(CONFIG_VGA_CONSOLE)
-int vga_remove_vgacon(struct pci_dev *pdev)
-{
-	return 0;
-}
-#elif !defined(CONFIG_DUMMY_CONSOLE)
-int vga_remove_vgacon(struct pci_dev *pdev)
-{
-	return -ENODEV;
-}
-#else
-int vga_remove_vgacon(struct pci_dev *pdev)
-{
-	int ret = 0;
-
-	if (pdev != vga_default)
-		return 0;
-	vgaarb_info(&pdev->dev, "deactivate vga console\n");
-
-	console_lock();
-	if (con_is_bound(&vga_con))
-		ret = do_take_over_console(&dummy_con, 0,
-					   MAX_NR_CONSOLES - 1, 1);
-	if (ret == 0) {
-		ret = do_unregister_con_driver(&vga_con);
-
-		/* Ignore "already unregistered". */
-		if (ret == -ENODEV)
-			ret = 0;
-	}
-	console_unlock();
-
-	return ret;
-}
-#endif
-EXPORT_SYMBOL(vga_remove_vgacon);
-
 /*
  * If we don't ever use VGA arbitration, we should avoid turning off
  * anything anywhere due to old X servers getting confused about the boot
diff --git a/drivers/video/aperture.c b/drivers/video/aperture.c
index 4530e22ed7f0..b3b35af2de99 100644
--- a/drivers/video/aperture.c
+++ b/drivers/video/aperture.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: MIT
 
 #include <linux/aperture.h>
+#include <linux/console.h>
 #include <linux/device.h>
 #include <linux/list.h>
 #include <linux/mutex.h>
@@ -309,7 +310,8 @@ EXPORT_SYMBOL(aperture_remove_conflicting_devices);
  * framebuffer or a console. This is useful if you have a VGA-compatible
  * PCI graphics device with framebuffers in non-BAR locations. Drivers
  * should acquire ownership of those memory areas and afterwards call
- * this helper to release remaining VGA devices.
+ * this helper to release remaining VGA devices. If @pdev is NULL, the
+ * helper releases the VGA resources unconditionally.
  *
  * If your hardware has its framebuffers accessible via PCI BARS, use
  * aperture_remove_conflicting_pci_devices() instead. The function will
@@ -324,11 +326,19 @@ EXPORT_SYMBOL(aperture_remove_conflicting_devices);
  */
 int __aperture_remove_legacy_vga_devices(struct pci_dev *pdev)
 {
+	/*
+	 * If this is the primary adapter, there could be a VGA device
+	 * that consumes the VGA framebuffer I/O range. Remove this
+	 * device as well.
+	 */
+	if (pdev && pdev != vga_default_device())
+		return 0;
+
 	/* VGA framebuffer */
 	aperture_detach_devices(VGA_FB_PHYS_BASE, VGA_FB_PHYS_SIZE);
 
 	/* VGA textmode console */
-	return vga_remove_vgacon(pdev);
+	return vgacon_remove();
 }
 EXPORT_SYMBOL(__aperture_remove_legacy_vga_devices);
 
@@ -347,7 +357,7 @@ EXPORT_SYMBOL(__aperture_remove_legacy_vga_devices);
 int aperture_remove_conflicting_pci_devices(struct pci_dev *pdev, const char *name)
 {
 	resource_size_t base, size;
-	int bar, ret = 0;
+	int bar;
 
 	sysfb_disable(&pdev->dev);
 
@@ -360,15 +370,6 @@ int aperture_remove_conflicting_pci_devices(struct pci_dev *pdev, const char *na
 		aperture_detach_devices(base, size);
 	}
 
-	/*
-	 * If this is the primary adapter, there could be a VGA device
-	 * that consumes the VGA framebuffer I/O range. Remove this
-	 * device as well.
-	 */
-	if (pdev == vga_default_device())
-		ret = __aperture_remove_legacy_vga_devices(pdev);
-
-	return ret;
-
+	return __aperture_remove_legacy_vga_devices(pdev);
 }
 EXPORT_SYMBOL(aperture_remove_conflicting_pci_devices);
diff --git a/drivers/video/console/vgacon.c b/drivers/video/console/vgacon.c
index 09f7c376b468..21f766f014b7 100644
--- a/drivers/video/console/vgacon.c
+++ b/drivers/video/console/vgacon.c
@@ -1207,5 +1207,40 @@ void vgacon_register_screen(struct screen_info *si)
 	vga_si = si;
 }
 
+/**
+ * vgacon_remove - deactivate VGA console
+ *
+ * Unbind and unregister vgacon. Can be called by GPU drivers
+ * on initialization to make sure VGA register access done by
+ * vgacon will not disturb the device.
+ *
+ * Returns:
+ * 0 on success, or a negative errno code otherwise
+ */
+int vgacon_remove(void)
+{
+#if defined(CONFIG_DUMMY_CONSOLE)
+	int ret = 0;
+
+	scoped_guard(console_lock) {
+		if (con_is_bound(&vga_con))
+			ret = do_take_over_console(&dummy_con, 0,
+						   MAX_NR_CONSOLES - 1, 1);
+		if (!ret) {
+			ret = do_unregister_con_driver(&vga_con);
+
+			/* Ignore "already unregistered". */
+			if (ret == -ENODEV)
+				ret = 0;
+		}
+	}
+
+	return ret;
+#else
+	return -ENODEV;
+#endif
+}
+EXPORT_SYMBOL(vgacon_remove);
+
 MODULE_DESCRIPTION("VGA based console driver");
 MODULE_LICENSE("GPL");
diff --git a/include/linux/console.h b/include/linux/console.h
index cb8be9ea4a76..b5f42844f1a4 100644
--- a/include/linux/console.h
+++ b/include/linux/console.h
@@ -132,8 +132,14 @@ extern const struct consw newport_con;	/* SGI Newport console  */
 struct screen_info;
 #ifdef CONFIG_VGA_CONSOLE
 void vgacon_register_screen(struct screen_info *si);
+int vgacon_remove(void);
 #else
 static inline void vgacon_register_screen(struct screen_info *si) { }
+
+static inline int vgacon_remove(void)
+{
+	return 0;
+}
 #endif
 
 int con_is_bound(const struct consw *csw);
diff --git a/include/linux/vgaarb.h b/include/linux/vgaarb.h
index 71a364669eaf..a0181cb1b6c9 100644
--- a/include/linux/vgaarb.h
+++ b/include/linux/vgaarb.h
@@ -31,7 +31,6 @@ int vga_get(struct pci_dev *pdev, unsigned int rsrc, int interruptible);
 void vga_put(struct pci_dev *pdev, unsigned int rsrc);
 struct pci_dev *vga_default_device(void);
 void vga_set_default_device(struct pci_dev *pdev);
-int vga_remove_vgacon(struct pci_dev *pdev);
 int vga_client_register(struct pci_dev *pdev,
 		unsigned int (*set_decode)(void *data, bool state),
 		void *data);
@@ -55,10 +54,6 @@ static inline struct pci_dev *vga_default_device(void)
 static inline void vga_set_default_device(struct pci_dev *pdev)
 {
 }
-static inline int vga_remove_vgacon(struct pci_dev *pdev)
-{
-	return 0;
-}
 static inline int vga_client_register(struct pci_dev *pdev,
 		unsigned int (*set_decode)(void *data, bool state),
 		void *data)
-- 
2.56.1

