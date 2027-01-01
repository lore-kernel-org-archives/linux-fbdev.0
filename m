Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798829912;
	b=Nc39Zw3LPLaL0k2O60fYPxLy8+OSiuK6ezSnCkt2Kmb+Mxg7vxLJym+G7p5eWNUctMS9
	 McHazTxPVljVOcI3L5tGemKWecRruc5LrQlyaNn8kUF7xcbb3B/6qcqli0jWr2U58w0Ui
	 i0UWdS3YxGlK4rPO0Qug/lJaEVHq130KljTMpirxcTbRsLfVMQ18U5ztbLgCrcWWdjlK1
	 ToOVGDBQLlLgNriGCjTckJi7LGUC1Q1PPSbSnjRhRHj5HOwx5eubJgQUHGQ4q4rGqsm38
	 iXDiAg3au6eNzddCOC9bdkOV30P3vC4JKgKJZ6PyjKZVKeEC4rWY95N3UeGARfNLpfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798829912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ul1BzlbI8TU+PM7CmAPXuR+PoD6R9bP1XeA0E3PZiII=;
	b=y6Jn34LffX5/KLSIm2Zs4nAcdNYCL19HUTPT8HwcBhq4gz1CTyQ/oYxiwC40TjV4WhBt
	 0+7ytg+tMYaFy2Po9FvBfqS97q/G60ea6oaOKN0Wf91+NVe4nkO7T1XhDFHm21o7PQERA
	 mqP+qTKeeOol7eN1YDEjC4TX3WHjbtg4wodzGLK5IWU2GgWP99GxPTAoRVLeSmAFfaw6a
	 rrURVrTVmaQvZeyPq25RrvdeaRsYg/n7LO2rBbI1Pgx0LQTtgJzb6tpH87sK5XbT4wxlR
	 HjUYOaOxy0jrPOzf/wkegpSS8cS49fbQVxZBqEnWLuBGyxfhs1ET5+z5dalPo0ogE7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wBeOZmhx;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0101606A31F
	for <linux-fbdev@vger.kernel.org>; Fri,  1 Jan 2027 18:58:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0101606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wBeOZmhx
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4f221208eb4so92363f8f.1
        for <linux-fbdev@vger.kernel.org>; Fri, 01 Jan 2027 10:58:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798829910; x=1799434710; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ul1BzlbI8TU+PM7CmAPXuR+PoD6R9bP1XeA0E3PZiII=;
        b=wBeOZmhx/9Cdal9wjGlG3wwhSCDvgVRckzkqV5Ri4Qdf2ZIdC8enjoOPzvtYgXDDU9
         3+hNXQV1E71yL+1AU0j3uQPdJpUvTQnMFEGGqCNZKmzQvL4QdqFseX5J0s+xbF00juUA
         9E6ZJvt2ZxoTVL8AsPX8pBqSjLmvHH9hmGbqP2aCejg5++4qHt3UJqCMvVZZRQwKaWcW
         hBhzD/OC7ItNsvC/iyzzvbcSysk3K8m7Lpwl8S6vSsJ4fIP2QeOBy5OIyg+1lgzYi+QF
         LRQpkYkvcrtt/JumTWQatbR3NW6GjIEA4c9W2qKJ28p4JB/Yheo3m5JipTPHFaq2FGrE
         kgqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798829910; x=1799434710;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ul1BzlbI8TU+PM7CmAPXuR+PoD6R9bP1XeA0E3PZiII=;
        b=UMttMOeU+X2TPCfTIo2e/hXIc2LxtozaxYarDQa3e2gEbIRUXORPrHkYN8MPcZyiGs
         xgUtpMG4G+6XavNHCQ50m+6znzyrwDO2XXhOj8r9fW5R6q59KwaVRTXYZilTddigEws7
         eiEI81LDPCTzyCHxjHf6T2vBGuwabihLFecZtm1MnkmBIQ3J1Se3QkhD0IPdjROt0EEg
         T7xyEDfHQ+gugNDg2TfhKlRiAmPUN6VUVZ7P0XRNdxFxzp0YtXVjcombTUAKrhZhfJmZ
         yxDGsIIf+Zm1iC5e0YuCG61VG9uPirfi92hfHacRFT2TUFiZdtjNynCfHE6E//mvEQk8
         9QPQ==
X-Forwarded-Encrypted: i=1; AL+hErFxt5A+qUS83rhEeSDHGty8kJBuxVAc9O0q7TlsJNsC88fw9rAqsfoS7UhI4A5Q1UqiToRa+4C5UJMm6w==@vger.kernel.org
X-Gm-Message-State: AB4q+uE3+aBJr25Mxp3hIhVN6SPhEZg2CWAgCRpfJ/NjXKoqVK3teXGi
	ARMq7z9MJeaSYlIjFhaaWBDuKoYaSoeghjYOk5sYBn+1xQbf0jgxRyqjy1VDyYB1
