Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798478863;
	b=K7ZimIY0XrLHR6lWz3H0s95kcfE61tfS8l0RutTnlbk2Z5vpinsMvdwd943mICZNYOM0
	 J0ly4c70vMNKykNN4xun3UXHVBLn+YjPFatWagYYLg7DPajCCq96Lsw/mrFoW+9GtFxnC
	 HF8Auvy5ywRsdWDu0D7gN7xWhtCQDb25Ljtu98B0wdaPjMfAHzCCwc9mxHqgQBfLHdYU6
	 xNkzSUiC8UMLQT/XQoOhqXDGGG4aHJU6CEagiZqr1fVKv3EXZZhLVlX/Px8SgRJVAMKaR
	 jjVpblBNTB3R7iTMpu7OKZOC3R4KquOEynqOLXRWWMaRkCx0zA0xxRu+l0C3hCwvzcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798478863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xZ8svOEuymoyS48hm4YjhrAqhxbD+i3M21kyKUFvH1w=;
	b=s4B4blR38zS9fOmaMQ9CBXnOeqEUfHqibm5imliy0syTgzXxBSwck2DSA//rvSWpKMIE
	 0qbrmYenLwcaB8UB1JFBDIAsR6trvxSFGrSnh1/c7FFzQJK4EHK2QYMOIGYQUo0y4trfF
	 s+p9U8an1Ctdk/m6JJjKnYECemGa8bRz8CpbRuFHty/wW6icwGvWym50oozuxQzPj1n27
	 X5GMieRKCXUudJipQgLXgY4pAJ3YBTT4vbsp7VRdyrAnReT2IWhIfFI77husdXczE0opE
	 GoQ8Ew6I+jqZFwXssq/2aHSBZ8donWgjXvTt3osenLjvf2ZZgVxpGS1ChdHeWvWgZOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DOUyPorm;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3879606A682
	for <linux-fbdev@vger.kernel.org>; Mon, 28 Dec 2026 17:27:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3879606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DOUyPorm
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f1507310a7so1954698f8f.0
        for <linux-fbdev@vger.kernel.org>; Mon, 28 Dec 2026 09:27:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798478861; x=1799083661; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xZ8svOEuymoyS48hm4YjhrAqhxbD+i3M21kyKUFvH1w=;
        b=DOUyPormnkKWt9qWXzltfXY6sBgvX6q+AINFaejKROlcVOe7JtzvQjDixTVkWMNuT8
         D1XPJIT+wqZRsbZN9+67Us9s7/SrL2mAj3zSaXq/HjWn2iSW+3HrDidw1KGtMnBf3Lfv
         moi783XAy/xLWxbYw1+dbCpK5PCuE/htA4TDWR+K0Po/4e7RuudwOvsrSuvD5IMk80hd
         BmQDsEN4WQR17kzRFFy2M4drhceC5qTCj1hhfJBFZw887Zzo076wEI8dtuWVpfaGXr5e
         5N/zS2AQhR3nAjrJRzOuwM/91mUWpRpzU0p1pK0+bJN4fBD7cUKyQNlUolspb0kfHgeb
         IdWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798478861; x=1799083661;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xZ8svOEuymoyS48hm4YjhrAqhxbD+i3M21kyKUFvH1w=;
        b=kXeOCjtwewgrvnGXMhOpEpL2XwsSD0o9xUs03cbRonucSIQYMyS6PXIADowNjpV4qx
         yZ+qAFuzMIO3Lmg6GW5s3iVcqeE5VFK0UGklEQVG49MV75IGo5bc8GwIjv3vgAldtQSa
         CuaTZ8dc2GoO9+9vE+/FoMoqNQ3S+0hH1Jea/Je3xT++DD+ycu4e9CI467tQT8CNcaM+
         UIX8y/sJpMoh0uG99cBq23kskCn3pLcTg7lXiSw7PrDE461hR8OmIbs/z1a7sj/XI0hE
         jpY3WtevxnCTgINV20J+R0Dc0cdZpvNt1efLNCPsnDESD2tG33uZF8ukTHBsuL0c4ADI
         CRvw==
