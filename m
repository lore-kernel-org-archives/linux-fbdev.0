Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.75.33.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796870315;
	b=EMHEqcLmPfasjyi6gnXW5nurfTwYQbosXevCgSqEt/ojt63z7O+yYeW0jx5R4WMctL67
	 6jLgwPG2vb42Zf+hE/XWXbIpRZ7iQljPVj2EpVfhEl45WiZpZfiynIm9F/e19NTfdKo5a
	 rjT7PrXjRXB/EMjQpxw4omtsK9PQgnY/uTb0eNRbAIumQJRa0j6RetDx1xOFJ9qsueGbX
	 7NEYM5R8pGt5Ao/WWGBF8WUHsPsghKC0QogUNVJHox8Ag3PLoXoGfyy9UhEOXUxtjT3Ik
	 lzgs3A+b4tMiCN3g4vysu64VksV7sPjJs4y5CWsduH0L+0VGoNpAILtl/uo4Ikqea2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870315;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Content-Language:Content-Type:
	 Content-Transfer-Encoding:X-Spam-Level;
	bh=9szz24NV7gOc+wjafUpXXXfDhfJMHvpRtFHXfk8hc14=;
	b=ceNR2tnsmwYW1nFsUS7GCi8JZnD9X9j3vSH8YlR46HJDQ3+H7nyc5MBEGKvmI+xbal2c
	 6e1191Sfw5CMkXC7QPptCV4iT11Wk7/91ZS4a841sMfQRpLLG7yAJtqrz5OcKOqocu//r
	 0m7PpwLi1NITe0QEnWki1L9npaAOWQ8qzfrrGBjyfpi0beSnha2a8+p28yD/VJTMoPek8
	 JWsbnUkVo+zkg51bpSYZiDhmrrLHrOaLywsHB0ZZkzAbrcLRkkye4piTlVCOnretGDxfg
	 u1hUmZqR/KK+rdlNnAzbZ0NCje+gBzsbgGfSW4Zekn9R9vp1auABnM32Bh4kvvlUVyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a1.net;
	spf=pass smtp.mailfrom=a1.net;
	dkim=pass header.d=a1.net header.i=@a1.net header.a=rsa-sha256 header.s=resmail1 header.b=Ed8Of3GD;
	arc=none smtp.remote-ip=80.75.33.6
Received: from smtpout06.a1.net (smtpout06.a1.net [80.75.33.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44263606A31A;
	Thu, 10 Dec 2026 02:38:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44263606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=a1.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a1.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=a1.net header.i=@a1.net header.a=rsa-sha256 header.s=resmail1 header.b=Ed8Of3GD
Received: from [192.168.0.2] (unknown [100.72.70.23])
	by smtpout06.a1.net (Postfix) with ESMTPA id 4jlH2H30SbzGrqnr;
	Thu, 10 Dec 2026 03:38:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a1.net; s=resmail1;
	t=1796870311;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=9szz24NV7gOc+wjafUpXXXfDhfJMHvpRtFHXfk8hc14=;
	b=Ed8Of3GDRk8BSVuOb1wmCd97b0p7zBtP49B1XdI5k+qzoSYfP6KdInp56lBelX4z/zluWh
	VEX+Qdg2Dq3HE1viH073uKoV945D+OO2aBpcg9G0a2iAJ3ii3Yeaafp6kQu2pPEPgmFl7u
	5p295v5Uq6D12kHlbnjYO6absz8cjk1mxeJ3MG/PJ6tEn0visdPUF4SDfuq+gBzcRo4XuI
	KIU36Ee0yOMkpTdIrjm1TCzkKLRulxqs5PLY5Cba2XUOthoz6SdpYqmWFlMyFpyimLmvSg
	VP5ge8yEu0QyDiDdhlTlyD/PVtd29P89uCrCAI1PPNW+oWj9bmyDXUGNQ4DI9sBJ6dBaBZ
	p/KijHnVoaVE+AmodN1leWp4bPhCN4bVBmxr8RCM/goviXXfsmo4qBWdVtB1MDMvr6CMgr
	9lkdnM/VKzH/gNSv92COIyewIN7OLLy7ilgPjn2z5yqwUqtGIx8gKWq07Nk8uub8ENGU2+
	L/ZJziOr5B2khXg1FbIV9YtGYRfyF4QeZ0p2w1NZBhGMPRurfuWN454zoLTrD8kEZv7+F1
	EoCsiwpKCdebOAtso8UPffogEwFsi73LeJ3wszzP3vQ2AVvozi7MvhogUJFC9FFU8omqct
	gWgPHVhv4ARRPBsCR3sXJnEtm4fBZWGQiNPdFoikNYABX21jMNdhI=
Message-ID: <1626bc9a-05ef-4afa-b182-4bb5d4523665@a1.net>
Date: Thu, 10 Dec 2026 03:38:12 +0100
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Johann Klammer <klammerj@a1.net>
Subject: [PATCH RESEND 03/08] viafb: fix a off by one
To: FlorianSchandinat@gmx.de, linux-kernel@vger.kernel.org,
 linux-fbdev@vger.kernel.org
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Spam-Level: ***

On IGA1, the VGA CRTC start horizontal blanking register (CR02) takes
the character clock count directly without subtracting 1, unlike
horizontal display end (CR01) and end horizontal blanking (CR03).

Subtracting 1 from hor_blank_start shifts the blanking interval one
character clock (8 pixels) early, causing visible snow/noise on modes
such as 1024x600@60.

Remove the erroneous `- 1` offset when programming raw.hor_blank_start
in via_set_primary_timing().

From: Johann Klammer <klammerj@a1.net>
Assisted-by: Gemini 4 Hydrogen
Signed-off-by: Johann Klammer <klammerj@a1.net>
---
--- linux-7.3.0-gentoo.orig/drivers/video/fbdev/via/via_modesetting.c	2026-12-05 21:06:25.704339068 +0100
+++ linux-7.3.0-gentoo.work/drivers/video/fbdev/via/via_modesetting.c	2026-12-05 21:16:47.056355992 +0100
@@ -21,7 +21,7 @@ void via_set_primary_timing(const struct
 
 	raw.hor_total = timing->hor_total / 8 - 5;
 	raw.hor_addr = timing->hor_addr / 8 - 1;
-	raw.hor_blank_start = timing->hor_blank_start / 8 - 1;
+	raw.hor_blank_start = timing->hor_blank_start / 8;
 	raw.hor_blank_end = timing->hor_blank_end / 8 - 1;
 	raw.hor_sync_start = timing->hor_sync_start / 8;
 	raw.hor_sync_end = timing->hor_sync_end / 8;

