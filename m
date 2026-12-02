Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796225771;
	b=BmmUgFIQIx8fQd2xkoZa6LO90+P4q3U9ZDdYE9lhVkNvBRpvjE3ouMBEmqz8iYh6myx2
	 3NdPHXeFUklyZm4/S9AObtUiTkiJfGY6VXK6fXtuYWPA4V9ILpi50Rig/FGDe5HlzP+4C
	 fHWNqkCNPfvfiyJq0xdmDDh3zcHcmLfM5/883/J+56a3k5+hQLpM0NmqLkoHDBgHXfavr
	 +YOK0/9IRL2yrLKLogNzuKle/wg3bTPDStHkk9NGVKcRzbzMrJ7F/uZbORh/tmsLinWC2
	 gNv0ZqJMwQvuPeEaawSMk0n+KGG7330YPv1kFJwEIm+qM7NMof3A6b4WyNjiELNWUJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mF9ZNXXw5A6+ZrDfX9V2jbMGN+xZB+V2IY+MN7ZMCEk=;
	b=cm8NzP0itg24bDzKCmv7YVzg7o4Lgs9TLxhBc8CXqQe2t7jmarKTpvjZCrmrZgOmyGo1
	 G+Arf2mxMg93HWqF2CghCrlwFnDUPsk8YHEHYF+Fps149E4pzqLcucbSjw0qz2kbsWdFp
	 TtxXdBYjM85ORoN0Uv1gbvXJYBMvqzBfxP6wUYEj5VhMgw1pcE/6NW33ae5so6GoAxmOX
	 +HBufhtIvmqYZJ/OE1Mf6VwZP0hdT9UUjxCLkJ8RSmc57J01ba3BPQn2UkhV1YJqpyUjK
	 2s7sN4aByxLNRRqHrNHAia3RA9eFoxJL//TA84E6hpGwdrPq3+rQ/3w6vTDpPP81l2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ifLSyh+g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF82D606A691
	for <linux-fbdev@vger.kernel.org>; Wed,  2 Dec 2026 15:36:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF82D606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ifLSyh+g
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-86288992de5so9472153a34.1
        for <linux-fbdev@vger.kernel.org>; Wed, 02 Dec 2026 07:36:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796225770; cv=none;
        d=google.com; s=arc-20260327;
        b=EITLR/V9dfY/n691ManYoLa9eqbOSzmyzk1OQCqAzhN8Yw63jFfzrLLHQ3uMG3Oy1H
         fZWg1p8YWmM8ldWIFlENpaqCfK/09H9eHXLUuJF5HdXVkxRGL/lMTeUiyVtSu3CoSBWa
         Mt/1zn/Rs/d45GUNojqxDMDQlXf91jttBt3noGhGCh2YPCTfOBcDyq5zsXrPAhTWuFRL
         2tD35MaoSxNLzyON2r+cFRU1vCgUxVj36bZmHu77B+GqcenUvGmq6HSuFppP9DEyyZz4
         xob/SJ0BPNqFGIJJP9/d0hur/eXHMFjf/3mlDu2NT4ZXULvfDgRbbKRjdJNmiZ4ByJnQ
         yPAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mF9ZNXXw5A6+ZrDfX9V2jbMGN+xZB+V2IY+MN7ZMCEk=;
        fh=SnDhMJNAV+2zMQt8qaLmpdyU02O1YdiqYrwKlO2Bgd4=;
        b=VkLep+2FsMH2CuWAPv0QRBHWj9le1DxykLy1ideubFS0UuUxNFZT//2B1oEBglvKSH
         t7mY7qI5Xmi9dTXyXnh+EMHEfkOTQK4VUhciTgi298VY1Abfys7D52monqoUPv+9vShw
         k/AaytrdGWNDuoHtiJi1JkEBgL5P+y18wex2wLzZcRxxNZuX9+tGzfQwY5gVAYoRa4ZC
         YqR1gnws7fHBqy5VmiiZhUVLLVuNRmRHqFxYVuakwADh+vqQ4Kk6RN2R+jGrCJ6BWtJQ
         l2pxMEy7noLObxn7iKkMNlq54+XlFdk5PYP7L95S/oNNmUvkrJ8DEzPsjP5ZpoWXrX2w
         eWnw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796225770; x=1796830570; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mF9ZNXXw5A6+ZrDfX9V2jbMGN+xZB+V2IY+MN7ZMCEk=;
        b=ifLSyh+g8mRG6ZixceOX3sT+XY986KiXmCiFvmjn0xitOH4JkEa34S6uOczV6/CeyS
         8KrQRTOdCZX7uM0shBhwZCgrGttaBOyAm8wF7aJ5KjsJ3DhikY9XlqHZh1YBnbymn/ED
         Yq5HjT7s80RlEaNFsuF54xcIsG9XvmLxURF9Vd9QAYiP8jXBoL16rYdANu92YSpPZQt9
         Y/JFfRN2w7WFGp1vdYTdCL/c55r5ZRgC6qfV41TVW56M5RaCIsSOfbSIchrRMypDAgnG
         rhCVkI8lg0P5VbXRi6N++BfjW9ZqrsU/t9626G4QQjfZBNaqYGAT0Lfag27Qwgi2Ne6y
         7CYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796225770; x=1796830570;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mF9ZNXXw5A6+ZrDfX9V2jbMGN+xZB+V2IY+MN7ZMCEk=;
        b=mz1HabxKDB9ovL6ZShWDDa4adtFha5DZkCUctWmNntqpNUs2awLFT3Iy1wz74junmK
         ziMxA17CQqVzZyQnQ+7oHNnGJPC9MyF7KUEeyYBb0r2o3pkZ3Y16TRHMRT14h9JLIfJH
         1bV/zthczgpUjpqEin6YcftKxgHmjxqJfwBWCYn6UmeBaVDe3iDI92XKucIwvvZv69Qf
         1o9CoGFlX5AP02T+Ehs5O9QTb6J+BcuqdoPhEN/WqDrDWihvCHCLJlfcjgeNFSP05Njh
         6ZLi6vrrDBI3tmfCHfnU70sGRFhtcbMMfZ3Y+sOa2BWThaDOIEbNdjIZt2OMcgwkEIGU
         FPHA==
