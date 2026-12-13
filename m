Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797192342;
	b=h10hnzz+aGMgxvqs2yZWo8r6gk2R4Jj0x/z0FArFP5YMkk9jlhhkDkp/xUbyOwkwnyQi
	 R2ruhLH9L7l2v8f57ej0rx2s1kXql1g//MrVRSfzcjLYPvg+t6jadKqk3azkQZxGMDSOB
	 KEORSYyFnfIbeeZuKkUiFNk5oLX0DBsSlM4pUCn/5nKllBPMbjXrwLVbWFL/scvpzKeVb
	 jtLSLgTtIT7xFZRfAUPmdYwYxIzx/00CvWqlLiDuVzcPQzBJ5hoCnnY21xofvZ0eI3HHz
	 DeHGjxEEKhpi9nMwLGGORms4sdGmQFCF9cP/CVqV6xpArr7FMcUjvxTyE3eAfS4P47w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797192342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=iXnTE+ysVLyJEoTQ/G70uihmvHTv2uLAsMk+vjyU7k8=;
	b=e6RsHvgBCm0YcA/hsLDaOBM5X351Y/f5aRzEdqakHZ+fpd6qCwqDX3wwDojl+wkXrDcV
	 v8rXNadf8MdAm1lKdRsc7g5E2ELOheLl/9smYIp82nSNWsFpCpyxWf6NeSvDXUte14Ufm
	 axIPloaVCbkGo4kDxpb9mpj5/9Cfx1+Atvlw5L4vb17nz4q8cb9+02MSRvBk4CAsqn9HP
	 fWVNrVmcV0vtYseDVqrjGFyGtfjElM0ntDhPcO/ctg4PPYaJqXWHc7IfNm7VejW4GLlx+
	 ej+mG/z4RhdKPwQU0mhWN7HwIhKeto3EfOdtq+YYmUBB2rsgEaCSMapk3yrJSrjwqtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HdUeW3yD;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46481606A31D
	for <linux-fbdev@vger.kernel.org>; Sun, 13 Dec 2026 20:05:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46481606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HdUeW3yD
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so1822518f8f.3
        for <linux-fbdev@vger.kernel.org>; Sun, 13 Dec 2026 12:05:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797192340; x=1797797140; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iXnTE+ysVLyJEoTQ/G70uihmvHTv2uLAsMk+vjyU7k8=;
        b=HdUeW3yDj1hFbA0rB07AI7tjn69FOH3aeL+J+2Rl14cqX3F2npTXP2sEWGJS0LMKco
         dH7w9mYEf+O9sQ9e/i6ieOc/WJ6Vrto/1gaK1Nh2xFvCLVbndxoiLQPSo7+srFv1DZmo
         llRCggBQv16/qIID8eY43PWMOgk23uuAoPExUNfI/0ERNYMEynT68xu4R2EuSCCS5s2j
         Dfd8Iyvv1DlQWZC44d44rJo62KkJybls2R51R1CkiPnBY8ykHX0e4i8ctQwIWsapvc6m
         gjMMdHHYKCZMIWajkHz68qze3MNLet7nlA0Dx6e37/tvmDTg2UO+TcSGl3ocoziqU3XE
         JHJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797192340; x=1797797140;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iXnTE+ysVLyJEoTQ/G70uihmvHTv2uLAsMk+vjyU7k8=;
        b=fFmH9Qx7zXPSJcOG34pWsnpTxCZys8Wo3z71j5spIUMQzkiKQhf5eKKq7arQL7AIOL
         DWMIQDK2WlMY9DE8cHM/q4LB11AYU/0r6HIpuoj1AWS+wWfICs0Qo2/5mWZNH1YTbPp/
         qZ8+4qNqAMXzNr8rls/ayFnpBxdxfEAdLSzrSe/siIgIY5ZNwQ4chRKx1HVDSdEBLg+M
         JF/YEHczs2k0qFrWZIg/5uW3uytHKBsMD4DoR5NEZ7dwERKfxwXxe80ISLzUcTabzX4R
         AJbX2GVptehqA9lp1MWa6WQ68Xsbzglo2KeOmhVdhw+DLXfc4DkMxjakHHMw0XVn8ZiU
         zzEQ==