X-Gm-Gg: AZFdTZf6cu8f+O/VmpxZ9WRE/Uw+1k5vlUA/iWyZaLiygRrS18pjtuq3YBFSoDaYs88
	6O3h/Th+/yNDvNa+XY8YJh496CswaytKUWHFN+StXQGOGeT2dtOdv1RwuHeZTjifRcFYQkXNXO/
	iCXgKMICsr9yY0DmqLHnupZYR3cTFLgkzgTxdOYaogpFV5xJIJ58zm6FyCYk7TCDhTEzRQjCpNb
	Qleet7TVesaOTu1odbxaIIKT0L/rGArVcj1mYIctTlyjki0Jd5SZDdP3T2sSRZ8eLElmsPzUpoF
	m3YnM0uOBddGXTKxYtyJjAtopIb/ZgCSgaGoeUoQGsDjAyhuLZ1x7OcSLKX++w1k/T0uI8WPG/h
	YR24fL3d6qUaHx08sL/E2TUnjMuQ8Eu+i3GlSsT94CXkygvc40wjhGHObDlPpgouHdwNJG6ZYxl
	zhXT/4a3ct4jQVMdRf+f/HI60S9yhjL3WD+dWxMNTBy/90bdbhLPTP/lfXBoBpAVc3dn1xXUy50
	HLU2vfvLlf4aPmWujaV3TsU6tAx+fMfbK8Rvb6xwffUe2H3wKty7KXr/zNEwO37hwfrN+GKQ8WJ
	wE1w35XdOrcTPXdiebRmAZ4xolKeZiDE60QKWA6NyOY+dI9yMy88havQaugSySzzRfZbw2Lvvqw
	E3xc5dBXAkcVw9Ba7WNoney+ANgGYK5huCTd/YO22MP1/qVkzjsW8/EL4X9UaGaI932rLQ4rQmT
	X9Y48oxzeRVL7UGHkwu9nliCHuUZwVIANjblk39y73i1ma+O937SnigZHaiJ3SWq+7NIbUxiFHn
	OyyWrTWqjculfZZTHGgI2Au2cBdSg==
X-Received: by 2002:a05:600d:2:b0:4bc:d9d:530b with SMTP id 5b1f17b1804b1-4bdcf8b1af9mr399713665e9.23.1798829910146;
        Fri, 01 Jan 2027 10:58:30 -0800 (PST)
Received: from localhost.localdomain (p200300f4af3bf000c813c5f2bfb2feb9.dip0.t-ipconnect.de. [2003:f4:af3b:f000:c813:c5f2:bfb2:feb9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf3baa405dsm384603325e9.14.2027.01.01.10.58.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 10:58:29 -0800 (PST)
From: Aditya Dhruva Bhaskara <adityadhruva2003@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: dri-devel@lists.freedesktop.org,
	linux-fbdev@vger.kernel.org,
	linux-staging@lists.linux.dev,
	Aditya Dhruva Bhaskara <adityadhruva2003@gmail.com>
Subject: [PATCH 3/3] staging: fbtft: fb_upd161704: use usleep_range() instead of udelay()
Date: Fri,  1 Jan 2027 19:57:05 +0100
Message-ID: <20270101185705.34878-4-adityadhruva2003@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20270101185705.34878-1-adityadhruva2003@gmail.com>
References: <20270101185705.34878-1-adityadhruva2003@gmail.com>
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

---
 drivers/staging/fbtft/fb_upd161704.c | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/drivers/staging/fbtft/fb_upd161704.c b/drivers/staging/fbtft/fb_upd161704.c
index 7288140e7c3e..94ae5bbf0547 100644
--- a/drivers/staging/fbtft/fb_upd161704.c
+++ b/drivers/staging/fbtft/fb_upd161704.c
@@ -32,27 +32,27 @@ static int init_display(struct fbtft_par *par)
 
 	/* oscillator start */
 	write_reg(par, 0x003A, 0x0001);	/*Oscillator 0: stop, 1: operation */
-	udelay(100);
+	usleep_range(100, 150);
 
 	/* y-setting */
 	write_reg(par, 0x0024, 0x007B);	/* amplitude setting */
-	udelay(10);
+	usleep_range(10, 20);
 	write_reg(par, 0x0025, 0x003B);	/* amplitude setting */
 	write_reg(par, 0x0026, 0x0034);	/* amplitude setting */
-	udelay(10);
+	usleep_range(10, 20);
 	write_reg(par, 0x0027, 0x0004);	/* amplitude setting */
 	write_reg(par, 0x0052, 0x0025);	/* circuit setting 1 */
-	udelay(10);
+	usleep_range(10, 20);
 	write_reg(par, 0x0053, 0x0033);	/* circuit setting 2 */
 	write_reg(par, 0x0061, 0x001C);	/* adjustment V10 positive polarity */
-	udelay(10);
+	usleep_range(10, 20);
 	write_reg(par, 0x0062, 0x002C);	/* adjustment V9 negative polarity */
 	write_reg(par, 0x0063, 0x0022);	/* adjustment V34 positive polarity */
-	udelay(10);
+	usleep_range(10, 20);
 	write_reg(par, 0x0064, 0x0027);	/* adjustment V31 negative polarity */
-	udelay(10);
+	usleep_range(10, 20);
 	write_reg(par, 0x0065, 0x0014);	/* adjustment V61 negative polarity */
-	udelay(10);
+	usleep_range(10, 20);
 	write_reg(par, 0x0066, 0x0010);	/* adjustment V61 negative polarity */
 
 	/* Basical clock for 1 line (BASECOUNT[7:0]) number specified */
@@ -60,7 +60,7 @@ static int init_display(struct fbtft_par *par)
 
 	/* Power supply setting */
 	write_reg(par, 0x0019, 0x0000);	/* DC/DC output setting */
-	udelay(200);
+	usleep_range(200, 250);
 	write_reg(par, 0x001A, 0x1000);	/* DC/DC frequency setting */
 	write_reg(par, 0x001B, 0x0023);	/* DC/DC rising setting */
 	write_reg(par, 0x001C, 0x0C01);	/* Regulator voltage setting */
-- 
2.54.0 (Apple Git-157)

