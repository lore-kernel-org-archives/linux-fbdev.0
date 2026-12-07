Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654646;
	b=DRUuSL5TbliOdLMe/A59cAzX/H1l3x9AmuPs86gILKyjE6B6LPvkCGcpoCTdhce6PNge
	 3vrWAmYPRZuPWR+PSMoTqLABATZO7LK3CSz4JaLWkLhjX6AzkVQ+ajuvLxiD2NjERgqDT
	 yUPpIRyEmP5f5TGC4Y3JravZINIUn1Za+occNL8Iydfeo3k+KlJdYgQhCKl4mON2yEOtu
	 xw9LspC+CDmt5YdmkYy2m590yvpXOisLcsW+8nOILnmzq2tLclIhT6+/NYtqoMpmeQr/D
	 LVj0BceusjcvH+8YUbdsOkqRpNXjmsnUYSy8oOIS3omLRWZs71SuPe1YyB6IKmpR8HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654646;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=G1f6x/CHYgqACkehf2gYiJcMQTkuCHJgyJ9T5l06sxU=;
	b=0OujDg4NvGENVabqzWy7xZNoYPNbOOZKh4JO1EuK9+tXO5TDuC/gmQOozHWokXOhLOuv
	 9urPQZ1xLrEZll6DYQUN/1byh24LrAngllD0eZmBhVdpkNcAvh0pOQPsQKFynqlhHzdtN
	 XyqZLcPj9ANXp6BKmin+9H7zyQV/Tlg3xAunF9dTP2Ymu2p0N5N0hmhyg6zg++dVGD6/z
	 f7k3emahRjjVVc+yULJ56KCzAtwN1vZbwv5G8Uh0ZbB+1IlRY7dWv12/wDNiuD62YwZ1P
	 nj48IMM1D0YNE5l0ZzSB8Yzn3S5NERh0ECOnov0or99u0ql1bzwQTHCI2ciSMT4fQGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=YASkaUaf;
	arc=none smtp.remote-ip=212.227.15.18
