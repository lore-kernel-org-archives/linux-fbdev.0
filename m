Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798055788;
	b=y1HY/q5sn5bPYk6oTCYpsz9JcpE1RKMGN/SZDZYK/9MnP3m+L+gmH3ThZJP2YezuGlXK
	 P2PdLcE9/QmH9mqdzGT/nU5FK3BOPl0vRnP2Kn0bmJhA+bxiu/Z/TTVteVHhfYqRWpA4J
	 tBnMG+fBpjUlkIZUw7L1rqM8Z9RCSEOrFkxyxBCtQ/PA6lcRpUNUx91KyAhw7HHCVnpO3
	 Byq7SSW5WMjCp86qoN2uE6jVMca2hX1Mgmejc4k6WOtL71j0qGmv/qpMOkm7MDJyT5xPO
	 JFnJLO74txcy2cfq0R/wfCary8xhIlbDWSZtI3LGnreDT1MQNUkCjytRRxqvg+2ln1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798055788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wAi/smsLFKv6HMegqVMSUIxf6YbRMKkdmhgSr2LwkHA=;
	b=WvUMeftBhuKpM8Udpflz570q6g0A9Bqyry/jdNctxeEjBhs1eo/s6AaKQD1YennpEc8N
	 zLGJVE5C8afIZXxsDAjsFI2jMrgBSm/FaDJQRnP6lYcOZrTbDYMtYNwRiulHwm54rUOB9
	 kCDgSr/2B8pInDFT3VSv5LjtlV9kFB2metYtqZ0j+RPxYJr25lx0pyb5y9FrB8LicIY7k
	 WE26pOO/t3L9s2pVtc3Vcks2xRWXzdLEgolheVA93/8SvNFTxj9fYBDFK77a2nevjuCQl
	 mzT2NTHmJmxQgFGmtgFK+tmzDT23hyupLcGp0ayJlVIIMA/qih8smo1g5ASPYh1Na4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NCcxON6O;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DBA2606A31F
	for <linux-fbdev@vger.kernel.org>; Wed, 23 Dec 2026 19:56:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DBA2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NCcxON6O
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8f23e273f34so1097101b3a.1
        for <linux-fbdev@vger.kernel.org>; Wed, 23 Dec 2026 11:56:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798055787; x=1798660587; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wAi/smsLFKv6HMegqVMSUIxf6YbRMKkdmhgSr2LwkHA=;
        b=NCcxON6Osz5Wzd2yHCnssONAgYn55P6YyUohOEXnlX1kXwBCV+gxxcOtKzUw0KRLLQ
         JkIIjaDtlgj+fIksfSK1vWMiHasBt4btK5md3bTxDOE26bJ9roCA4igRRXCqixw4bHqQ
         vEz9QdQb8I8QHTDyBAJNdMUGLcfYKKHqiHJZv2S1zeoPF9Vu2x1ie4OUbOp7KcgEO8Xs
         HqMu6s6C23NWBW+DkPGiwbGUyMZS+JnQpXoRMjKCiHa+JZn6c+MI0wdK6Iu/AVl/iUYa
         bTOHSEgBqWEJTMEN1F2YnSerLKfURP/fCKy947ZpRcSapCodR03ofjzW5xH8yc1UieSN
         HGSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798055787; x=1798660587;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wAi/smsLFKv6HMegqVMSUIxf6YbRMKkdmhgSr2LwkHA=;
        b=wky2IlKtXAa0iKD2no++Ou25M4CAt3o7tmwezgbpmqnw7yiWFPSem0PAvcPLjbHpPk
         gNs1/BxNTih8Feeb1wEnt1QB4wE5lWYLSBfjA8rcGeLq22JKoCiKMYmpbJOF4jz9/GXM
         Qekxg79IOTssi1xR36MWnZrcdAVXko3dOKEXdeJpyI/eugZ5TwQYCBG7HcZlEIcBdPv3
         8CkYYByfY+/ptnXt1PyirT01A017AIdmuqNxIq+/6nAwyiUleKJPj1SNxrSKGlHt1BdH
         tVq4rlYVIPYWOL//bsINSVIWzcm0X7K0M+kWRHrKl3MGFDoysJ3KKlf8JqfXeMwkVe95
         XaZQ==
X-Forwarded-Encrypted: i=1; AL+hErHXgkG63bFgRu2uF9U3XPHnO7p48bKpeudUpe+B6GndJ12pQxuNFsWDff/yCL7Coo4z3qVapEYBDS3ijQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFZTeZhZvUsSs1vrUsHySPUx8b1k6iXL3QP1FQFyhACSyueHRJG
	XsH/xeRfZiLjDGqhbuh8kuNUPCBZzMTQSKKJ588LhwiUn1k2HYfKDtNd
