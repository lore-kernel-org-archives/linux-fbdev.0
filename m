Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835340;
	b=aEUfxeVc5/o9t91kcAZHBqC8SFJ8Nt2pVhCfnsS+FNyAZ4AbYf4MGdIC9xoBdE91lE9B
	 76oJOGroWaNBrtSoaq3xEqhVmwsz8RoOmjxNXj+8BK4hdmL2MLqy0XMret/BSrAUNb4wW
	 GewyMpDxYKIGnPnpl9grFTcbDPrjPucMSgMzo1YoSK5Xjy6hD8RvkLB3pcfwhDtOqk0B8
	 5hrzFmVuXUktWu9kr/7+DnQWtsxyPtGubpPmBvq/Zm9EdAubJeudI/atEJtXCdcK58+Qt
	 lAlRe1jzHMEuJBJH4IrajsX1f3uHl8YolD49fRFPtpK6AgHl2bxdGkPKqGAsiD6qk8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835340;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=SIkia4yYkQluFPDE1cKyOJHyY07uUR/yRtBt0suRiqk=;
	b=oSH3DfH9aO63V/LPnbws+HZdevY/Ya5JmZ/q3FzpeoZA5cP4TYap3hmhUinIn9RHj0fm
	 ugrUlJNinDia5TA18zdXYrNK2xMwzfcVZ0110Dp20KngjoAOlTIikYUjt8f0H+zHzjJhL
	 +CjpxDYLq6X6QPymGucXWuFJwXZ9L6S42HDECwxxk+Jb20LUGmdbeY0gFNKPZ8HKhzSyE
	 AkQmjZDGJOBDAxxsEiJQqEOqq5Lnbu3Ix+Cz3buElIz/FjTWElOoQWdgAdKnJzogLcLc0
	 eDDGmeO/UQ1uR6EEmLWiqnbec0hpf1kHfY71jLtOcOqkQ9An/2eyR35yguwCUQgbhoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=Tzqc2sll;
	arc=none smtp.remote-ip=212.227.15.15
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED8C2606A334
	for <linux-fbdev@vger.kernel.org>; Wed,  9 Dec 2026 16:55:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED8C2606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=Tzqc2sll
DKIM2-Signature:  i=1; m=1; t=1796835336;
 mf=PGRlbGxlckBnbXguZGU+;
 rt=PGxpbnV4LWZiZGV2QHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.de;
 s=s31663417:rsa-sha256:mEHsalJwG2NFXM4pQU0NNTwY/lxQ
   zTOUG7pc2DhoC8saBJpShqD6SLeUGY38KUWjlGErKz1k5rTFhGkbrr/HNV0k4Mayx9bvJEJtQHP
   gSwHrm4OEIIRbdwVrjZ4lmXhMsecEA8NnWlzpJFRW6wRi9YgTmBq5XuJ0WE5Wug6qM6zrAynNsh
   sAVRIII00ZTB0nkTJtUgg+SFtDq7EyAECM/1arJ/uLKqdMp3BbGbZIxKwPcF4nPlJn0zjGozUa4
   Oo150LQKoYatipnIi73HjACHfnfP3YrD/JSsYDc4YgiqfX9rLz1YXKBrMFXQ4tPBOmW1/JU5E8q
   9aLlVvLaZX8cIw==;
Message-Instance:  m=1;
 h=sha256:
   ReLB0aSsQKh2omsMLKzNAZNVjGqEJUrWXMaw5bL1leQ=:
   SIkia4yYkQluFPDE1cKyOJHyY07uUR/yRtBt0suRiqk=,
  sha512:
   ZyNq9UhwJFFfr5gMEueAGsVWUKPtMjw7p5eERWdj+e69SsoSDRFuHm8gWfGu0W+g0jKi32+LpJvzJ/5meXBLQg==:
   GokjDT9Eivf+q1kqoWI2Qu+kqAtxL4PgIru8AHGoxqfpgQWRZZ0QCzM6pj/fahu7m2ETIvdZaSxFLZjZ0DBmPQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796835336; x=1797440136; i=deller@gmx.de;
	bh=SIkia4yYkQluFPDE1cKyOJHyY07uUR/yRtBt0suRiqk=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=Tzqc2sllHsFECaUSFXNY4WfnYBOwjro6gMeKDWGVfjvCa0KDVg7pPDknF9tdZ+HP
	 vKOvQZnwpKoZMup8vWcsVMaRuC/ClTY/oSA4lvDSMPOVv587Ojn2gpsdf26I2TNYn
	 zN308ld7JKxGNb2yBoo66buDaCb3mvHKOdCWI5j7NDga8/n55Bq/SGcvYEkgEIBKU
	 yTkpq4fxo2JGZFedZcsse8CO5T0YoLXOcswzdhmuPMOJzDOHddAXRoBmxxO4KB/G3
	 vUwaMsBEm17Tg19aow9iTWvrMHS7imyrN6UrmNNQe5fZugIuUVFCm6eb6zXDtAXrN
	 KyEMiJccRXIxFXSjcA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MAfYw-1xhxjM2dRI-001PN5; Wed, 09
 Dec 2026 17:55:36 +0100
Message-ID: <46f37b5e-1b14-484a-84b2-2dfdd47286c8@gmx.de>
Date: Wed, 9 Dec 2026 17:55:35 +0100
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
Subject: Re: [PATCH RESEND 03/08] viafb: fix a off by one
To: Johann Klammer <klammerj@a1.net>, FlorianSchandinat@gmx.de,
 linux-kernel@vger.kernel.org, linux-fbdev@vger.kernel.org
References: <0c62f3ac-8ee8-4f48-9383-1bf055fb9298@a1.net>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <0c62f3ac-8ee8-4f48-9383-1bf055fb9298@a1.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:wdAMCNK1u7oTk7mPUflQncUIQKoCm92sng3+uUf9ejKVPStkKGH
 SnD2bYFUvv7wQr/TGSsvvSU8COeX78rHvJNECNrVJvBRFOEPhcIAHhN+uKOO35OUHTpuM7y
 5mvrsz4ZHa6SvKXcRa0/FNqgnwrXDDFrqtlPC3iMEytP0AD/Icdge9hK5Xo6WjHbVC+Yqpo
 CjYvj+ZEpb3Qya7YmtkPw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:+hzkxANrM4E=;L8NiEFQHmeD+XmMGO4XMchXDMwg
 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

On 12/9/26 06:18, Johann Klammer wrote:
> On IGA1, the VGA CRTC start horizontal blanking register (CR02) takes
> the character clock count directly without subtracting 1, unlike
> horizontal display end (CR01) and end horizontal blanking (CR03).
>=20
> Subtracting 1 from hor_blank_start shifts the blanking interval one
> character clock (8 pixels) early, causing visible snow/noise on modes
> such as 1024x600@60.
>=20
> Remove the erroneous `- 1` offset when programming raw.hor_blank_start
> in via_set_primary_timing().
>=20
> From: Johann Klammer <klammerj@a1.net>
> Assisted-by: Gemini 4 Hydrogen
> Signed-off-by: Johann Klammer <klammerj@a1.net>
I've applied this patch.
Please rework the others.

Thanks!
Helge
