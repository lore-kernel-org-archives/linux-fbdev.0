Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796228405;
	b=aaovKZ2aDLXIL0xEpB0/T4UrNjtJir27Qu/9F5m/Llb1Gh0UVOrFvq4EqTYhAbJdRKoo
	 Jk0gi9oejsXcId4kmeIo6SXLBsZAa/NSTFOzBUYp6yXWeGVKzTxRfQvGjwaL7cAy8tgCq
	 TJp2NDpwkSqgLY+DYj0bthn1nPhLuHTUtl/1DhoyNik1n1ZMcMTRnbXY1dKAcNIgwVZ1O
	 tVL69Pk+XJjA0cf/S9WrOMJwJJ5Ue16EJfiict5Z5hTKokVVXZ9GlzI8BEZjkr3djK4Hi
	 hCeHhT/UWpCLHYF0eZLDGoeNtvpRux/w91ZkuTn5DuACzmY8Z7blMhz98T1jR7IoAmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=28KtaGP1IjRR8Rne2i6U0KZE2g5i4q/ny5CGVL88Mt8=;
	b=OvbdIGi17ZfjMBcYZMOg+hfopBrNtcC0YqdqoSSFEv7dXTn4X/uRS2MaUTozWqzk8QwE
	 jb0PKUiUeYWSNiLI3Sg7zp3QPWew6tGFzciIzw/ot4JyIWwguSestJTK9IFjq+LiC+Bmp
	 4sO3qbMTnYSpMA+AnyDKlvLp4//aLPef2swFcKWoYmBWFfhP8Ds3z5sbIDNVXAJwXMMSl
	 LZA6AVisvn1zbYDvgwqOo0YlTVZgbz99M6MbRPORKxcl6Ka7ek3wFZ+jNRnOy8TpVNOM/
	 7Kf6hsDIfmr2h2FyQO3Md7t9KjNo1w8ST6Wy7VMXYnztkrFZkGjnN+qAxDwrI1jk0iA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="POV9/Jgj";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 715B5606A323
	for <linux-fbdev@vger.kernel.org>; Wed,  2 Dec 2026 16:20:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 715B5606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=POV9/Jgj
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-833e671ee9fso11144638a34.0
        for <linux-fbdev@vger.kernel.org>; Wed, 02 Dec 2026 08:20:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796228404; cv=none;
        d=google.com; s=arc-20260327;
        b=hDwmzD/Jb/nlF5aVJ8/DiKYyCVLOQm8BxgsU7Qm7CrOXaOUyvKU5au9c2oE6iryZyR
         24Rh8FrtJ2fiV2k5wJSrfBBr40FBcBOKutCNUsOi9XMXURieHrq9v5+I19OQ7V25/5FK
         V70qZHDFgG77E5goGF4/+4YgnTuS8x2OVrsWqpacRpWhMS9vyUYQZkgR9zzkTbYj+1OL
         w2OVmtcOWQoLzgxErOS47geB1KFoO1p9QCio4R6LXRZuBsQqYCptVY8yyN5K3+TmfxGq
         BzLiXzACBkSTdFV1F2c22XTrr9Bw1fEIK5+Ni1jcxFJNfLNHNDVx7V9z6MT6QV0gxI5Y
         YE5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=28KtaGP1IjRR8Rne2i6U0KZE2g5i4q/ny5CGVL88Mt8=;
        fh=WziqbSWyLAdmsRb0GVTOtz2sJKE2jJrNibDEAyjb2Tc=;
        b=ZrqkqqbibJ/KgO4cOsWvL1rv/ZXwiTxJIv6/69Clkjlf+P9NGcjBdEb9Z10RUcL++Y
         f0I4IMYHsu2rPIxDCHEJtM+3AcGUkXX02/SPepNdHNe6Y/kUQwcsjnd87YONx3fY2JDO
         6qMnB54/CC+rGreb53pbG4pLTLrD0LI9cJUU6Thu5uIIGJ9JUWwa0Dsetw18r7gFUyHl
         57Ecp6/+Mu9jrNxUveBYG2XiWJQjk7dRshkyUARKaiUjhAY2hR3/0Crry3wfhM5JymwF
         hqlae2PaY8Ce/qj9wjIE39oKfaFTdfIcF/PLEezEudmsS6FZRIrt+myas06EvfphEC/j
         daEw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796228404; x=1796833204; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=28KtaGP1IjRR8Rne2i6U0KZE2g5i4q/ny5CGVL88Mt8=;
        b=POV9/Jgj7IMNI/O9l2pm2q9J1iTAZ8kTP3egy5J3xM9FsBSTkkiMPDeRsHOo0DXUT+
         74SgwhrsODWXTXScxNhYCd0rB1vqNuX6JWt16sLppe7dLzZiziMyjcG0AS26Zq4qrs7v
         9GagvKJKKp9CqLMbJxBlsE0uxj0QjQDjhrHmiQmwFpwck+EZbJK8BghQk+YtWOKexdVg
         XGRh1Si6Yj7zb/k4fZ6BwMEpnZ8Ne1OsvjJfJxGuAm9suLFIaiXEcmmZJ98yxRTwV0n1
         k8oNg2pCAGak1nWJXbZiISzg+uph9FQ0L/WYx3mB3AejgfeAVoUZPQJQ4wvB0rjzBMOb
         rbsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796228404; x=1796833204;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=28KtaGP1IjRR8Rne2i6U0KZE2g5i4q/ny5CGVL88Mt8=;
        b=kYt5Dw6yd3aH6UIsZ9llSqS2my5VOZ2e5NTYdrFu+3+iWC0xRp3aUCcaS6J5h0/iyN
         X96R0omGzjUYE2KdFpOzK7Tt1apVnOHdWaRQDKhRlb53A6h6C11NkKF57Olx5KXjjuaD
         ujjNy1kP2WeGUALjHc04n1l4FzcT+dlz7CTuqU9aW1yspAxq5uAdTm/4+eRf+Hoolyr9
         GWdP+z7uNzfE1HQV6C3wXTwQvRWcpIeM6LyCd24Ix14JE/nqsQP4xiUP6Cc9Z3q4IC3A
         PK5CHbdCUvhdE0EE175G65ehJcHRiDvaHZmVIGo/TT0dhDzEcdPI83zWXFUO3cVp+kJF
         E8aw==