Received: from mout.gmx.net (mout.gmx.net [212.227.15.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2308B606A332
	for <linux-fbdev@vger.kernel.org>; Mon,  7 Dec 2026 14:44:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2308B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=YASkaUaf
DKIM2-Signature:  i=1; m=1; t=1796654642;
 mf=PGRlbGxlckBnbXguZGU+;
 rt=PGxpbnV4LWZiZGV2QHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.de;
 s=s31663417:rsa-sha256:NN+pLysaSFkH6TPOccxtYs4B/qML
   16ci4tsxYq+f8LN9cRjjNHVjHgTR98obv9TO5MRqikhCS5G+t2jSsl4tNXrDrolb1a64eRy7uOM
   be4cbnnsYtRVlf2KER0DTzIJ/y0iZIxMK/tPV0d6bnfHQ85CVPfY9iCZBM2NBAuONMahKPZgyXt
   5ezVzeBgJzUtmv0xwx0PKCb8/AZLYEr2NABrw+qm3J30yOCbdED7lDR8VPbgrR6cFeAD5WoJpur
   fTa8W3+K+WPV/5p6Ef+qHe/Z6Uud2WnrnycEzHJaaui0bOUJUnG5Ogobj9o3CoLar21o/SCFwhr
   9M4dsASWTZxT/w==;
Message-Instance:  m=1;
 h=sha256:
   UXVHymKZsbDzK39Yz9qjrBnFJ8rPXwXbjU/f6Ald8pc=:
   lsp5Cj2nSPoJPGeUM1NLxGWC8eLlGSQcnXTQtnTZQtk=,
  sha512:
   dOIZZsoEmBEjv3rJzBcsY8UC6fuu6ba0bIipXbv7uYKIqQg2CRoP742AUVDyyNFObshL9PBcs4lGYNx61WI0+A==:
   uO2f7nSOWz2r5YoXq9fPfyMybHEjt1IfMckU4XDTx/ynJp4reX8Vg8HDoRk9Ynt9cQWJgy8anJfQhDRwEEAVTg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796654642; x=1797259442; i=deller@gmx.de;
	bh=G1f6x/CHYgqACkehf2gYiJcMQTkuCHJgyJ9T5l06sxU=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=YASkaUafFrydgjBigRMRdPDuXyAMcgXAfsIIj9F12aIXIw1BMSRRQz1+X646CF1j
	 WfdtSiMjF5DpddmQRtSWW1yW7AurIsEICFXTJsiHKlREQqP2kerLuVZ+z4sj4OXoP
	 FTG14cdL0nJW+tLkx8JXhK309vhSi/58qZickTWFIDWu517i3kz78FwvUrkfsJX92
	 aW9aBOzHuz7ZAg+Qaohswre7h2L/HqxsLAAgQ0DIW0fIclGlyNAFIMKB28WwHWHUz
	 poUefMLBTPR8XqrikAiaRdi3fDW8wXTIPPbZ2puhO0rHHL8fxieekXOFYzI1Ifiz4
	 ObJGeQqB+vxOxEfW3Q==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MHXBj-1xfJ1n33oX-007hWY; Mon, 07
 Dec 2026 15:44:02 +0100
Message-ID: <a91341c4-1f5c-4e8d-b014-c79a4ef97909@gmx.de>
Date: Mon, 7 Dec 2026 15:44:01 +0100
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
Subject: Re: [PATCH 03/08] viafb: fix a off by one
To: Johann Klammer <klammerj@a1.net>, FlorianSchandinat@gmx.de,
 linux-kernel@vger.kernel.org, linux-fbdev@vger.kernel.org
References: <0e730509-d57d-4991-afd7-d6c1db709b2d@a1.net>
Content-Language: en-US
From: Helge Deller <deller@gmx.de>
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <0e730509-d57d-4991-afd7-d6c1db709b2d@a1.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:p643zzG2HGmD8up4ZdMvJDfFzSOzkK8xBBt+jRT/m89Scbn4ntO
 zQhVjuLSaEis+7uq4HMwNnkoJzoIeH2kwKKVtjD3ZyPlv5Kk4LrQyxnnAzGoRcI4FO0+C4L
 Msl/L/KAvM64esXLC7syklytEnDnU+umbXArF4nrFGI8mRQRH31wjRmMXMIZBT6/G+Ct2kv
 CCfAR/ebpQKJZip2xm41Q==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:xmz8PRlY4zY=;2srmq6QlT1UxxdCgWzyXXfnxp00
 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

On 12/5/26 23:21, Johann Klammer wrote:
> Motivation: snow on the 1024x600-60 mode
> GPT-6 thinks this was wrong.

Why? Was GPT-6 correct?
 =20
> From: [GPT-6]

Use the Assisted-by tag instead, e.g.:
Assisted-by: OpenAI-Codex:GPT-5.6

> Signed-off-by: Johann Klammer <klammerj@a1.net>
> ---
> diff '--color=3Dauto' -uprN -x '*.o' -x '*.ko' -x '*.mod*' -x '*.a' -x '=
*.cmd' -x modules.order -x Module.symvers -x .tmp_versions linux-7.3.0-gen=
too.orig/drivers/video/fbdev/via/via_modesetting.c linux-7.3.0-gentoo.work=
/drivers/video/fbdev/via/via_modesetting.c
> --- linux-7.3.0-gentoo.orig/drivers/video/fbdev/via/via_modesetting.c	20=
26-12-05 21:06:25.704339068 +0100
> +++ linux-7.3.0-gentoo.work/drivers/video/fbdev/via/via_modesetting.c	20=
26-12-05 21:16:47.056355992 +0100
> @@ -21,7 +21,7 @@ void via_set_primary_timing(const struct
>  =20
>   	raw.hor_total =3D timing->hor_total / 8 - 5;
>   	raw.hor_addr =3D timing->hor_addr / 8 - 1;
> -	raw.hor_blank_start =3D timing->hor_blank_start / 8 - 1;
> +	raw.hor_blank_start =3D timing->hor_blank_start / 8;
>   	raw.hor_blank_end =3D timing->hor_blank_end / 8 - 1;
>   	raw.hor_sync_start =3D timing->hor_sync_start / 8;
>   	raw.hor_sync_end =3D timing->hor_sync_end / 8;

