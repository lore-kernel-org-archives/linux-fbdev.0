Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798728308;
	b=AhHemq8vbTc4snBXHAxmYIXkojHRbo5GSdTW8mrdB8j9Eipc+Y1Di3f0UbIVXRJO6ojI
	 EZU5p0jXeDasbJOygtF22NQVVGE7y9qxW/VHr93hirXYxCp2984fPis1QdlSCJaBRdGgt
	 adazEHpiAZ82pSIDVS3B/VEOOYAlLL+TiHoom/2EyhFwRLW8pBPyd1nZWjosgntKjXc/g
	 OuCIz70rcS7P8kWOsqvEUWiEGmAJrbxGUilkcLL2/Bg2qnfLfl+s/gYuzx79D2eWRM2jE
	 1iMiKa/HZYFwe0kODW/SrlH4MsXihqswyVOWl7hnBM0PLOFKgL8qptfVfzjmnHCdNbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728308;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xfFie8iuAKOmiBTN9aRhsZ2smZ5bMfq2HYeNQ6LeleU=;
	b=WiSEieI8NMaeUtWbP14c1+CZ8riLnwE9AdGctheErvZHKrBNZchB3jRM2kv+R22ShiXY
	 R4xZgpRYrSyOFaFHDqUXexvqtKc75Eype5RH+CZPGwkhU6U2VGtOWWbW0gPwbJlfe/6f3
	 jv4d4vvF3i4mpTkg6oYRx/Q9v1Q9/11d6Bc9Y13SMqjmOXsuK7EXxskqpZxEkjVg1LkN2
	 dUGBSAok3qExlkA2meXt3qqcp589lyjPYnWDXG7cquNi31Ye+2kmQR2nOwULb8qRoT7Z2
	 x0A+wL55P/jbzP9MfI1AY4qQ0Tc+7nbjCMbToPLHfWQconHfLOT36RjE8pYPhhcezIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=ZPSyp+lz;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC671606A683;
	Thu, 31 Dec 2026 14:45:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC671606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=ZPSyp+lz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=xfFie8iuAKOmiBTN9aRhsZ2smZ5bMfq2HYeNQ6LeleU=; t=1798728307; x=1799937907; 
	b=ZPSyp+lzCUf/iYqJ/2wqTQFk7/bTwsW13qlPCP2OY2BX/guoSkfgSDOd18vrI3xUyPGzDnPv4x7
	mak+OnEADMeybvvwttsRKPgILsvKtvXKg3IPTIT5mqq86dRgkwT2n4v5vniyrY2tehow7KdWVHXSO
	wAradfqs47icucfBcIT608+Ozl144WEiBh4VbFE0Pj/j5/dexOx7CTfMf+a6cXaPnhfFIqzXhB1lq
	dkOtvZUEdb3lk7oNvyT+5LCEXsF6irM9YMSB0k4DdB4RzpiBYorl0+JYCEUHrP54MqMy9v996YThP
	lMjJ4DvZQpgOrYEecjp46RXg+J0NPkt+W5pA==;
Date: Thu, 31 Dec 2026 15:44:54 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: luka177 <lukapanio@gmail.com>
Cc: lee@kernel.org, danielt@kernel.org, jingoohan1@gmail.com,
 pavel@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 deller@gmx.de, griffin@kroah.com, junjie.cao@linux.dev,
 mitltlatltl@gmail.com, dri-devel@lists.freedesktop.org,
 linux-leds@vger.kernel.org, devicetree@vger.kernel.org,
 linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/6] backlight: aw99706: Add Awinic AW99703 support
Message-ID: <20261231154454.3e407530@kemnade.info>
In-Reply-To: <20261228172735.55206-1-lukapanio@gmail.com>
References: <20261205131601.37d78f97@kemnade.info>
	<20261207194548.065fdfaf@kemnade.info>
	<20261228172735.55206-1-lukapanio@gmail.com>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.49; aarch64-unknown-linux-gnu)
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 28 Dec 2026 18:27:35 +0100
luka177 <lukapanio@gmail.com> wrote:

> On Mon, 7 Dec 2026 19:45:48 +0100, Andreas Kemnade wrote:
> > So the initial state problem is already part of the existing driver.
> > I have sent a fix.
> > PM extensions can wait for later.
> >
> > So this all is a
> > Tested-by: Andreas Kemnade <andreas@kemnade.info>  
> 
> Thanks a lot for testing on the Kobo, and for the fix.
> 
> Your fix is based on top of this series, so unless you or Lee prefer
> otherwise I will carry it in v3, with your
> authorship ofc. 

Yes, do it.
I did not notice that dependency. In case Lee opts for a separate AW99703
driver, I will resend it. based on the original aw99706 driver.

Regards,
Andreas