X-Forwarded-Encrypted: i=1; AL+hErGH3Gci1Yg4kqCEJiIDBaWYwmlERLYATQHoFmkgFRA1HvEak0jTKZQa7BldZpY4OBhVV0l/UvKT+wHW/A==@vger.kernel.org
X-Gm-Message-State: APuU4Z+AqxGpXhp4dLc2KpDnGKcawWIudM2sJ3oFMjo35dvCWQ3VLloe
	7LFR+r83RR6nGySuR8BcuF6G93m1SCPy0p4nGxh/b1/GMaFQKciUGKbJd2xKfUmTECoY0hfADFf
	qAyteZEoKigX0knUz7spUCMhbldW7i3k=
X-Gm-Gg: AZFdTZfiR290tH8s0zsPhG6AzHhEvbV9G8ZYiUjndDzjOX1nuvAKmMxWlMdrDGv+2ee
	Di/Cb+mNizjqG9mgb6iNVbH6696pCbPH1ZJ4QCJAmUCEBgdZ3A98ul+PEOjfyBvFyVhfDiFlN7Z
	Y7ymrP6UzltEnDc8Rn9gAvJpWDMm9lp450ND6eNWyr/tffeovoU6OSIC38Hs5yxqS4d2IV4Dz1W
	g3R0oeRnC/cbz3As7SzwZUr/QCsjgQWNLsQPjwWwxsmzKH1RRHw/9ywzV9F6GwRqhspCUSgJM8Z
	tyU+l9e0WJuqZMyJSJI65oOnvuD/JzykYJU/qtqcFS2HbFxqX/zcsY/AVQVV6hI8CqgMJWdlYno
	GiohoAAnvKKYTWufvJ3kIBIhtEcL6fANsDCf6VQ==
X-Received: by 2002:a05:6830:6f0c:b0:863:acd7:a73b with SMTP id
 46e09a7af769-863acd7b22bmr13946420a34.22.1796228404384; Wed, 02 Dec 2026
 08:20:04 -0800 (PST)
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202145543.121935-1-himanshu.bakshi478@gmail.com>
 <axAzp_ANsU0bbCqv@stanley.mountain> <CAGLmz9L4JCvb5chc2kyO2ZWRHQARYRZc7AnyL_mUzHMiw83zyg@mail.gmail.com>
 <axA5HMGKTQ-xIi7z@stanley.mountain> <CAGLmz9+zqiY61xpuft93RzkH23r74U7-QGYjkzR-3ZKZyMGeag@mail.gmail.com>
 <2026120205-visa-storeroom-eb7e@gregkh>
In-Reply-To: <2026120205-visa-storeroom-eb7e@gregkh>
From: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
Date: Wed, 2 Dec 2026 21:49:53 +0530
X-Gm-Features: Aa3M54poZFuriNtmPJn2oSdE1JKii5a5GbCBjvA4DQtbMyXoNN5x8yNXOyg7EzQ
Message-ID: <CAGLmz9KbLABoJjQvTDvSW8MQqdGzXGHe8UUcjVMxnq8Twxhoog@mail.gmail.com>
Subject: Re: [PATCH v1] staging: sm750fb: add hardware-accelerated color
 imageblit support
To: Greg KH <gregkh@linuxfoundation.org>
Cc: Dan Carpenter <error27@gmail.com>, sudip.mukherjee@gmail.com, 
	teddy.wang@siliconmotion.com, linux-fbdev@vger.kernel.org, 
	linux-staging@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Greg,

Understood. I will hold off on adding new hardware functionality until
I have access to the actual hardware to test it.

Thank you for the guidance.

Thanks and Regards,
Himanshu Bakshi