X-Forwarded-Encrypted: i=1; AL+hErF0acoQk3xUdJm8RWy5y04yhYlGVCvoNWdY7Qvm2sC/d2iqv6C21odsZJy/MC9b5LNYHJkHs/Mc1Fqsew==@vger.kernel.org
X-Gm-Message-State: AB4q+uGVkYsvEnSHDqhiFkTzJmhqm/YHxmqxdDOz1Ymmw5CERaXWMfQ3
	B3hOLG668XlZAs0rmOop9PD7idUzqHDzV/a+RM3LbYqTTHq8fdYM2R0a
X-Gm-Gg: AZFdTZdEINkyrld5UsFPE/q3J9smxTJx1EPMioYFv+4YdVsrlMJoDZhgRCxyY97u+v3
	2lI/6OB+UystpgX3/5IWODCRWzI8v388wZ8TEzxrFipggZJuq9IypiJ4pQbOVoDPhZx4gid6kIG
	I0EU0SMkuox+6gcXdTp4vSWA5BOTi9anmWzsag/OnOXP7yvXi1T1IeoHf0H/yBFx4qKGF5VDycl
	vp4XzKC405x6bA9CM7EgYZie+sgEHEMZyV58R503t384ZMuZVtvcmk8WREwIOQSDIFImQpWY5SW
	6uNTMIuq+Nn8c5k/peZyyhpFkOinaO+AZm4aCsiMWxqzeRggnY66plWVhD7l1REOKnCsi5ukQvu
	wfAhJNJQJsihiiuFmbmu0kQLSLpnn94+56T0Id7lAWaStCD4EjTpciBbEUBviBqvzmfOhhnB3nE
	BfsKSJxQQbemZRqNyU20We/5ItBOx8ukqnHcmLq8qR5LeDQjiNIxwn7foBwEO1f+9T0keV1keV9
	EsoRtiv07eBUdn/9T6qaMJQ6t+S4dwU+TCGz/9ATvQJUSETJNkXpuvQjKMF8Mb6gEBZYsXTGgkH
	jDU5jPiDIzptrH/NfKvs4pk+rhwYIQUPxBulxPzRfDNb/oCgkoJe6Jj7Di1618lDazgCiuAxgg0
	XBEIfU0aOZdEzerbupVbvhOacdRfv4AM8SxTX2WZpN/+wxTt8bKe1ATyak0KEXy/tKhBB2fBeCK
	7LZGw2m9RDiuIhFeXpzfJL0MuU
X-Received: by 2002:a05:6000:4702:b0:4e8:eba7:5058 with SMTP id ffacd0b85a97d-4eff7a218d2mr33838618f8f.9.1798478860669;
        Mon, 28 Dec 2026 09:27:40 -0800 (PST)
Received: from machine.tailc46b99.ts.net ([2a0d:3344:57f6::1031])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1392ffdd5sm39496686f8f.51.2026.12.28.09.27.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:27:40 -0800 (PST)
From: luka177 <lukapanio@gmail.com>
To: andreas@kemnade.info
Cc: lee@kernel.org,
	danielt@kernel.org,
	jingoohan1@gmail.com,
	pavel@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	deller@gmx.de,
	griffin@kroah.com,
	junjie.cao@linux.dev,
	mitltlatltl@gmail.com,
	dri-devel@lists.freedesktop.org,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-fbdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/6] backlight: aw99706: Add Awinic AW99703 support
Date: Mon, 28 Dec 2026 18:27:35 +0100
Message-ID: <20261228172735.55206-1-lukapanio@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207194548.065fdfaf@kemnade.info>
References: <20261205131601.37d78f97@kemnade.info> <20261207194548.065fdfaf@kemnade.info>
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

On Mon, 7 Dec 2026 19:45:48 +0100, Andreas Kemnade wrote:
> So the initial state problem is already part of the existing driver.
> I have sent a fix.
> PM extensions can wait for later.
>
> So this all is a
> Tested-by: Andreas Kemnade <andreas@kemnade.info>

Thanks a lot for testing on the Kobo, and for the fix.

Your fix is based on top of this series, so unless you or Lee prefer
otherwise I will carry it in v3, with your
authorship ofc. Then I can also read back the enable state at probe
in the same place, which sashiko pointed out is needed once HWEN is no
longer toggled low during probe.

Agreed on turning HWEN and the supply off while the backlight is off;
I will leave that for a follow-up once this is in.


Thanks,
Luka
