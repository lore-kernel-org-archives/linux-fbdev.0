Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.75.33.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796793536;
	b=Hmc8GNFubRcMjDHn6MhUuDyE3DjG2jzKp+UdAflJHVhKksrtWOj5P7Q02jPwNNHOHRlL
	 UlfN7axZdMXbpyeyDQ0/7/G4AYYJwmD7nD+2cnxAySz4unTlQ4n8r9Xbkh+d/FKuRltoX
	 07GeeisS6UZMIam5pojlSHk/HRF3P1H5EZFDzDsW2orkuOgj7/aaLJGIoyUk6fuJS93vF
	 M7CwuR5PSYjj/Wk72zQ1avPVNbYbDU8skng8mf3tvCnMmmuA8lenSbV5yCUod9hP65azm
	 Ws22YN/ureF1ewMPVLEVEe0PMzJl8EcxHsXmDxMrqmh1M8+6k7okyC0NYhxpV7c2vNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793536;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Content-Language:Content-Type:
	 Content-Transfer-Encoding:X-Spam-Level;
	bh=9szz24NV7gOc+wjafUpXXXfDhfJMHvpRtFHXfk8hc14=;
	b=CwCret1CSFckKpchOvn+zPyTj6BFswl1FB7iY4SK2t3NZu8IXOjM8rri+spb2HBOQjIw
	 7ONs9SMzlT9olYz24JW3/a3tjqMBwsytNZ5yNdOXjwsYgkdfB31xUT8Aus/9lGXYCR+zK
	 q1U15x77J5xh6PLOGnvoTVnfsITj9QpGCJkFeeGobnUQfWYo4Ud7Ik9XDlSuz2TH+uTww
	 x5M2UrjTwPjM0KwZ025EELLHf8I+pDcl9L5a2Zto6toLnGv0wkOU/MnWGZbmRvXAEPBF/
	 oX+c2uAldXv5KiILMKwdwcYT37F3wXwycXnM5E+g3BZXrbFVfBGQ2kPpjnl1tyJ96rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a1.net;
	spf=pass smtp.mailfrom=a1.net;
	dkim=pass header.d=a1.net header.i=@a1.net header.a=rsa-sha256 header.s=resmail1 header.b=tBNQAvTi;
	arc=none smtp.remote-ip=80.75.33.8
Received: from smtpout00.a1.net (smtpout08.a1.net [80.75.33.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38F30606A31D;
	Wed,  9 Dec 2026 05:18:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38F30606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=a1.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a1.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=a1.net header.i=@a1.net header.a=rsa-sha256 header.s=resmail1 header.b=tBNQAvTi
Received: from [192.168.0.2] (unknown [100.70.237.21])
	by smtpout00.a1.net (Postfix) with ESMTPA id 4jkkdm5NHYzGrqyd;
	Wed,  9 Dec 2026 06:18:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a1.net; s=resmail1;
	t=1796793533;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=9szz24NV7gOc+wjafUpXXXfDhfJMHvpRtFHXfk8hc14=;
	b=tBNQAvTicUsnGGrEwW++1F321EbYrJFerV9OnUMYVtRRFKtrNImIw26vJPW79olPHeHffh
	zY1m7osDo9/NYpa0cAIrt6bDb9jRW5Q5i/VJrWEge1mv7PjlZajMSi8ADmo6hrZ45F236p
	05tJ4lFN/kgwhTDnkDNcXMH7xwMmpGxAB/0+JEyGsGewfY4px5cvgzKn28HSV+RQ4K/cv8
	Hh+sJgIzJNfQ9QUquZBvfoy9acn17gi/dfhiuhimDNhZpAzpoquakhCD+3W3FkF6BQIB1Q
	gacNon3qF+KMr/qIa3t1afx1bWO+RQROCxnF8UYloR8fjm6Q6sDxkOOya2x/BzlTzKzyaV
	Axiu3VHPInCZ1PnZrrStZUILibUFd26I0C2LXInJP1uWreuSREOu0ZU8Gs7jHt39tNX0WV
	OCMXjapi8LwksVpSh1AXPdN+JJ7OR/0V2VMZGF1CD1DesAkLem5HS5gVoWxlmlCIkCpefh
	vJfuJU5J+om3HT+rAAj9gcSCvOpMD6r9Qg0HZqPticBJZKbOwWIPGZEjKeUJ7va9cwGioh
	9meumgffXfhNi5VrK/fDhgcvRc6c0O/+m4c1Khv4Rnll8N5/BpgQlkIp/3rxpX34mJ94Ax
	m0PVp5e/4Ud+XtN1isQEDP2KVmlmhAXlJAN8O85xBpgrYmdJ17yhM=
Message-ID: <0c62f3ac-8ee8-4f48-9383-1bf055fb9298@a1.net>
Date: Wed, 9 Dec 2026 06:18:34 +0100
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

