Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797638986;
	b=csRJC9f7qYIXElOHe7Z6ruv0juPYGkqYnrigkjl6y/q8SdyAdzFSDmGuGzSv0D8JNcQj
	 qc09VIlk8LTxy08omH9L1TO0K4wK9xhQ+qsGxUaK6LDaiTa05seynoZ8aFlK72g8HEsAL
	 rHAlGxdhg8NEOTPhK0AoiCyRapSRzKwMuJZoWMiBRsty9cotRxAkuDtba7HFOVf2J7jrr
	 Iy3UcSZYCSc3Inm5c0TfZHi+kk0+7m07feRxkby9Mh5ubsFp+vccJKGxdqz/LFme7+u3w
	 t5F/fxWYXqyHrBOgN2werpNIXiZXKbvOd/PL1ctKNgheRW4goGPfj3VdgK3rR4vEUQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797638986;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NdiBkK3KpXB/YccnDYBgRmFOuI4ZvgxhDCqCtnu9fZE=;
	b=hiV9lsfSdexlBJ5mewxE0F5W3MYZsYPIhsC7bTOsixmwhxi69Hh58m1HjyU3SuhouHAU
	 3jEN8BaYUqrrND+6E35RbbzEpB2nte8/M3L+nYJoMIKcv1I7zSJMBncJBWqMfw1fkHaCG
	 OAeoz94eZgXb6CzjWMrwZUiuavZ7w+xIUotifwfAD14Xx6gpaz6BzGs2iNE9vfVvcubb3
	 f9N3LpD8FXHbDIDDBR+TPfwcKSd7GKPPqLIEwcjfNZys52QUVgo8z+018O5543k78j6hh
	 0eP8Nl0ZGZaCgcdgdAVP/8cJQDLdl7+JdAQKvJwpDhp9REVINsn9aMykagMSNdOIXRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZBDdklCi;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C421E606A680
	for <linux-fbdev@vger.kernel.org>; Sat, 19 Dec 2026 00:09:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C421E606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZBDdklCi
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1a2761c69fbso5554929c88.0
        for <linux-fbdev@vger.kernel.org>; Fri, 18 Dec 2026 16:09:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797638985; x=1798243785; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NdiBkK3KpXB/YccnDYBgRmFOuI4ZvgxhDCqCtnu9fZE=;
        b=ZBDdklCiIvRHsYKLQUvfBwQ3pOKZVQ8t3mWIkgu8FjTBRlTPo1p4DHJARRlEOGoFF0
         Fe3RCWx7jIr6orfSzGRbTDuWoBwd/UPL6mpyvOB8X1p0yYPqaNhOzaUrtFeVZtkUnsRu
         fTQkdwF92zZMFH0weq8hNERRtPkGKb4v40KhSGU+6BAH/gP5wXxvO1eYI641BYYFIYzA
         zrXYtcTvfrOQ6fI9vLzSnLl2ssMOJNARn0TsjKEDjtk53IMFWvAMJJZsdGDi1tx2LHBe
         uyMeOjTAmlPKqF2n1QtdSxljWVGoncRWlTw/TkyQbWOfGPle+yce8+I52d7yXDiJT/n1
         PmdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797638985; x=1798243785;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NdiBkK3KpXB/YccnDYBgRmFOuI4ZvgxhDCqCtnu9fZE=;
        b=Cwfxh9sbk+pLidTHGaFQUtKf8KXQghyTGFSoUkhNoE7zD2KebSOBZssqveIlkAfu8k
         L9VqNZ7C9jbYtw5mU5sq+ZznX/+YBJzG8SWzIfdabrxveEDaqVRt6/aDYWHzkM9AuRvg
         SONfavvYDG/f2M4bn1enOeuI+zSSDcD9QyfaQnCLpx95bHO6r69LmF0mEHbVTGiy8Ci/
         3dGkBNbA87supICmPtMiL3W1sOX7W3fN0S4+lr9b3y1MuOkN2Qo/6w0+HuLB0/A6Kdgl
         RiGcY6Qoi1mVZVycNQoC/iCCxZiCERCh6nS594BUmwbPPTXB1z7BURs/KoX38yJC0vxj
         70/Q==
X-Gm-Message-State: AB4q+uFp0ruolfj0epfU1DKi28qElnBJy3bk17wBAgUis1Y5CC069clL
	SB/jsI4rVrxocZezRufujuU+ehMhB/TDwi7HFl6EExmUtpSSU4eo4DAO