X-Forwarded-Encrypted: i=1; AL+hErG2eXwjGBn1hlvWKQeTwOJtBENlASe5hgzFWBy1LztXKsDmP3YHwWSsvwy4P45533JM0RdxyJ9z/lyAGQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uG7Tv9yZH0qy3SvZIvN3cQTRkHmmuYnmaW/RivZX4Ktn4a9/Cas
	C+XiNgQnXHhXBtTja/hk9f0M+X1fJPAiS4pzoFaoL/iwoUTmyRGvschB
X-Gm-Gg: AZFdTZfCRDbfrCMfRNMuXbau0rqzBl/cwA82Oz7/yZBb6zbGMmcOIaP9l2CdR/5uglC
	w6OxpW7M0THyiPOzoY4s5kSCfz/UrpI/KRj4d9SIapc1u2qiP+Sv9jYiW/yZaRQLapKnykpxTm0
	f1RTJ20oq8tnFPEPpPLMBUVxPQEJYwHBe2uAAOxP/A8msZH1wOWXh8RjHbg7YjXqABfw/iunldm
	/sacIn3JK32DQzZEZ8heWCq+ewjY8pZIAwdpDxJyA7kyYbeYeTRiBUploE2DyQ2aD4RcZidz+//
	f9aOCNgk1+Aw/sZfhHZtv0jOcE921kt1ETjReznRjXPYVCNK8gXv+7io4qS7RA+XG4kZU54pG1d
	rMQskeY5Inb9i3KFp5YdqwS7QQ+XUdnOe2Pps7SKDNrViQB2mPb0vxyAy1uaUQaujmPXA+NQ7Ls
	v0/+bF53SLVd7Ykts0swPmIUOFmNANioZFCUEEmUe9qqhbCVazF2ruX5D410gRCndq3nwPS7VPm
	W9ch+Q4ReaTYVCYB9T8zeMlBgZoBs/bKYcjuOLGdij5rVtpRJgoK0uJTAlMhxIhT5y7s1EphFf5
	cPCvdXsH0d3XXYi+5YcvuT6Zn+YVZ8NTz/S/5I/Y3ZIK++hUHuq06HbgwlNRu/PalN2aBY1mQE2
	AS72BPHYXp9frXxggr+pIncqB25kAKgMeijtY4DsT3zGsZILzJy+njuYGFFx9HcF602ULf6JYdJ
	x7pp5C0dq/RpmVTA==
X-Received: by 2002:a05:6000:2210:b0:4a4:7328:21f1 with SMTP id ffacd0b85a97d-4e55a2125a8mr6438382f8f.24.1797192340467;
        Sun, 13 Dec 2026 12:05:40 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64a1518d3sm5884065f8f.8.2026.12.13.12.05.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 12:05:39 -0800 (PST)
Date: Sun, 13 Dec 2026 23:05:35 +0300
From: Dan Carpenter <error27@gmail.com>
To: himanshu bakshi <himanshu.bakshi478@gmail.com>
Cc: andy@kernel.org, gregkh@linuxfoundation.org, dennylin0707@gmail.com,
	cenzhang@linux.microsoft.com, dri-devel@lists.freedesktop.org,
	linux-fbdev@vger.kernel.org, linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: fbtft: remove macro trailing semicolon
Message-ID: <ax76jzT9b4hV8Dc9@stanley.mountain>
References: <20261206154859.87489-1-himanshu.bakshi478@gmail.com>
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261206154859.87489-1-himanshu.bakshi478@gmail.com>

On Sun, Dec 06, 2026 at 09:18:59PM +0530, himanshu bakshi wrote:
> @@ -363,9 +363,9 @@ static const struct spi_device_id spi_ids[] = {					\
>  };										\
>  MODULE_DEVICE_TABLE(spi, spi_ids);						\
>  										\
> -FBTFT_SPI_DRIVER(_name, _comp_vend "," _comp_dev, _display, spi_ids)		\
> +FBTFT_SPI_DRIVER(_name, _comp_vend "," _comp_dev, _display, spi_ids);		\

On this one, why did you add a ;?

Be a little bit patient with us.  Normally, wait two weeks before asking
for feedback.

regards,
dan carpenter

