Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617210;
	b=lPnd9y90I/yDLzo9dYfQAH/wvhR9RTdLtLtjvUJF9FG9UiApzWlvcf7I6bvImNfS4oXP
	 yB8xRfI8EVHEIdiXZiYtqTFe44m8ECZe/NJGIoyfnfLBS15KWFAiaBnqmuVmqkWF+X7oO
	 c0LUZb1qunEXkR66TlsDUMknqUa1g+IwQsgx2N1lDzJevWAIysay1v1y9ady44rVAgmDd
	 9powX3yjppp0QMKq+2Tn/x0dIP+kuoGFB7g+scAUozUGIMMOBtTBV9i34pQFFbjLY5nQt
	 NPPH99yeRf86OyHjF0iBajfSZ0iwwddvsL1wmMHRQ5u51ws7pdWqh3JDXPh1UsJrVZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617210;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=YRnH/7OCVfOX9EyA//AYyIXaf64OdfKUBZCs0Yemwm8=;
	b=OBODDt2ycXJ7BVT2Vzgk/UNiupLhZnRATcVYKSKUjJPTY7sZ615YSd0dbFm90iMSvczl
	 gVlH0DPm4rDncb0yDNT1iuBipyfcZ3ulFiku4Pj4S8hI7tdlbIs3pM8afa7m5Ev/wrhRO
	 NxpI7t5GjtqvynyRP0A0CH6BLF+3XkhekWXGMbayNJlrDTp2R2GTjRK4+TuYQMwzBZhkb
	 oBHCSxQX+vNnKxWMgs01e9mmdQ8/wiatkapRocbTdeKpr7N6GxR0MrDeLwKDLoG9IeNFN
	 3C8SyopgQR0UxtIeYCxw3gMiXDiD4y+fiyEfutNM1IOVQwUcyjqYBQYUm0YgTCfdAdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wicQLO7c;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E3E0606A336
	for <linux-fbdev@vger.kernel.org>; Mon,  7 Dec 2026 04:20:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E3E0606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wicQLO7c
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1a2761c69fbso226722c88.0
        for <linux-fbdev@vger.kernel.org>; Sun, 06 Dec 2026 20:20:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796617210; x=1797222010; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YRnH/7OCVfOX9EyA//AYyIXaf64OdfKUBZCs0Yemwm8=;
        b=wicQLO7cGO1HkRiiGx6f2YIGVYI9oG3du5JFb2yLfxlQhJa7rSRxty7lPqediBPlSE
         MTs279cnBHPytS2elVJkdNJP7EwtfYsFHO5zjhnaAxFw/AivtembTFnML4DqplQT1o/e
         Z8grF6xdxsvhqE7tI3fg9/KlNoILkHb61n6uJdq/SJ+UAPnUwbrt0mJMUxJYAZWAiegE
         h9vntqAjNx/WhneJ8XwPvM7xFviqVKc7l1Pbb4Kz9HtbrQCBd5rLgYjjYWjvvzXv/z70
         k6qPQiRiI1SL+sVIzNwVQiF0kchH3uAbzU1gDngzXYAEfSoEIalF9649lM/oqghuQ+5j
         885A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796617210; x=1797222010;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YRnH/7OCVfOX9EyA//AYyIXaf64OdfKUBZCs0Yemwm8=;
        b=lMwxakMUGj5l/7vJRZv9s11ITp68OYbws6Ep3NAZ4hqGaMznHURsH2mb27j0++aE4f
         +1n5rXhbD7VhPWCgxsASc5YhTskALDlQExmDaXX1fW12kCC5YQIsUbGymYr+Cd/+lu4b
         84h/IoQZpiOzqBrtiKlQkfDRAlpGBmgEIgC5tdL9vJqz6w+/rDX/5+ujrILIwfjUH75u
         g/LmJ2VN7JHZcoOHvZsBZbo56Vr61/1+2bJzxw205j7QUq/HK8LZT6QqnPBMVnsIBEvG
         6KusHdWR4kJDjiAxsqOQUHBVJeUxiNe+zOp45YLDvAaLBXWUtLN7b+x4fTwfV89JigJB
         sjWA==
