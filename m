Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.54.127.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797763360;
	b=Wjm3MHgnmqu+0qMJALr6GILIJFUtecGZJ+RPyG5OTJQJUkq5X1uHLnU/T/qnY7xf/Y3y
	 0RPZokTViojl236zNKUlVOeF8ZrY5hH9qbDPJQtB5O1hgv0X1vmHYAKlfSyzmWd1lvjOW
	 ieof7epRdDbS/NgJcUUoqxIo24Pvf+8doLlPsL+ZFbD3NMya/1tBbYOmA3JhG3tpUySFa
	 EQ1hNP3sRWv17jhvOvpbCQtqjU3NHIXiVUOF5RvBnI1+ZbXNXfSOwt6lgGr1N7K7P9w8w
	 bBE8NUyY8R5DXd4VYUud+Py51U+t+o3h1MlKfSxL/T7HnuUiSq5NdzSvBDN+7SnobDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797763360;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=stswPDEtdOZcY5/fCN47X2og8rCZ2TaIEx1AR7QaAIc=;
	b=Ruxs/AmOBKJAjdurPavR60r9+ypZn3eag7nFJUB+2LKO215cTG++59wQFEZ+FqyGEuLv
	 yD7pvgp9Fe6c2etQLLRT5DC/JT/dbCch1n2snvT1Dzj9FSUP81qDg2+8RSeS2+U5XppqW
	 Oqa97DPBU7tjZhXqiqbxXXflRd4RlZUgmkIX9/kQdPp6fFkfgzxfQUGFgDhk0NXBkDb8g
	 ErtwwEm1JkZXGQowDRQmPy4shehj0nqJ+NxJUll/kF5akq3jExFyXvFTIgzhxZQov75Oz
	 o1bmvmjg8H1U5sVS7Nknq+UtJuCZWSqD8EfYoIAmhhM02yNfqkCgjudQkvAcyIfTxYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ilyasm.dev;
	spf=pass smtp.mailfrom=ilyasm.dev;
	dkim=pass header.d=ilyasm.dev header.i=@ilyasm.dev header.a=rsa-sha256 header.s=spacemail header.b=B992IXR0;
	arc=none smtp.remote-ip=198.54.127.144
Received: from out-2z4y-a144.jellyfish.systems (out-2z4y-a144.jellyfish.systems [198.54.127.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8224606A31A
	for <linux-fbdev@vger.kernel.org>; Sun, 20 Dec 2026 10:42:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8224606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ilyasm.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ilyasm.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ilyasm.dev header.i=@ilyasm.dev header.a=rsa-sha256 header.s=spacemail header.b=B992IXR0
Received: from localhost.localdomain (unknown [178.226.34.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jsdJ06T5Tz8sWN;
	Sun, 20 Dec 2026 10:42:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ilyasm.dev;
	s=spacemail; t=1797763346;
	bh=stswPDEtdOZcY5/fCN47X2og8rCZ2TaIEx1AR7QaAIc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=B992IXR0ZM0YR4SACPLdXD49c0OPKAxOL1O71FNXmm/sPxmnfVLc5ZKwmpVrn5OVT
	 /oIh5BZMMefoomsUmzzDcSb2c/+FQEh88BeE2MjkdmLEWnA/PPCrbydVYQsAajqm87
	 I9U2C01zqgno2Bl23lJyi1WFvSTDQg/WIfgdE52+rzZwavKCJM/4KTaff/v7lT2VrT
	 giUoy5eUeWRO1fgW+jGFPsf8dkMtwZcrv7Di+t0GZ14qQPGxtWq2RNgtBj5c8zIfRI
	 015JSx7n7Vzrd75YGsvjsw98PTKF7SW+N1nhvExSS3BRRHDJEDTq03onMzjJ5XJS36
	 jApd6CNSoBkTw==
From: Ilyas Mallah <github@ilyasm.dev>
To: deller@gmx.de,
	linux-fbdev@vger.kernel.org
Cc: Antonino Daplas <adaplas@gmail.com>,
	dri-devel@lists.freedesktop.org
Subject: [PATCH 4/4] fbdev: savage: Bound the I2C adapter name copy
Date: Sun, 20 Dec 2026 11:41:14 +0100
Message-ID: <20261220104115.7415-5-github@ilyasm.dev>
X-Mailer: git-send-email 2.46.0.windows.1
In-Reply-To: <20261220104115.7415-1-github@ilyasm.dev>
References: <20261220104115.7415-1-github@ilyasm.dev>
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
X-Envelope-From: github@ilyasm.dev

Use strscpy() to copy the name into the I2C adapter's array. The
driver's "SAVAGE DDC2" name fits with its terminator.

Link: https://docs.kernel.org/process/deprecated.html#strcpy
Signed-off-by: Ilyas Mallah <github@ilyasm.dev>
---
 drivers/video/fbdev/savage/savagefb-i2c.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/video/fbdev/savage/savagefb-i2c.c b/drivers/video/fbdev/savage/savagefb-i2c.c
index 80fa87e2ae..820d1f8366 100644
--- a/drivers/video/fbdev/savage/savagefb-i2c.c
+++ b/drivers/video/fbdev/savage/savagefb-i2c.c
@@ -136,7 +136,7 @@ static int savage_setup_i2c_bus(struct savagefb_i2c_chan *chan,
 	int rc = 0;
 
 	if (chan->par) {
-		strcpy(chan->adapter.name, name);
+		strscpy(chan->adapter.name, name);
 		chan->adapter.owner		= THIS_MODULE;
 		chan->adapter.algo_data		= &chan->algo;
 		chan->adapter.dev.parent	= &chan->par->pcidev->dev;
-- 
2.53.0

