Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797076957;
	b=Og+toyqANC0tpkeVyWG8BWn1ZnCYETDJZ4tk1O1nFQEjBJt84x+uMsmtYmU02f5C8lwB
	 AEFNl9mL9enRN460Gqm7so+zvk9A+M3emzmRGnQ5qsiESS0D/s0NzTs7lpGaeVISUTS45
	 94N8KMP7X4b8dxe9K3twwxQ3e3rW0ee+Gi5B3bdwxMbepmYqoLzSwQKuX21RyT0KP/5zp
	 e6EWpU9tr80miVIHZHKSMnSiOIe60i3JSKybMAlxg9WqFu6Z09lUdAERqktN7rj3c7vSm
	 bxiCkiuQ/Z8bQu9WQWDYvgFeGtFShSOZX4Bi0JIbsiz6zUGC+4Cj28h8lk07fD8lxKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797076957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=YeKYZdNiwzb0wbO0CKQcOlQ5rp39/eRO4VhMeQQYFWA=;
	b=ltuy+9BAsMWEYjX0tXQRYzFGef3nJlvy795ZMsikrXwdi+YvbgAWk2qm+utNvjAYj1CZ
	 SvT9IbveavFYhK2TCjkSAPGOFU4oQFDRoyLzM7qelDMKcxhumK4EtVfeUyJ/qXxzS2QEz
	 Cyc30XvUdLTWWo4FNo4Anct1WX+U6BF8qNGcCl0Pg4ZTZXCGckMvu4RaDHSVom7KD+l5q
	 NUFakQIoqXOo8Oj3D6q8AtaVlxRsJYVPwXsYQF0cj/RwoeZxVbeGXfeEwmsrn30iMT/zz
	 Lb/j8wsKx7x74DEyHspw2UJ0ereF/rmZWwRltcoFDmS7KibS2XybeB1QFWAjKfYdKJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rwRdUZjp;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CECEB606A31D
	for <linux-fbdev@vger.kernel.org>; Sat, 12 Dec 2026 12:02:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CECEB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rwRdUZjp
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc2ca6bc6eso9015075e9.0
        for <linux-fbdev@vger.kernel.org>; Sat, 12 Dec 2026 04:02:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797076955; x=1797681755; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YeKYZdNiwzb0wbO0CKQcOlQ5rp39/eRO4VhMeQQYFWA=;
        b=rwRdUZjpbGFyYCN/MfGJ8BqZczhJrAIUDuyjOHVFVIjHM7WYR6r2w/ekYXvqng6fsc
         iDPS3g0imNQsQFpUgIFBrVs9lsPsQquFoVTIaUdO/qCnk5PquawVYuei+UMhpdE/yyv4
         2kRM4EBCrTWOOwI9fi9mxVu7JRblNHBZAzmmuZXjuh/zCIMP+NtklqKs6G3M6yM16/6j
         PriMUqQ576b5XiCp0H29RQnYnvtJD9p993gOx0kByd3RBcZv4BGklfeMJGCM7O2AQ/D3
         KlYZV7SNX3lnbjkfSlSN0fmW18DYo4LCXpXCJXlacFBk5Roh/eNvaXe+o7mCdjZjSzlC
         H6DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797076955; x=1797681755;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YeKYZdNiwzb0wbO0CKQcOlQ5rp39/eRO4VhMeQQYFWA=;
        b=r6bpJnB/XlkVv+DlYnt+J+1k2q1UWi5UBzoBrpX5YINH/UqlYWd9ADdW3M0MaEmP4v
         c/w1Vt+ZMsXPbvZelubmq+VncLW/hN8gAoKTVPopDC20RqdOHb3+i/cn3/BWnUWU6i/Y
         3DrQSgbcVhm31PadrRoFnHynjsbH+N3PGtI5ADUT4MapZykwlYmN2wb0bowRFiVE/m2Z
         WuHbzzvP7bPqJYDJcs/Qi/fzDpBO0jWfrq+iefDO5PE9cv2fIxgxuP7piNmMs548fFw4
         tYT2yNYsovYQpLPEP8Ynv9zh3+cTvC7E12Hdn28n80n0QAle2hRhY+6zGsHIFA0DBY4W
         sr4w==
