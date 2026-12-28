Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479242;
	b=gY6jDmcwhbXFFIOkn3YGqlIgMSkIQkoSJTGKCHS4PGau4yZ5qEnF6zRB2ua2aBzvGWVo
	 EHMvyMD2OTvdxOT3VgVCcUBT15EVWG6JuH1F6XBbQfNOEAfYBPnOap3N1IusZKpv7ecUW
	 uiGbeuR6RWi2zfKxih3n59cGUZRQNiEHMt6zHWj46nQrKZHk2QlMoNpyfnlGKDBaQjE8/
	 iFTNZLuze3768JZXXNGEUK0eC9FTw5hFLP0vPw2pNDuPb+mIPBikGzpv8m/bXfamilHba
	 06KLbfutew1r8UlAVsP3FfLMIO2djjcB/9R+82uAzFItcCE1OFmgxuaChGeyQjVLh2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fK41tN3PDNzwT5DXPd43LC8J/F9QKOvgqF2OSGE1yfY=;
	b=QCynwZr9IBhEeO93umPzSr04hBZSYuJWLWVhKE3cFW4aPscc+mzK2w3g3Go7e+fHqqlB
	 72edB/KNKeO6PyeFIGawPbYn49G0Y8WuBH1rfcaMgoyXygpNlWVOa5D4/OQQL3MpzIPhB
	 vJ+rT1XPzoqPtIjUtnA6DEbo5Xd+3rPMGU7cHlBIBSI1oP9Z2bO7Yza027/kLYxxWOa4x
	 AV7mwc3EnvNwrkUA/v4KNANBQ9CHmBwrbrNsT1HDkpxwQPkTscKNMEmEHIw1mzhc53REd
	 rwg76UMkFtAYa5TTJpWsc4RJF9tYapR+7hQqyE34TVhFiPrrtvLIwyyTb40Z3fjLOIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Il/r9SOt";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8C99606A683
	for <linux-fbdev@vger.kernel.org>; Mon, 28 Dec 2026 17:34:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8C99606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Il/r9SOt
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bf379eea15so6315525e9.2
        for <linux-fbdev@vger.kernel.org>; Mon, 28 Dec 2026 09:34:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798479240; x=1799084040; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fK41tN3PDNzwT5DXPd43LC8J/F9QKOvgqF2OSGE1yfY=;
        b=Il/r9SOtFEkPFGSlewQUdAK0yggQdgZu35L5HKU7gYZwBJvjsjjsbyAd/A4xG/mvIt
         jDWpgA6t4BHckZTutc+JlBFMnGAZHsxrj6+qbLItHC3Bj1wJvrp5pR3iQu1rTuBMU0et
         bOKBpVbir5QPMKjvDOOvVZSUXlt3Js9nmvGEQ09l3ZUuN0IUZO8wOcVOBmWQMh4XUdQr
         hLTPOJf5Awa/NIyBkR4xcmV0NfasARuPjmYMOrTw9xOzeyZkvCeA1JlW2poeAyUc6FM/
         xridKW9R96zt/Ea0kPnBsie8erbeavHM3DL3JfUy1W6cdPaMSo5qYAyqVJ0J6BUMMq+t
         aVfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798479240; x=1799084040;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fK41tN3PDNzwT5DXPd43LC8J/F9QKOvgqF2OSGE1yfY=;
        b=VXVBSFVWNOz839IwpkKOyeY02Zth6v6G3zkdwdmIDwHNs+hSymKsA1BjQ07Zn4PQYK
         0BdctBIxuuaeZ9qVpM0q89wo/4Sy1JJsSrn7xM7Ik7TkjWlc3ob8K2n57OEg7v6NAVMm
         QhePewvMqdg6JbHQvV/JPJa8ISsfnepHKp8cFV7Q2EbK2RutGcbPTk1SH+S8+isS2EIs
         jWHC1b0PdjEGfAZlAk6X5aFnE7j5k5OK+mQb1t3hl4G6Om3+nIYzcRo2W45qzv5TYkPT
         Ivk8qrWZfe4RXmqrG5r72IuPMn8Q+Psm8lX4OQMDV5TsDZRy922ybrp4Cc8ymyrgG8A6
         6qxw==
X-Forwarded-Encrypted: i=1; AL+hErGxO2omrAw9eYTmgQGQb2uLJPktnn+Hllj2e+oUJbnvvIzLOiaqdLe4JRe9knPPUdUY5EqOFerXAY889Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uEMPZAs/+dx7kDtTpR1oIF8t60lPwAsa2dsdTCj6zCZdTP5lpzC
	I2imLY3fyBhnKap6zQEmrjEABHI5rRk8cjpiqD5ERuKtYUVfHM/8u/Ou