X-Gm-Gg: AZFdTZfyw6old2xqM4N0Dh5CkRD82YMJYSDwmWdpZL9Fju/kRU2uiSKWax2OoVnTkpj
	POrCJVL5uoJ6SmbHfgfIlbQycgxXrBijVzpLc+Q2AMhRDQ4B+6NNXmUYbayOatQM2dnI8MQkkbf
	Ddz1Rt/NoqWq9JIlHMC1tWIAIha6KHZIPGsjWSeHoIkOtjbsJEHcN/lASt/DDc1BCkw10y5J5Ti
	YEHkZwHej1osJSSkui4GIbliaoo4p7gRC73aGG6MJjBWx4abhBu7LL/xXMf3v2mUef7+cdkM92h
	TBSHC7Z8sQBYvnTnkIiTHOQwGTzchamW91VRhynPYSfdfXqPYjJbO7qs3fhVuhER+l18cyjPK0x
	dLLLAdHB26IgJNDuMZVFRAx2B2l7UKbHZhwddGBfH83OUTO8gOD7VX3G3r3cbGCOBY/cCT9VRh+
	EjBuI0ODoW7TWTJLAIx5+qqhmY/+r9L5pd/Rs68SGjmLNOfiAvdx44xx4d8NKsxajD9T0H8inzD
	aDaV7zQhF54YjJ1Ji9ensDBYeslyRiqkLUYjZNBywm5T3Nrdb9tPw/lCoDrmMiumiC8CQ50boNV
	/7+tGbUDz/tbzP9Fg9Fb8Q96qijGyv9iKRTMFlTS0WupQikN4eDmgB0Lyyvvkax9TBaSZ/U5kdh
	srST5JpxVC7CBhgdf8OdaS31BZRA1zmn+j4yZQkZH2gr7iClen3WoGF96G+yS1LbCGuVTqLuJpl
	ZEIg5ZqRCC8ZhS
X-Received: by 2002:a05:6a00:2293:b0:8b5:b676:4a90 with SMTP id d2e1a72fcca58-8f274b9f4bbmr5767703b3a.2.1798055786621;
        Wed, 23 Dec 2026 11:56:26 -0800 (PST)
Received: from prim-reaper.domain.name ([2401:4900:1c0f:b786:5591:c151:ab6c:d656])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2460987c5sm11385233b3a.6.2026.12.23.11.56.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 11:56:26 -0800 (PST)
From: Tegan Jain <teganjain527@gmail.com>
To: andy@kernel.org,
	gregkh@linuxfoundation.org
Cc: dri-devel@lists.freedesktop.org,
	linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev,
	Tegan Jain <teganjain527@gmail.com>
Subject: [PATCH] staging: fbtft: fb_ra8875: fix newlines in dev_err() messages
Date: Thu, 24 Dec 2026 01:25:33 +0530
Message-ID: <20261223195533.698589-1-teganjain527@gmail.com>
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

Fix two missing backslashes and one missing newline in dev_err() messages

Signed-off-by: Tegan Jain <teganjain527@gmail.com>
---
 drivers/staging/fbtft/fb_ra8875.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/staging/fbtft/fb_ra8875.c b/drivers/staging/fbtft/fb_ra8875.c
index 0ab1de6647d0..ebf9eb3b5c6c 100644
--- a/drivers/staging/fbtft/fb_ra8875.c
+++ b/drivers/staging/fbtft/fb_ra8875.c
@@ -143,7 +143,7 @@ static int init_display(struct fbtft_par *par)
 		write_reg(par, 0x1E, 0x00);
 		write_reg(par, 0x1F, 0x01);
 	} else {
-		dev_err(par->info->device, "display size is not supported!!");
+		dev_err(par->info->device, "display size is not supported!!\n");
 		return -1;
 	}
 
@@ -204,7 +204,7 @@ static void write_reg8_bus8(struct fbtft_par *par, int len, ...)
 	ret = par->fbtftops.write(par, par->buf, 2);
 	if (ret < 0) {
 		va_end(args);
-		dev_err(par->info->device, "write() failed and returned %dn",
+		dev_err(par->info->device, "write() failed and returned %d\n",
 			ret);
 		return;
 	}
@@ -223,7 +223,7 @@ static void write_reg8_bus8(struct fbtft_par *par, int len, ...)
 		if (ret < 0) {
 			va_end(args);
 			dev_err(par->info->device,
-				"write() failed and returned %dn", ret);
+				"write() failed and returned %d\n", ret);
 			return;
 		}
 	}

base-commit: 56a798102047d888d67c291556c659daff140593
-- 
2.56.1