X-Forwarded-Encrypted: i=1; AL+hErFmGHV38QU2/k62fIK+2IdXkzI2KJnAWI4EYhOZImsyT3yM5qbhmII8+oy/nLXlAGdBqrDwMsNccVqb2A==@vger.kernel.org
X-Gm-Message-State: APuU4Z9e+QOTQ/1YX1YaeAbIiiZBTgjZEHaAlJRN7vyVZZ8C2/9DfwBF
	ogOp7VgfeA4ym5inlwZ01Wj7ul/hO+qzzVuQjkxaUa9ySJucWTsWuMhg
X-Gm-Gg: AZFdTZc9ePNj8/3HnkGcf9An5oMusfojbkNazDTnLJrgX9Oh163JwD7SIRiW/KM+kI0
	eIJgJ81zQxA7KVw90jowC6PuWjTh1SH+CIEWXQ1V91gE4dBynQxoBiNEAaXnCdm/uLWOUBMUYIp
	PeYn2bnsz4zR0N8KkdPKdwbIxLAAdJJkyllWDrgi5uvQ77svDf+4RxGqlamECo0/C8hXa98HfEZ
	CGyn/YQJlLwT0qHBguZh+NQ7N9zDu4gGrQlUdsUrqJdYXXW88j4agQbSdlxjbOifRtPcoNmKb8U
	39nj3OXJXvOQEd113Z/wkbgA6lMHz0nuk3FXF/JIkvCZ3hsXd/1Vn1DlquGWysW/sbHQV9GGh1J
	6hcsq2rziHGPMHtSh9z0RqPM6YR+UKusXjDM68h7f4ir6/vkVj7IWuRO0kqTa1/xP6Rd5WTQ6sg
	wdett/pZ07iEaMovHFTHKBtBxsVZBA3mhScKmE+0nX3RVzXQTT3qvJmQyZLVPho9vVrkaeC4vRG
	yVsv5AWrZYDmSQZShXg1eZ0aFzr1bFAOT81TOKupMWyzIFH3EPswuAWUftWqU/9aHgJe0Jrv/t3
	v6GXsBzoEHzePHyaMwHTPY6YIEkVYfKYtk2JxZqFNlpFJ6zn6s48GKT1Xkvn/liJZnBqfscFJa1
	eNY9f2bfr0Roy9fKe9qnCbA7Rim43IQWMPb3w8MTYn2s3v4I=
X-Received: by 2002:a05:7022:ea8d:b0:1b5:b312:1a59 with SMTP id a92af1059eb24-1b5d7102095mr9725508c88.30.1796617209475;
        Sun, 06 Dec 2026 20:20:09 -0800 (PST)
Received: from carmenere ([2804:1b3:a942:433b:579a:3158:e545:ed2b])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6323d8esm35355556c88.0.2026.12.06.20.20.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:20:09 -0800 (PST)
Date: Mon, 7 Dec 2026 01:20:06 -0300
From: Ellian Costa <elliancarlos@gmail.com>
To: Antonio Arias <antonio.arias@gmail.com>
Cc: Sudip Mukherjee <sudipm.mukherjee@gmail.com>, 
	Teddy Wang <teddy.wang@siliconmotion.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	linux-fbdev@vger.kernel.org, linux-staging@lists.linux.dev
Subject: Re: [PATCH] staging: sm750fb: remove unused v_cursor field
Message-ID: <axYwBFxwKKtHABwJ@carmenere>
References: <20261206211226.40162-1-antonio.arias@gmail.com>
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
In-Reply-To: <20261206211226.40162-1-antonio.arias@gmail.com>

On Sun, Dec 06, 2026 at 09:11:59PM +0000, Antonio Arias wrote:
> Compile-tested only; no SM750 hardware available.
> 
> I am working on my first contribution, I appreciate any feedback, thanks!

I git grepped the whole tree for v_cursor before the patch and its only
occurrence was the declaration, so the field was never read or written.
This also matches a0410d5bd11b ("staging: sm750fb: remove unused struct
fields"), which removed similar fields from the same struct.

Reviewed-by: Ellian Costa <elliancarlos@gmail.com>