X-Gm-Gg: AZFdTZcdvMpoBf0MSu6chxxFMcIDnOy1vJXFZ83uZAv6WaTYxfka2eQK81Tb5hAn0Nl
	12n0Y7Xq3InYQ5KA/AlUY7wU4kGDFuphYlSBA67Ora7Ytipbh3C1Acgb5D9DbCGmfGb0iWAMcM7
	0OUIzbpfBJcxNoNV4HTDZqVni8QZ1D/NVUHtDUm3SNZMyhC0k7dw+NziRx9/nh7/4ZyoAMgCo1i
	yw3YMvhJe7JbaHpbwHwnimiCdJ6Nk0PwHfohiL8xkzadmUSsyEYa9wVoilSc8QCnZoJHfHlN8eB
	2mcXd0c7l6PYSyKhg1/k0EAS809j+94VT08/3VLuymoM19dOVVP/ywII1ohhgjPm+xorAs32T+x
	7QB6dTlIQqltgZIL4Z+wSe2THSQGnxb507uaLy2Jjl2JMywRqtNO48PUkCZP7C0UBeAanfAlz3X
	/kuLpqPNMJMY93BYkpaYBkYWh329IF57syM8XnmrTNjxuhOQ7MbZD9tm00LumSu7ClExcnZ3hlg
	4aJOMpBlyERZOgrfDayV43oBy+sxM0cOIX0E61mSLYM5TxFGXqpDy6pgya9UzUrsF7lS2z37+Ju
	YQI/mnLAWPyoicCxHQ0WEOzEB3sR+kBCIUv0S+4Qm3M97nyB5MGKCWg11Hrg3Af8N806kzCOvOZ
	bXZ9mhc4cBMFLv2Kr9333i9W6iq4FGvZe1SBImLzihD8/BimddvO+VTC6oihkLoVcK2Zp1hcizY
	Us3dDAGBcC7duVotXguHRr+Wiy
X-Received: by 2002:a05:600c:6287:b0:4bd:9759:e14 with SMTP id 5b1f17b1804b1-4bdcf85c5cdmr328887835e9.4.1798479239928;
        Mon, 28 Dec 2026 09:33:59 -0800 (PST)
Received: from machine.tailc46b99.ts.net ([2a0d:3344:57f6::1031])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm524457655e9.10.2026.12.28.09.33.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:33:59 -0800 (PST)
From: Luka Panio <lukapanio@gmail.com>
To: andreas@kemnade.info,
	Lee Jones <lee@kernel.org>
Cc: Daniel Thompson <danielt@kernel.org>,
	Jingoo Han <jingoohan1@gmail.com>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Helge Deller <deller@gmx.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	junjie.cao@linux.dev,
	dri-devel@lists.freedesktop.org,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-fbdev@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 2/4] video: backlight: Add Awinic AW99703
Date: Mon, 28 Dec 2026 18:33:55 +0100
Message-ID: <20261228173355.56119-1-lukapanio@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216153239.4107a2ef@kemnade.info>
References: <20261202-bl-aw99703-upstr-v2-0-cc41570c0404@kemnade.info> <20261202-bl-aw99703-upstr-v2-2-cc41570c0404@kemnade.info> <179681574315.43862.5332645907446183833@kernel.org> <20261216153239.4107a2ef@kemnade.info>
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

On Wed, 16 Dec 2026 15:32:39 +0100, Andreas Kemnade wrote:
> hmm, it is defined in patch 1. I cannot reproduce it. Did something on your
> end mess up with the parallel submission of two drivers for the same chip?
>
> In general before doing anything else, do your review comments indicate that
> you are fine with having two separate drivers for AW99703/6? Looking at the
> diffstat for adding AW99703 support to the AW99706 deos not look like much
> similarity.

Some context for Lee, since the two series were never linked on this
thread: I posted a separate AW99703 driver in October [1], and Daniel
asked for it to be folded into aw99706 instead [2]. The result is v2 of
"backlight: aw99706: Add Awinic AW99703 support" [3], which Andreas
tested on the Kobo Clara 2e and gave his Tested-by for. Both series add
the same compatible and the same awinic,aw99703.yaml.

Andreas is right that the register maps indeed have little in common, which is
why most of the AW99703 part is per-chip data. What the two chips share
is the rest: probe, HWEN and supply handling, DT parsing, the brightness
write and the enable logic, and the fixes that go with them (the chip ID
read before HWEN, the initial state fix Andreas sent).

Lee, Daniel: please tell which way  you want it, and Andreas and I will settle on one series.

[1] https://lore.kernel.org/all/20261016162912.64581-1-lukapanio@gmail.com/
[2] https://lore.kernel.org/all/atX2Sf4GJNFYq2ZY@aspen.lan/
[3] https://lore.kernel.org/all/20261205005118.884885-1-lukapanio@gmail.com/

Thanks,
Luka