X-Forwarded-Encrypted: i=1; AL+hErHPQwU+JMFH/wRT9VNsrd93L63OBU8Zz9Kbn+fVut4Jps0QJjKDDmmZdAGZA4rU7nIJ1vZDFEqLaQNXwQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+N+449OMXmsD4oHnXqdD9BoszOm2tZd61yZDNqtnFuWh3wK8ub
	iO/XHJQDOTMJM0t+3aZxfqtvbjpqa00PPZVHxO69Ta94zWeo8Qbb/jlvVPstO/FxvpyK60MoPhN
	NwYNcrFMn1s/qX5FBdXxzGeMn1Oma0+k=
X-Gm-Gg: AZFdTZeK7Sk+p9o8YQ1G+tUGG8lMcFZWXJDZSIVQ0P4/L+feYnvzzhKc6F6GqyIqlpX
	44WH/RZ0iJnHWDdWT3lmvBQyf+gGKVqLt2tlx6bvbLUlSYECP9FaSB7+BiS/AbjFKhY4Tk5C/Iv
	0qSSbVx2ipGX8Gjf7iTx1j4dZIhSfyGbrO2MNGkgXe17a8tKdadm0FO6l+7k/YIPMlXBBt/sYPJ
	m+5NhsEWWi6uDErxpO/b2cwbH/XD73M9PwvOfbEy3JXUgOd/lrxjPdg3ahzJW1W3GnwmhmvLeDo
	BDFhDFeqC5hmgA6EWrQ6RKeJ7elvpx6Bck5cFHcdVzhuheN3jaEGjUCz/+atVpdSaBzi217tpZV
	5jQ4dx9R/GxvZgIz77m1PpUOMa5NOmUGTh7Cy/Q==
X-Received: by 2002:a05:6830:3491:b0:863:3892:70d3 with SMTP id
 46e09a7af769-86338927828mr25585775a34.14.1796225769965; Wed, 02 Dec 2026
 07:36:09 -0800 (PST)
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
 <axA5HMGKTQ-xIi7z@stanley.mountain>
In-Reply-To: <axA5HMGKTQ-xIi7z@stanley.mountain>
From: Himanshu Bakshi <himanshu.bakshi478@gmail.com>
Date: Wed, 2 Dec 2026 21:05:58 +0530
X-Gm-Features: Aa3M54pzHRoYsPCusTA33-EfMr8m-5pHO0Ler2LEjscE8vysUY4uORrmbwz4kOE
Message-ID: <CAGLmz9+zqiY61xpuft93RzkH23r74U7-QGYjkzR-3ZKZyMGeag@mail.gmail.com>
Subject: Re: [PATCH v1] staging: sm750fb: add hardware-accelerated color
 imageblit support
To: Dan Carpenter <error27@gmail.com>
Cc: sudip.mukherjee@gmail.com, teddy.wang@siliconmotion.com, 
	gregkh@linuxfoundation.org, linux-fbdev@vger.kernel.org, 
	linux-staging@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Dan,


On Wed, Dec 2, 2026 at 8:58=E2=80=AFPM Dan Carpenter <error27@gmail.com> wr=
ote:
> Great.  Have you tested this on real hardware?

No, I have not tested this on real hardware since I lack it. It is
compile tested only.
And the patch doesn't get flagged by checkpatch. Real hardware testing
is pending for this patch.

Thanks and Regards,
Himanshu Bakshi