X-Gm-Gg: AZFdTZfGN2GM8kSFVNAs0F/vxLuL4XjO9Kbjei6HxohjxuG39U3Yotll09kBxvF7aZ9
	Bje5J3ooW42VCv45ldym2Mgdv3FRKMaxw1ntzbwrxo91It7mVaQFDsCKCmzVYp+ywKZSO0TxVgU
	0Br+4dWGZjAmJOSa88NKR9hR6CsgpwxKh6ACOT/Pl/BJKhoNITre3BRhhmqZmCkCKEiwQsJETbP
	f0xlWKkOoKW06NMuVxFwjjuayXfrg+J7n4NTGgCZqesOqr7f4vQlvOWdi9C3dLpB/Xjbms5icFn
	+WB8pORHyEG3QMCrFUoejRTvlybcc+szNZ0f7mKSSTDqjKK954ufkD1SRHGbxwQ+t/URET3z66u
	tsncwzH1uyagxmF0P+I92dzKq/Xoo6Xp0L3n7jhn/+Zk8dwxl5nQ8IcWzWDMVP4amYwKDf21JD7
	70kZQfz1+ddJTbgAp31iM+F1KEWVm7/oLZ7qTy9MZrjzcrxeLtfFocgnErta/TTx8Bq5pZnSXHN
	ZEIV2wGyFcSXCuI2kreKnoTsixN4iBGOmSupFtWhuFiZHkaBrm1gZUkC5glgiIOUJ3Qi5lD1/+Z
	/pdT5C+XOkfk4fxoT96iWN6Z5TsTyINe/6UOHfb/l+OGZHEY7WDmwsj5aRKpCY5zyqNgrxTFJK5
	IdxfFi76Ox1M=
X-Received: by 2002:a05:701a:6949:20b0:196:e2d0:129 with SMTP id a92af1059eb24-1c1498d58f8mr339414c88.2.1797638984748;
        Fri, 18 Dec 2026 16:09:44 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac0:1000:dd7::198:ee])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm602382c88.9.2026.12.18.16.09.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 16:09:44 -0800 (PST)
From: Clemens Zangl <clemens.zangl@gmail.com>
To: Helge Deller <deller@gmx.de>
Cc: linux-fbdev@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Clemens Zangl <clemens.zangl@gmail.com>
Subject: [PATCH 2/2] fbdev: tdfxfb: Boot unbooted Banshee cards too
Date: Sat, 19 Dec 2026 09:09:24 +0900
Message-ID: <20261219000924.53230-3-clemens.zangl@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261219000924.53230-1-clemens.zangl@gmail.com>
References: <20261219000924.53230-1-clemens.zangl@gmail.com>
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

The BIOS of the Voodoo Banshee has the same OEM config table as the one
of the Voodoo 3, at the same place. Use it to boot a Banshee whose BIOS
didn't run, e.g. on UEFI machines.

Signed-off-by: Clemens Zangl <clemens.zangl@gmail.com>
---
 drivers/video/fbdev/tdfxfb.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/video/fbdev/tdfxfb.c b/drivers/video/fbdev/tdfxfb.c
index b50a2a4..376be2d 100644
--- a/drivers/video/fbdev/tdfxfb.c
+++ b/drivers/video/fbdev/tdfxfb.c
@@ -348,7 +348,7 @@ static u32 tdfx_pll_to_khz(u32 pll)
 		(((pll >> 2) & 0x3f) + 2)) >> (pll & 3);
 }
 
-/* Layout of the "OEM config" table in voodoo 3 BIOS */
+/* Layout of the "OEM config" table in Banshee and Voodoo 3 BIOS */
 struct tdfx_bios_cfg {
 	__le32 pciinit0;	/* 0x00 */
 	__le32 miscinit0;	/* 0x04 */
@@ -372,8 +372,9 @@ static bool tdfxfb_get_bios_cfg(struct pci_dev *pdev,
 	u8 *image;
 	u32 khz;
 
-	/* This only works for the Voodoo 3 for now */
-	if (pdev->device != PCI_DEVICE_ID_3DFX_VOODOO3)
+	/* This only works for the Banshee and the Voodoo 3 for now */
+	if (pdev->device != PCI_DEVICE_ID_3DFX_BANSHEE &&
+	    pdev->device != PCI_DEVICE_ID_3DFX_VOODOO3)
 		return false;
 
 	rom = pci_map_rom(pdev, &romsize);
-- 
2.56.0

