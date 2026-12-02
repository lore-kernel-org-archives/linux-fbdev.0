Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796224220;
	b=AhXJ9iM6YQh3Ao/HAUZygoa4D9RUtpIJdbj02czjBobSDV7sqsnbFzxqQL3Y4j9exDd2
	 58NPqtDar7FyEqB31A53xfQgDyJBY73eFHQflRQYhDHNkyrPW3jzoQzbtsDl/S8CbQ7yd
	 4j35j+Fs9A98NV9gKsdfgiFtAegaXVsZTq0+GeRaIoZXixGQd6PCoS18FYRlfNomImZuj
	 NnuQuWRcNHIuz35Ls+GBN6D6+MnTUWLHPu0LsjssdM1BN7iiD2EV1f9Bug6SUQV4FkwyK
	 gnZuzUjHxPkJOFlhSxno23cvBn2gDa12/zdANJj9AcHhAdFZnzCfvTOSwwxvwKgEo+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=aKqqjgODRrDU4cCNOB15T6a4MCphiWzHer9gL1lHiOs=;
	b=TWwpvibP/vQA/Ogbd6rR/VZuBmEEqHeer2i3zZhxpK4dFzfJtPIPYHQ18yE6QnbrGPsb
	 gc7eDjyPksevUu1ErgIEHT2jQdbKeU9/m07a6Z2rwq+u9GpjJBk6TkGFh3wiuayhK3p+t
	 4RnKShGeTY2aNJEVo9XC/N+nQ7D0iokqOXvJxJh45WNrUpUnVQw4yIvQheLdQz8D2hIXV
	 sKDZZ7451Peik8urAWl9Uc3kqmPB6GkcVF8dSOPvPiTwp2w6xFk33NgFkTMoqBwJ2IRUK
	 985+d6vuaYyWx8xL8kFhmBSJoWuMfNrz0YaNN/8MlqR3L+lqA8Ur3Pn8pePA8hjXK8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SQgNmepA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64969606A33C
	for <linux-fbdev@vger.kernel.org>; Wed,  2 Dec 2026 15:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64969606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SQgNmepA
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-847ac7ccd85so7333012a34.3
        for <linux-fbdev@vger.kernel.org>; Wed, 02 Dec 2026 07:10:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796224219; cv=none;
        d=google.com; s=arc-20260327;
        b=gnF2BZPsf2/TPg3wrrUOjR17/xF0aXA6Yiz2NHsY4eCFpfdemxT/72QGI2wVHBh4RY
         XPPowNfL6TUI3lE7GiigRwEiDhuprVyq+WPZRgUl2sHnxtE9ZV43YS4iQ2aTXFbZorOT
         HM+WVSmfzO8y82IjIOJOsrTrvAQejbie4GAHHtbLJY4z0/xWfp9JEuokvFc/DKI4530Z
         Q8v0nbGINahF5EOespCuNIPPv0y0DmyHShELdS/wYGlDoElHMWO1A6pTmXVq60pQnpDa
         hLaN91PwSr8XJTs/0abPXk3N5FF1xAb1r7GzYd3HV1gBN1goZJ94Bm79w0i2RPhk3Si2
         jrew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=aKqqjgODRrDU4cCNOB15T6a4MCphiWzHer9gL1lHiOs=;
        fh=SbJqLx8sJ0wgLlhMVtswxUV2B7oZEE810Olh+PleNNw=;
        b=Wp5/uND277VoBHqH6P39Ft4oBNORBz4RXKwucB8SHznUSHD6a5dr2b3ddn/VZDtSHt
         /8izoMdHSLt9wuLxaqZubkePdAm6kS9oM1u4/pRXo1kxCOVOIjH2ao0u+VZ7uC6D+M7x
         54GMOwNVQ1rXPZMO2z/q2P/dzlrUhQWrqcPzM+Smj4/S9vdfk28DxfBIdfukpeLIRhOW
         a3KaSJcUuvA2Um7fQlEiPvPhscJhpNRK9ucufhgtWj+ihpwNVjyASlwv0WEl+lxHb4Q6
         Sjnh6yCdkgGSsyyXiZBx+Fg8Q5RttuFDcWFXAch71WIK0n/2gcSK0lhN16u+0TuEnXWe
         uwrw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796224219; x=1796829019; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aKqqjgODRrDU4cCNOB15T6a4MCphiWzHer9gL1lHiOs=;
        b=SQgNmepA5NslO9zmmn3BIPvgRbeJnJayfk6UCmsVt2pOjxUibf9JatyUbRB7hnCJl/
         cD2p195yYc76DB8ltu/+FdUwY8v7s7bXxM/8YDo8rqufFkBJYH6H0kP5pW0vma6lWl1D
         C746jL4yrURHz7WHmIwX/wO21t5xcLeSgWaqMQOGlUY/7nMvJvzGTgzRHg0MAgCnn3Dr
         d+wrP6caKeENFQvmuPCs5ApeVCemGHmoJGbVSPq99MVlwVxvRd+jWu/yzdmAUhugQKhk
         Si7IVI9nQ01bQ/M2jgUjccKW6qLMBkDxyKciK9d2Y/FL+ZZy5s5twoJTfH/u6IER8m2r
         Q1ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796224219; x=1796829019;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aKqqjgODRrDU4cCNOB15T6a4MCphiWzHer9gL1lHiOs=;
        b=J2+iBjkuIkK6tL9Pv9sHHJsss26HpIi6lF5I54w53DSPn9+ru2XvlZxQKalVlNicjZ
         F/IFh5rwXUu/4KH4YCtn+lQP8PKOx3lmbi2DIDtPTaeJ2A+AazXUm852lp3EDoqyNQ81
         ecXerirDLPdTBwJUsRQD8DLyCPaiiRwbVmSoweDySYnGSTQrnPLK6/kDCSKpVVLcJocq
         qD0MOtq665AwDhjQ8ooWLNJdmCuPyUgMZeMcMUN/JlSMctR8kroRVrxpnbdt/8lcwosI
         pplLenJwNa0VmNIXcTLeuAfMn8xw4vYrPZUrwAEEKgP7o3mwQJEpT98sWuihjHgobh/m
         dMDA==
