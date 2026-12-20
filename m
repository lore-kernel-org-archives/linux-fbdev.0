Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.54.127.82
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797763353;
	b=N40qxgux8Msl+D34v8ZtGphquNd56SvLMVs9JUkEjjjL6BYBCqJY54MzIOrjIW4fiW7d
	 aPjt5tnFLhSABfvfLLwRJRaaKRLa1rpWDFYxtXicPBj8MxvRYeWNApG3tRsWOFQdUcIrl
	 YE2WL+99XqiT3OmLLjn5CNzONZNlsEJtipnC93QKf7iVK51vovaNm1mzAvFB2Qvi+4sX1
	 TvdWIqcFZ/dYjufHdFlvjpWrFVlZ/Rg/Vlw0mhpbRaVinTxCc3iHW3M4epGah+WbKGwXM
	 v/onKsPlKNqhkKsKb6l/sepmKpf8j9Ea2UJTVbiMBnolHtx2g0B8BZ/uT16kgdzmTFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797763353;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=+G7JIjSC5CCmxcGB2tjGD5mcrC1an7UY66v3eVr1Ov8=;
	b=4U4mGN0OvfFZk8pKSRGyQAtburBeCTPeeKDYR7hbkTZ7TSBBVQNXNq+2NVBtfsQJl5Rz
	 9PqK86Jl66wkxTGZkuw3ukmEb+wjz7yJTJ34S0+X1Lx2ftWVIyXa9CM4sbfMnnBbcY1vG
	 5Ehd6aN4YcGDuQDZTGvgZx/hJ+vYioSMkIgUkECLSUN1B0IFjc/24PeOhHRq0oPVo4JR7
	 +66tWQM6P6hc7zJxMBCH4X10bE0ycqGAfgAWhoM704msB0MSZUvKgUxkrB22fOj/LLvNe
	 JZgF6P1dQL9Sd2jPZFACpTVSFyGYDPHQ74bl4haCEewbP6aHKrbPGodz6646PFZqvBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ilyasm.dev;
	spf=pass smtp.mailfrom=ilyasm.dev;
	dkim=pass header.d=ilyasm.dev header.i=@ilyasm.dev header.a=rsa-sha256 header.s=spacemail header.b=mgqiU9hf;
	arc=none smtp.remote-ip=198.54.127.82
Received: from out-zbxj-a82.jellyfish.systems (out-zbxj-a82.jellyfish.systems [198.54.127.82])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 889CA606A334
	for <linux-fbdev@vger.kernel.org>; Sun, 20 Dec 2026 10:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 889CA606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ilyasm.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ilyasm.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ilyasm.dev header.i=@ilyasm.dev header.a=rsa-sha256 header.s=spacemail header.b=mgqiU9hf
Received: from localhost.localdomain (unknown [178.226.34.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jsdHy37SRz8sWN;
	Sun, 20 Dec 2026 10:42:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ilyasm.dev;
	s=spacemail; t=1797763344;
	bh=+G7JIjSC5CCmxcGB2tjGD5mcrC1an7UY66v3eVr1Ov8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=mgqiU9hfzw0uWQrK6QJUUk6aGRsldSxBCAAX62tnyeEeX+k8Pfs8RaOUtawiQJCX6
	 h1AOZ2IRsvHhV8KoP5mmIF21fqRp7gv0DQxHe4sH1v+10HGDXYx4MpfnbHuxa1Owo/
	 REn6kE5MQueXbsx0YxkQ/Cb5wB/umPiKspyx2Cv1SPUmj2ifKWMZ6N/XwRh6nvZ+PP
	 F6mTtwk+e54AqxHqJqeGTkykr+9AILhM7MWxRrP9vKyCwm9HXZpE7IE0vQBGDo2dIw
	 G1+5CqrE1X6A0gY5a6uV2CIX1uSX9PT7704soxEDatCTjY5vhSQndY+UA3Ly8C8LK5
	 r91aH8D0mQbBA==
From: Ilyas Mallah <github@ilyasm.dev>
To: deller@gmx.de,
	linux-fbdev@vger.kernel.org
Cc: Antonino Daplas <adaplas@gmail.com>,
	dri-devel@lists.freedesktop.org
Subject: [PATCH 3/4] fbdev: i810: Bound the I2C adapter name copy
Date: Sun, 20 Dec 2026 11:41:13 +0100
Message-ID: <20261220104115.7415-4-github@ilyasm.dev>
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

Use strscpy() to copy the name into the I2C adapter's array. All three
names passed by the driver fit with their terminators.

Link: https://docs.kernel.org/process/deprecated.html#strcpy
Signed-off-by: Ilyas Mallah <github@ilyasm.dev>
---
 drivers/video/fbdev/i810/i810-i2c.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/video/fbdev/i810/i810-i2c.c b/drivers/video/fbdev/i810/i810-i2c.c
index 7db17d0d8a..6141e9d2ff 100644
--- a/drivers/video/fbdev/i810/i810-i2c.c
+++ b/drivers/video/fbdev/i810/i810-i2c.c
@@ -91,7 +91,7 @@ static int i810_setup_i2c_bus(struct i810fb_i2c_chan *chan, const char *name)
 {
         int rc;
 
-        strcpy(chan->adapter.name, name);
+	strscpy(chan->adapter.name, name);
         chan->adapter.owner             = THIS_MODULE;
         chan->adapter.algo_data         = &chan->algo;
         chan->adapter.dev.parent        = &chan->par->dev->dev;
-- 
2.53.0

