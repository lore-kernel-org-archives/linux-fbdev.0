Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429159;
	b=0t10W4gG5W6RZlgX0vXaw3aqE8IpVY8w9aGsZAOmx7rDZ1L/x2100vw+9h1gGd7qWnHR
	 xqTWhj94np884taSEXT2rWI+0z0dbKNxk/pVregoy8qE9HGXiU0X/xdDlrPovJDj4su4H
	 AmnhRCS29TAlAJuanYuDzfXUGhAjLY2V/APV6WpWQXEPPPF24PkDtCPM9JphPxXOEljPt
	 bMYhnLKmTETmKZU4Ipzd770SE/SQ6qjTK64glZuTjttX91aqe+TArJz7POq5hM+esjbDM
	 +b73efnUXQOOV53GkcUHz6ayRoDuAOqKMvXlowkvZZtRnaVMXoHeGkm2cnEV/xDAapg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429159;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=pGOGfINM18BhkpHoOXtsonm7g4luweINflzgd7Uc1+Q=;
	b=zQHLQziBTRgpqpsqZGawQTGuoQyhbpqBoypBvFJBRYEmGc2nYLZAD+JnS33pUwWLK0IN
	 2DBsMdT9M+U27ggZz6jW1L4NDB67xcjO2e65U7pOiqhUQeCYR/OMAxI4mqxgFPciOMPoZ
	 X7lFjK4zgkjznD0ALORgD9pCkE5HFkKFbNJ/DHtb/Yojm9Ee0+A4OZNI9hixYDzTVPy1I
	 LwhtfJPvGaDlDyPNOfz7c2TiOx0HkDtpqhvScZyZVkcmIu1BBhbeXxH07SXfrkkR6D8e+
	 zNloG/X9g6DXvbxR30rwwkdOUdd/SQ+aUw21nQhJnRdAaXaqjBrC1DXLqUqO4bxjB7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b="aCyC+4/1";
	arc=none smtp.remote-ip=185.70.43.166
Received: from mail-43166.protonmail.ch (mail-43166.protonmail.ch [185.70.43.166])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71F41606A31D
	for <linux-fbdev@vger.kernel.org>; Wed, 16 Dec 2026 13:52:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71F41606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=aCyC+4/1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797429157; x=1797688357;
	bh=pGOGfINM18BhkpHoOXtsonm7g4luweINflzgd7Uc1+Q=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=aCyC+4/1FA98WIKtYlG5vz9y5UcGIrb/WcGWy48vhpPiMFw41W/lDsS/+fV3ITluU
	 qJtqvChWzFUXUW9siPW6flkmqP5PzytRI8yIvlM7CbvXMISPIYV6BopgqOMBrTNiF+
	 1s+iFCDwH5IOJvh8HIussh7VPVsQcLDCjpkqj0TfyFzAbk/m4GMRjgg9wxN8B/DOtb
	 I1hq1a3EVMRrqghIqWd77NPQOvRo2KvR8zE88cVNftIyAZMrs9U74SQyISncbMh/fp
	 Btiey7ImeYXwJT2HFQAK2YLx2MzgyvG53IZqwLINE7ayj3xQeXwd8fmPywXf486p5r
	 q6rdXvDHf/EPA==
Date: Wed, 16 Dec 2026 13:52:33 +0000
To: Helge Deller <deller@gmx.de>
From: Minwoo Choi <binast.c@proton.me>
Cc: "linux-fbdev@vger.kernel.org" <linux-fbdev@vger.kernel.org>, "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>
Subject: [PATCH] fbdev: pvr2fb: release PCI resources on probe failure and removal
Message-ID: <DByl854G0bOfR4z1nqU_BbLmzao-rxkNDQL7suyKhbQVLIbtzxzb-KBxzZfE69kVTRkt7W2N8AgtHWoGU8KmyC4jhtYoj8JjwbhysbDdvTY=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: 1b911b646af9b053648029959a9fd6a27d9d891b
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

pvr2fb enables the PCI device before requesting regions and initializing
the framebuffer. A failed region request leaves the device enabled, while
a failed framebuffer initialization leaves both the regions and device
enabled. The remove callback also leaves the device enabled.

Balance these resource acquisitions on each exit path.

An x86_64 QEMU KUnit test injected region-request and framebuffer-init
failures. The original probe skipped the expected PCI cleanup; both
failure paths are balanced with this change. Hardware removal was not
tested.

OpenAI Codex assisted with source analysis, code and commit-message
drafting, and KUnit test preparation. KUnit was run in QEMU.

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 drivers/video/fbdev/pvr2fb.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/video/fbdev/pvr2fb.c b/drivers/video/fbdev/pvr2fb.c
index a6e7abca7a06f85e58863a2f3ef359a4c26a1ddd..2949022bb98e4fda404e1e158a5=
05f9f4eb162c9 100644
--- a/drivers/video/fbdev/pvr2fb.c
+++ b/drivers/video/fbdev/pvr2fb.c
@@ -961,6 +961,7 @@ static int pvr2fb_pci_probe(struct pci_dev *pdev,
 =09ret =3D pci_request_regions(pdev, "pvr2fb");
 =09if (ret) {
 =09=09printk(KERN_ERR "pvr2fb: PCI request regions failed\n");
+=09=09pci_disable_device(pdev);
 =09=09return ret;
 =09}
=20
@@ -975,7 +976,13 @@ static int pvr2fb_pci_probe(struct pci_dev *pdev,
=20
 =09fb_info->device=09=09=3D &pdev->dev;
=20
-=09return pvr2fb_common_init();
+=09ret =3D pvr2fb_common_init();
+=09if (ret) {
+=09=09pci_release_regions(pdev);
+=09=09pci_disable_device(pdev);
+=09}
+
+=09return ret;
 }
=20
 static void pvr2fb_pci_remove(struct pci_dev *pdev)
@@ -990,6 +997,7 @@ static void pvr2fb_pci_remove(struct pci_dev *pdev)
 =09}
=20
 =09pci_release_regions(pdev);
+=09pci_disable_device(pdev);
 }
=20
 static const struct pci_device_id pvr2fb_pci_tbl[] =3D {

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
--=20
2.54.0 (Apple Git-157)


