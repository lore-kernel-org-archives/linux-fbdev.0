Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796422054;
	b=So6J3FbhnZXYSwRsO8e+vXL/YD9PoU/P6y2doEVuisAlUOdPyt1o6gg4Q75w9xeCnxCX
	 h/+BUGnLqS+G1tXYZJ93919YzI3mQpnWlhGuyf4SUka78/IGLNCOEAjPOyz2P01eZVJDQ
	 QbTDrH5BBqdJroKosEsDDZwRuCRoDnwtAddPWtN0szalI7+0RAefyWwg6ehcXAS+Ksybg
	 fgQssQgF8ua+sLdR4+z6lq7HERud2hFGjX7PLnGmVPcPfQ+A04zzV6RZrFFi5Hqmhd9fq
	 MONi31IazQ7CJcQ1IHwgSKQvuPSdzTebx+MC1g0IgcRNjg70XuHeKpwktX6SBesrsbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796422054;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=ljSvkj3CGsuCVCNXYKDC28loLrSIZZv7ZMmfC0BRbnw=;
	b=F0XLaA0I05Kkd2rEGejHRndjucqW+VSbk8tieXc1/6vPLF8wNeitbiB70agvhQVfEXue
	 yqQIDoOXF6eb1YgbrQ1h2lr+B86v2l4cynGU21LzNWi9OwNRTyVyXFKseusOtsprvCHOb
	 jCW/jWIADb+cEPJX6G67aZ8Lal/90MyLbKCoimwvW2Xy3a4JJnN0hvAaKFcJbbE1xLvFb
	 3YPoA/bhmuFq6b2ZyEu9QAmObc/it8ZNJ5hEMgcqkI8BnCZlnaQ/XujIWdw7Uv597f+mB
	 4rfxvr5AoLo9HR8NohBlvK25QIU8hcb3nJKZufDZD3yqDEr3F+NkrKEPQN5H1+vgYPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=r4SDRqVl;
	arc=none smtp.remote-ip=212.227.17.22
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46E16606A68C
	for <linux-fbdev@vger.kernel.org>; Fri,  4 Dec 2026 22:07:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46E16606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=r4SDRqVl
DKIM2-Signature:  i=1; m=1; t=1796422051;
 mf=PGRlbGxlckBnbXguZGU+;
 rt=PGxpbnV4LWZiZGV2QHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.de;
 s=s31663417:rsa-sha256:jpTw+vHfldyXksgZu0IhPd5uQHK8
   LIFLBiZ7nu7CGer0xI7r+7+dMoHnMSMCnRzcspaDTzhG7V+knfSLFz9/iOHLS7inX/UXXnmR+KB
   ZzyfqbNwsnhWj8uT3syPHQsJCfQgZzjg4G3vg+jjH7XucnmA6ANX12c1c6guHLRq7DlgRAfY4G1
   Pn853B5j3Z4vis/4WdI8hjnFsS9jzrAjpFeHDbG7eguj9WTkBKL/vFvF6wnYtxB9bqMwjYASHp9
   k3jQ0jji7h9pqC8a9sQFAjGgBS59oqpJCTzxZ7yGATwTQ/V2WkYCdr3CFOwHxoM9xeA8OElTcbr
   7hpY4IvRRYYObQ==;
Message-Instance:  m=1;
 h=sha256:
   9sCmx3uQEu55pFdXfSGyU1/ZZ79TFccft9Ck4FOymm8=:
   ljSvkj3CGsuCVCNXYKDC28loLrSIZZv7ZMmfC0BRbnw=,
  sha512:
   bvy/RQGhEWC2O+IgABvuG02PyNUefR63DtLOeVSpP0pMLDpWsudt7sSUVKGjuEU8f6LNX2L8Y1nfPX6YC3Rcng==:
   16WVvU1cEQbZNqRYa335dVmpyl3XNAVg/PW6BYowuETTdwCcAvLAD3TUaBXFdykUs8EfLj359Ydkuvg+fz8iYg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796422048; x=1797026848; i=deller@gmx.de;
	bh=ljSvkj3CGsuCVCNXYKDC28loLrSIZZv7ZMmfC0BRbnw=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=r4SDRqVlwStkzbn4D8LQPoxAaCUtnybkqJEfgO7OGwMdoAxWxmhepXo3AwnDTQTs
	 AFUX6IlR6JyYZdFufTFFt2JyyRbYudkfaRbL6X5Pba8fQlZPiRxV1Ti1Zz3NVaVOI
	 b6kVpIPIZ27par91VJ1YrTlfl9VJIRPHy2Xd/4rh0nHNihlz7ANJDdTHEV4krjvXC
	 2ab0iSQ4hC33YhN+cozhZIWtG4XZuKP7q1jcjBDAyqvbuKxAqcfZGBk0pl8QVdG3q
	 BtMcJR3DqxdCRIUR4zd9RCNfAhiPEuDQnlsdvHOXRLg4W3FuIoLWw2LCzb3Q/ICUC
	 sXezVRerLNbmoZjxXQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MRmjq-1y1gAU1ezC-00VX4S; Fri, 04
 Dec 2026 23:07:28 +0100
Message-ID: <23ba8aca-d76f-406b-b202-02e623585f28@gmx.de>
Date: Fri, 4 Dec 2026 23:07:27 +0100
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
Subject: Re: [PATCH] various fixes for viafb framebuffer
To: Johann Klammer <klammerj@a1.net>, linux-kernel@vger.kernel.org,
 linux-fbdev@vger.kernel.org
References: <3f46d935-231a-412e-b58d-38fa50b6dfdd@a1.net>
Content-Language: en-US
From: Helge Deller <deller@gmx.de>
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <3f46d935-231a-412e-b58d-38fa50b6dfdd@a1.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Provags-ID: V03:K1:p9fOaD9G34ca1MsrnfgL9OQinU7Di98kSorpSPpHhLHZdDZLWo6
 GRQ4Ujz+Y1cEjU3peS/gH+uBlypHcI7Oy3SPusVi4XkWnEF/tHeY3e/b3uBOd0HEiISJfFI
 SgE7CHisRWKL/b0RvaiDg94JOSbbUR1juxoP9MJi6NGv3Ybd2pTSQmUYLYGmEIJBPXqjPQ1
 e7B4aFk2f3AY+azQ8s9DA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:NMWfELO5kiI=;JuPM3Je7fZbqdKCQFM0sRw4j2IX
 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

On 12/4/26 09:26, Johann Klammer wrote:
> Good morning,

Hello Johann,

> This patch adds support for doublescanned modes to IGA1. It also
> cleans up several typoes in the hardcoded mode list and associated
> visfb.modes that prevented those from working. The 1024x600 only
> produced snow on my display, so I had the timing fudged by a chatbot.
> Chat-GPT6 also claimed there was a off-by one in the timing
> calculations. I fixed that too.(no idea if that was hallucinated or
> not.) GPT-6 wrote the code for rescaling the cursor image for the lo-
> res modes, and a bunch of the modelines, too. Most of the lores ones
> were lifted from modedb without changes. They seem to work well
> enough. -- Johann Klammer (with GPT6)
Thank you for the patch and your efforts to enhance the driver (and
especially for really testing the changes!).
But to submit such patches we have some guidelines, as documented here:
https://docs.kernel.org/process/submitting-patches.html
In your case, please split the patch up logically into 2-3 patches,
document what each patch fixes, add signed-off tags and send them inline
in an email (not as attachment).

Thanks!
Helge