X-Forwarded-Encrypted: i=1; AL+hErGaFMpPlnqCy3BiC/uHWJQX8yDp5JKYaQuR6PTJUPF51IM2MaMeFgSpp8y4zw7IdXMFVSjHqpqRxwSEEg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+CeveAkprds4/eK1CmMgXWz/TNUnUnz8/i7kC/TiJRu76rAYgg
	XmG5NmhvMUcZWStal+M/zfni/9bWJaVFvGkD6Kdt+0HKCpbs5OrxuIOJ
X-Gm-Gg: AZFdTZd8OKI2b5bupZ0NPrOvJpI8RPrzRAzqvF4CPe8vh2kQzoD3XH+E/YRBwFWG1dq
	vwaXC8cGSLzIsv8G/C1mmiCYXNEyFmjN49OO7SDES74ltbdcPIZdgdqB4gyie+BvPTFjtcnxRQC
	ASBpISjpl/54KHkf2OfNt/W8exskLTBvJ5xqEzVB7z4Nf4PR4v23uHXvpe5afTQhltNy8QkFXX6
	DIvBuqSZbkAj8G3xF81HfZJonfQetNguseTSAvYmqHGCJ9aqmmHUl/RmqoOI1dx/sJRYhMoKPa6
	5NThgUeCxyd6SsN3nnU0HS9+LI8dxqUedUCDzrtdI/7Dw/nrr3vzA8PMGtdAMabCqod7foTxJu+
	VLsGPI1nruiyRlRPEFXcOZkt2GNRPRyitLP/nnqTmETZeADoMeANdLxGyxSLjKx0fR4kOnWOdB1
	pDom6QXf+5x0EU4pS0rGNQRHh2PXdMJnoVZatRnC4JDCJn82Dg6UhzbnKNokr3ZLZ2uzXB2Vr/C
	xMYhGqqTJ02SoOfBJBb8rQDngotxqV0gQ7aQNFWtZGtwlLxS0FfzQC7QPsbeHVJvJhiBs4ppll2
	HeKDTyTTA+R2MmXAV8JnEOMVNNONM17QPuqG+bKJEGH5RRu8GnnaU+cqk1MweZ6TUm+dJJPonO5
	tvOQB9Ewh3j63uypBGECDDbguLQUxxKGgMlHPrCVWxcf8AAcxotdKHE6f8hw9DRkzvU2FDu6uP+
	+xeqJo5rVxrUdrmeI=
X-Received: by 2002:a05:600d:11a:b0:4bc:2595:1cb5 with SMTP id 5b1f17b1804b1-4bc31980624mr36933555e9.13.1797076955159;
        Sat, 12 Dec 2026 04:02:35 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b75afsm11269767f8f.53.2026.12.12.04.02.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:02:34 -0800 (PST)
Date: Sat, 12 Dec 2026 15:02:31 +0300
From: Dan Carpenter <error27@gmail.com>
To: Zongqi Liu <13343032355@163.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Andy Shevchenko <andy@kernel.org>, linux-staging@lists.linux.dev,
	linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] staging: fbtft: fix unaligned access in
 define_fbtft_write_reg
Message-ID: <ax031yRS_s7ieMPw@stanley.mountain>
References: <20261211164659.491269-1-13343032355@163.com>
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
In-Reply-To: <20261211164659.491269-1-13343032355@163.com>

On Sat, Dec 12, 2026 at 12:46:59AM +0800, Zongqi Liu wrote:
> When 'startbyte' is enabled, the buffer pointer is advanced by one byte
> (buf = par->buf + 1). For 16-bit data types (e.g., u16), this results in
> an unaligned memory access when dereferencing the pointer.
> 
> On architectures with strict alignment requirements (such as ARM),
> this causes an alignment fault and a kernel panic.
> 
> Use put_unaligned() to safely write the data regardless of the pointer's
> alignment. The pointer arithmetic itself is left unchanged.
> 
> Signed-off-by: Zongqi Liu <13343032355@163.com>
> ---
> Changes in v1:
>   - Use put_unaligned() instead of direct pointer dereference for
>     potentially unaligned addresses.

I'm so confused by this patch.  It doesn't do anything except break the
build.

regards,
dan carpenter

