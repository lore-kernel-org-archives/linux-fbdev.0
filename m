Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=63.250.43.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797768479;
	b=lhCbYa+nOEqNyiIJ9Idc5q4oU2+K0ATu7PGpqvQOokMUc86wBE+rvBsMnlBfLjvXy8cU
	 LgpTbtsBGAYgoxvBHn9EkMul7GvMmIqZfii3xvgSpiSgtfPlMJ0O9mwcu4/dPk7lVexKP
	 Y8OAcLxAXmBPKgrzKD09lKvEU0rfxeFa/EvtHXJgKESJXk34blZ2Qa3KfWx3MXmmKW7B2
	 +v1nnUCjPQe0mYKRH7nX79JIfdNXQLX2HRdi2qzDRtA7Z7fbZ66K/2vNPrsT9BRW+wnd2
	 O7G/C53Kj27PrV6sC2nhOtFjvyZ5+a6h6UilSiOXLHsvW8Wxf+ujYdwCpm4YDr7mLXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797768479;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=kQ/UwvmG3ecrJ2gDrx0PFTSRqDStG1p0ioiRfTQdYzE=;
	b=c+ChCF0rq+v/rBrHdl3isWyT5QtifI3PlNGGmF/Ke5BOTEonaYRfWr0MQyFNbQx8Oj+2
	 e9UlqCGLv8NBirORt1a3C48+L7jsJiMgjuVSTRW9ThO3G7skdrg72kJgUnbTxLHOaH9+D
	 ZEL39bjO2dCMMBZ597KaLPRQjt+L/GeeeBkWa0lPnSCa2HUszbi5ti1UJqp7k7xCMq8Bm
	 gOFfvrxWH+8ByJankaCZ02yHTfCpH32aYwfkhFXnBMArn3OTV6GFoAjJ8yEmZv8+nmrfa
	 cj262qM+lx9tgTGjAYpmoLAtTlYmbqsBZ5Gkahf0AVm6xMiWUcHjotD2bjatWahsY8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ilyasm.dev;
	spf=pass smtp.mailfrom=ilyasm.dev;
	dkim=pass header.d=ilyasm.dev header.i=@ilyasm.dev header.a=rsa-sha256 header.s=spacemail header.b=D854LAJu;
	arc=none smtp.remote-ip=63.250.43.81
Received: from out-2uec-a81.jellyfish.systems (out-2uec-a81.jellyfish.systems [63.250.43.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A66D606A31A
	for <linux-fbdev@vger.kernel.org>; Sun, 20 Dec 2026 12:07:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A66D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ilyasm.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ilyasm.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ilyasm.dev header.i=@ilyasm.dev header.a=rsa-sha256 header.s=spacemail header.b=D854LAJu
Received: from localhost.localdomain (unknown [178.226.34.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jsgBY5fKfz8sWQ;
	Sun, 20 Dec 2026 12:07:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ilyasm.dev;
	s=spacemail; t=1797768470;
	bh=kQ/UwvmG3ecrJ2gDrx0PFTSRqDStG1p0ioiRfTQdYzE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=D854LAJu26U8NUgrkw9B2BOiF0lTbzvgqA6xLpipmDDJ68ivfupOi5NuUFcD9MVcb
	 GoDdysmn8EkBd9uQkfsjsxJMl7Ilta1f51MQo7Xr90MHCQinvezE5OAMo0K4RsKvHI
	 1j6b2J+B/j1IEZ9utfAN2E2faSnOi7uAgk20hqTul/BR9145la96tz8bu2172iSaH/
	 zqREBXuHedjXXazzfDp5C/20uvSQrj6xomisXU/eflCiqlc108f77/J0gy0I2r8dXF
	 dflwxSMdP74kyXRV+6guTuxuP0/B1eIdWNsG3Lo/FqMIZClKi81EJMYDXaxnfUo1gL
	 WqgsCpygkGP7Q==
From: Ilyas Mallah <github@ilyasm.dev>
To: deller@gmx.de
Cc: linux-fbdev@vger.kernel.org,
	dri-devel@lists.freedesktop.org
Subject: Re: [PATCH 2/4] fbdev: pvr2fb: Parse boot options without copying them
Date: Sun, 20 Dec 2026 13:07:37 +0100
Message-ID: <20261220120737.10280-1-github@ilyasm.dev>
X-Mailer: git-send-email 2.46.0.windows.1
In-Reply-To: <5a5711ab-4aed-474b-9e97-7b3fa1de2682@gmx.de>
References: <5a5711ab-4aed-474b-9e97-7b3fa1de2682@gmx.de>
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

Hi Helge,

Thanks for the review.

On 12/20/26 Helge Deller wrote:
> @@ -1038,24 +1038,22 @@ static void pvr2fb_pci_exit(void)
>  static int __init pvr2fb_setup(char *options)
>  {
> +	const char *cable_arg = "";
> +	const char *output_arg = "";
>  	char *this_opt;
> -	char cable_arg[80];
> -	char output_arg[80];
> [...]
>  		} else if (!strncmp(this_opt, "cable:", 6)) {
> -			strcpy(cable_arg, this_opt + 6);
> +			cable_arg = this_opt + 6;
>
> why not strscpy() ?

The copies aren't needed. Both arguments are only read in the two
lookups at the end of pvr2fb_setup(), and this_opt points into the
options string, which outlives them.

Keeping the pointers removes the two stack buffers and the truncation
case a fixed-size copy has.

If you prefer to keep the buffers, I'll send a v2 using strscpy().

Ilyas
