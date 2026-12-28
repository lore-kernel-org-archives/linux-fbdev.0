Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798452376;
	b=Xv/u9xRUuB5U3tCCwWSYLWkrRevdJDnuL1cYCENMZA26k513L0KqnyBK6NaKSQCblxH1
	 h0RlLabe4AG7ceOoxUf4aKH6rm585pvzS52aANE2/vHZvfMo49AuO9Sd/z/VnMTH8KmPR
	 B2jch/0ffBFtJlK/DJS9Th6AZzZw6DoFPiQEPUFEh87n4x3VpFPW43ULnqhGKVNHXcsHU
	 pFDjLHagiWzBxoo6s3mCniJfe29UfgwTXweVQpSrO/TqVrGwVCNQiWTwcwqD9iSjdAbKs
	 jdlLyJRB1gW3HVJjAXshhxxFaT7qef2YiRTwoIcTsbbFIpbnd/80OETV/vrthA4IXRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798452376;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=oL11rN9HIXz5oNkuPafLOxLYdfAT4i5WeI+MMNPbyVg=;
	b=EUHOjGBRUcEXBZIJXJ29XnACJhNr1CrDWA83WToU3E6Dsyn35aSNI+Sg4ghkl0auwwgb
	 t8yReIQFFwLDngjyZj7mKHHEdYAio7i6Is+RROUdrRMRSr8me0gMQ3tZCIkbzLNhg+V6h
	 cJBO+wB1iWL3+EWtEJhCibYlGnScOBUoj1H/2iHxOtDdJroS8Ees1aM5lz7IthI1IlQEZ
	 nFMtO2X4kOWNkbtIveuWi6aO3LZSLYEugMVg11/Nah+w9qp2NGRXgkPopaANOzcE6GJKy
	 ECXaK9FUoKoWB2f2vcFVj1WN+ah6zLmZbuEdOtGZwv704t25GuUkcwM1ZHbaGPuVEEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=Aqjq2M1x;
	arc=none smtp.remote-ip=212.227.17.22
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BD1A606A31F
	for <linux-fbdev@vger.kernel.org>; Mon, 28 Dec 2026 10:06:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BD1A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=Aqjq2M1x
DKIM2-Signature:  i=1; m=1; t=1798452373;
 mf=PGRlbGxlckBnbXguZGU+;
 rt=PGxpbnV4LWZiZGV2QHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.de;
 s=s31663417:rsa-sha256:RqQvGIIk2Ah18iAHxgi4M/H9Tx9W
   VfGro9QqSChAag69X+6qRMR0q4YQgd08FYvmSW31zyKXcv7lAvCxSrCJT8djMr+7UtsAU6LRXw+
   aPeyoaRhw28vTgxp4qoigBbjotbWbi9JYsXIuEksDazkzd5BaAHGkFE+VpZI7PY/IgSM6PKtSU8
   dDPXvTM1Fe34gW4/DO/t5YwRpPime4//Mz9v+PTKczX56TqqpYUlUrk9z7Sps2YxxAqx4dCdqtx
   pfHaaKQzUqh1qAsN76nHe+hIYooJw/ufjOboT3R6E+a+nOAgbSF3wVNae1fAAuUZhoJ+MYnnQEl
   Fh6P1OR7LB8QMw==;
Message-Instance:  m=1;
 h=sha256:
   XgnKAEDONV3w/7KUBecLHOiqwMDcaXod0jqKep18F8U=:
   kLleQK/U034sUSZW9UJcl1X97P5Vx8xg61lZhxvoD6Q=,
  sha512:
   SD5PYPyCDGJpKj0ufdPvknPzecvErOL3bLK8ISEAe3zvP0S8tQX4mw/zxxRMh4pKvEafJLc9wQWy7RSTUlQelg==:
   BWLF3THYjvpJskaVszpiGnn6mubUil1mROXYHwSC+xwhxTyxfYe1IBoM4s3n04QzA+zwYbWu4v08na+CWGQX3Q==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1798452359; x=1799057159; i=deller@gmx.de;
	bh=oL11rN9HIXz5oNkuPafLOxLYdfAT4i5WeI+MMNPbyVg=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=Aqjq2M1xAWhRCdvHqZsD/iGWmiDr2qsYiaYy1lbpsB7K499Y4T8sx5FUQ1zzuaUS
	 4pFLE8s8ZOtF6PVHQht8DfGu2JdXvGCylgTDcaJwYBW6yOWI+toWELeJF2zmut+tc
	 U6ZU9nZ960QynUy6zIQS2fuGU3vQDJxTo4w9RyUV3zmqrWNZ5bbeDvVUJJ9LOjM0P
	 +fUtbrjWPvJeRtAxEebOe29ZRhaQza9pog2/zNDOQBwies2oU1opFitx2pPC+IF9W
	 v72O8RLRswWPPdkC/M/nUKOthwPDD2VZtxgaVjMGJZQ+wQnz1g6OE5jrjykauhIkr
	 Kap8z8maPrHj37L2xQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MhU9j-1yClfg2Nsp-00nfUS; Mon, 28
 Dec 2026 11:05:59 +0100
From: Helge Deller <deller@gmx.de>
To: linux-fbdev@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	Bernie Thompson <bernie@plugable.com>,
	James Sawyer <james@jamessawyer.co.uk>
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] fbdev: udlfb: make the edid attribute writable only by root
Date: Mon, 28 Dec 2026 11:05:58 +0100
Message-ID: <179845230590.10519.14367727621358222234.b4-ty@b4>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261223-udlfb-edid-perm-v1-1-5b0d277e11c1@jamessawyer.co.uk>
References: <20261223-udlfb-edid-perm-v1-1-5b0d277e11c1@jamessawyer.co.uk>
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
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:wDTtq4xm5ZwzM/ktmQ/bokl4AWp0D8fn/V3yuqB+DX2ykqMIGzl
 oq1a8R/m8YFUT0mVxBKygcSnmnITDtA739xNQ/YuTLeTqZE2+bmahfShhnecBdxa+Wy8N1g
 ooY4ir30FeulNhwpCmsyEKahLlYtWuWgiVOG0VX08MrPCT6tlXRxLmhK9K62PwLMjuutLE3
 tMS1isXriQvooxYkwgC8g==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:VnLLoVZFjRc=;u4dHyLwBNFlSBbsArVHMPlehqqF
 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
 mokt8vkha1Jyx3TVFFS4Gx4O


On Wed, 23 Dec 2026 12:14:47 +0000, James Sawyer wrote:
> The edid sysfs attribute of a DisplayLink framebuffer is mode 0666.
> Writing 128 bytes to it makes edid_store() call dlfb_setup_modes(),
> which throws away the mode list, re-reads the EDID from the display
> over USB and rebuilds the list. If the display does not return a usable
> EDID, the written one is parsed instead and, once accepted, the display
> is reprogrammed with dlfb_ops_set_par(). The write is refused only
> while the framebuffer is open.
>=20
> [...]

Applied, thanks!

[1/1] fbdev: udlfb: make the edid attribute writable only by root
      commit: a8caf8dd03bc52a81b95cef5f407798571c784b0

Best regards,
=2D-=20
Helge Deller <deller@gmx.de>