X-Forwarded-Encrypted: i=1; AL+hErG8ecCxQrIgv0f5dxWdSJx8HOSRaK8y/ANBnAlh7tlmSwouUAUp/yaP3NZR0DQoppwzCxVRvzPZMBh2hQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+rwf4Xwo7uFO/drTAu+KMp0OI6MtCcNv88R5sdLOktxWN7/TTJ
	wbjNWOtZwXYuXe+XLk0i9zklLN9SJFDKvmw2JonsRIWi/zFwh7L7fOUT/mCuuoDpPPGkHlaDgmV
	vRzXeUEx+IHpjfrzRTcI/NNQQuZW0tgQ=
X-Gm-Gg: AZFdTZeH9OqnsS6UxkXfavbbeR1s8bdbusXBLdtNq79acx8oGG/yJMcRURZBi3WGC6Y
	ihVzMoxRJrk1v0i2uQINqoak5GkwXhqoUBRpCU8LLso1x5yu1ruhaC5yHeGhawOa0TXQ9CuSEqg
	gbRMeywQB4fRG6993botcfWv+JHn7CPcHO9fYlni5g2sCqY+HndRITMJCHN2Adoq07GqiITqGCH
	w21WGQ1Q1/cO1++7tOR6kbKPlnbt788qyNkrIX3NsObjgeg1dwJrSfMwN5gb6MgXEuLe7LMhr6l
	jkgBS1CkKBXV5zVdhRkrXgzagT1nz6SPUqroIPSiFEJewADa78mnaco9rOmAH8sPeufdvfJtf70
	7yUMwAoAnLz4YLN9jN3+1bQHlARd7VGmMINPzO34=
X-Received: by 2002:a05:6830:2705:b0:844:ec25:c7f2 with SMTP id
 46e09a7af769-863159323dfmr44442872a34.13.1796224219212; Wed, 02 Dec 2026
 07:10:19 -0800 (PST)
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202145543.121935-1-himanshu.bakshi478@gmail.com> <axAzp_ANsU0bbCqv@stanley.mountain>
In-Reply-To: <axAzp_ANsU0bbCqv@stanley.mountain>
From: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
Date: Wed, 2 Dec 2026 20:40:06 +0530
X-Gm-Features: Aa3M54rw-ZRGKJrOSwAEktZDuoC_zYGSAvGQ_rSTCAcQ0ISGFRQzrx_Y-oOhq_8
Message-ID: <CAGLmz9L4JCvb5chc2kyO2ZWRHQARYRZc7AnyL_mUzHMiw83zyg@mail.gmail.com>
Subject: Re: [PATCH v1] staging: sm750fb: add hardware-accelerated color
 imageblit support
To: Dan Carpenter <error27@gmail.com>
Cc: sudip.mukherjee@gmail.com, teddy.wang@siliconmotion.com, 
	gregkh@linuxfoundation.org, linux-fbdev@vger.kernel.org, 
	linux-staging@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Dan,

You are really mistaken. I developed this entire code all on my own.
For reference, I took inspiration from aty video driver and I studied
Sm750 SiliconMotion documentation.
If there is any way that will clarify that I did not take any help
from an LLM, please let me know.

Thanks and Regards,
Himanshu Bakshi

On Wed, Dec 2, 2026 at 8:35=E2=80=AFPM Dan Carpenter <error27@gmail.com> wr=
ote:
>
> On Wed, Dec 02, 2026 at 08:25:43PM +0530, himanshu bakshi wrote:
> > From: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
> >
> > Add a hardware-accelerated function for color imageblit and dispatch
> > imageblit operations to the monochrome or color implementation based
> > on the source image depth.
> >
> > Signed-off-by: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
> > ---
>
> This feels like an AI fix where the prompt is find a TODO and implement
> the code...  We're not accepting AI code in staging.
>
> regards,
> dan carpenter
>
