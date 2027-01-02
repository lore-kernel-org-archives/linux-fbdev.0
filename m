Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798867115;
	b=wf9meUUKruJnhTKfmCSx5A9SJ7oWaVksjHp/ATxfnoZ2cKd4qbULHclvjNGjd2Hk1fcf
	 /LNmhpZpinlxe6YTEM/DOSDCIKv6bna/V+t5Nh+fx+XdFo+JSa8nwtkECXWMRl03OkCpK
	 2AjNU/Q6KqFxDDMivK+RM8p13swe2+7SRQDOYTtpdI0WMKg0GFerTOK1J51MqQ4pYvZ5R
	 XBJYoc3woDgOIossp8hKZl7e1agsAsQQvk1UHfohnkrL8pcYr2uFlFeVQ2CKAP5TsWV8Q
	 9v2fk9QZJGu8Wj76hsGfwQBTBPTxweHz/2zE0UJdN8x8L1hZyXPLi5yiBT85i7qJKpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798867115;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Eief2zh6oYtsCkznFMxilBj5Q3omOhtOfiOHN16mGGk=;
	b=RoVhnwhNb+kyO+gFniauKhxNixuWJdiYWC6o4DaGdN2S39kmeeUCNnHDceaE0+B0KTpx
	 1HmokN2JGHWGRvCf6IAbYFv/hzdP+99P7aRvVMSvY32QAR75V9b9KaP/240Y1Kcu6lGoK
	 tbzPwcUvhSVHkFw07m63nCsBXvOd5q6GotaDKc1aAD+D/hHnuhBMK3rQOx8xZTxgJH0TH
	 1BnuuGR/JK2ndDxL9HJ6p6ffw0CqqWSeClaZHBGuP9OzHqvuVe7ISBsQ7NxV7oWrjKwLS
	 yxN3yFB8euBpIUKEg+orZqq6jy4QWR1fAWszNnloBt302SbXr20QD2uQtv1WfzWrZDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TpF7IxUA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A85B606A31F;
	Sat,  2 Jan 2027 05:18:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TpF7IxUA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59F421F000CA;
	Sat,  2 Jan 2027 05:18:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798867115;
	bh=Eief2zh6oYtsCkznFMxilBj5Q3omOhtOfiOHN16mGGk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TpF7IxUAOcwRMTl9fD4DyX4F0xEmEYey8fP38K7aSNFbesNoz52ZBEZjAL0SB7jNv
	 YIrnCONH1bXkd+K8dKVIF/9dZRQqnLG+9he8kDwkiiQFoSfD4qnzUwqSqa4UIhodnX
	 X/TcFZG4GBmNoK7o2Ckx8AUBg/nwrgPvQ3OtviQxuNXSXMCduxdSI/dlHlo+4Ndmm6
	 wQYnSiYtfFAlhqKiT9TcE3QcgzOfk5e396ONcSrosJQmOicaSk0q0r36tjlx4T2BP3
	 31AXyMKWeOtUXoOkaoSj+JJJqhtJK9oBCY4dHW3dtRRglHiOJasUWrjBRm6ZvgwZ/o
	 7b+hFv5DaVqGw==
Date: Sat, 2 Jan 2027 06:18:29 +0100
From: Helge Deller <deller@kernel.org>
To: ardentsynapse@vinculumcloud.com
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>, Helge Deller <deller@gmx.de>,
	Andrew Morton <akpm@linux-foundation.org>,
	Antonino Daplas <adaplas@pol.net>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	linux-serial@vger.kernel.org, linux-fbdev@vger.kernel.org,
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] vt: don't draw cursor on a hidden console on font
 changes
Message-ID: <aziIpQXvSy-dWdmk@carbonx1>
References: <20270101-hidden-console-cursor-v1-0-d30c9bbfb709@vinculumcloud.com>
 <20270101-hidden-console-cursor-v1-1-d30c9bbfb709@vinculumcloud.com>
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
In-Reply-To: <20270101-hidden-console-cursor-v1-1-d30c9bbfb709@vinculumcloud.com>

* Tyler Ross via B4 Relay <devnull+ardentsynapse.vinculumcloud.com@kernel.org>:
> From: Tyler Ross <ardentsynapse@vinculumcloud.com>
> 
> Setting a font on a background console with KDFONTOP (KD_FONT_OP_SET)
> puts a stray character on the visible console. To reproduce: Place a
> cursor on tty3 on a letter, switch to tty1, and use the KDFONTOP ioctl
> on tty3. The alphanumeric symbol highlighted by the cursor will show
> itself on the visible tty1, at the cursor position of tty3. The
> character will be visible until redrawn.
> 
> This issue was introduced by commit 3c0ebc4c07ff ("vt: hide cursor prior
> to font changes to avoid out-of-bound reads"); that commit caused
> con_font_default() and con_font_set() to call hide_cursor() for any
> console. To hide the cursor, fbcon then draws the character beneath it.
> There's no check in fbcon_cursor() for whether the console is visible or
> not, causing the character to end up on the screen of another console.
> 
> Hide the cursor only if the console is visible. A console in the
> background has no cursor on the screen. Still clear its selection, as
> before.
> 
> Found this issue while having an LLM write a series of tests for
> console operations in QEMU, which compares the screen to a full redraw.
> 
> Fixes: 3c0ebc4c07ff ("vt: hide cursor prior to font changes to avoid out-of-bound reads")
> Cc: stable@vger.kernel.org
> Assisted-by: LLM
> Signed-off-by: Tyler Ross <ardentsynapse@vinculumcloud.com>
> ---
>  drivers/tty/vt/vt.c | 16 ++++++++++++++--
>  1 file changed, 14 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/tty/vt/vt.c b/drivers/tty/vt/vt.c
> index e949c8474137..a6add0514a5e 100644
> --- a/drivers/tty/vt/vt.c
> +++ b/drivers/tty/vt/vt.c
> @@ -5188,6 +5188,18 @@ static int con_font_get(struct vc_data *vc, struct console_font_op *op)
>  	return 0;
>  }
>  
> +/*
> + * Only hide the cursor for a currently visible console, otherwise
> + * a hidden console may draw a character to the visible console.
> + */
> +static void con_font_hide_cursor(struct vc_data *vc)
> +{
> +	if (con_is_visible(vc))
> +		hide_cursor(vc);
> +	else if (vc_is_sel(vc))
> +		clear_selection();
> +}
> +
>  static int con_font_set(struct vc_data *vc, const struct console_font_op *op)
>  {
>  	struct console_font font;
> @@ -5223,7 +5235,7 @@ static int con_font_set(struct vc_data *vc, const struct console_font_op *op)
>  		return -ENOSYS;
>  
>  	/* hide selection and cursor prior font changes */
> -	hide_cursor(vc);
> +	con_font_hide_cursor(vc);
>  
>  	return vc->vc_sw->con_font_set(vc, &font, vpitch, op->flags);
>  }
> @@ -5248,7 +5260,7 @@ static int con_font_default(struct vc_data *vc, struct console_font_op *op)
>  			return -ENOSYS;
>  
>  		/* hide selection and cursor prior font changes */
> -		hide_cursor(vc);
> +		con_font_hide_cursor(vc);
>  
>  		int ret = vc->vc_sw->con_font_default(vc, &font, s);
>  		if (ret)
> 

Instead of adding a new function, doesn't this patch has the same effect: ?

diff --git a/drivers/tty/vt/vt.c b/drivers/tty/vt/vt.c
index 58ccb27d7ea2..0094f8d31c3a 100644
--- a/drivers/tty/vt/vt.c
+++ b/drivers/tty/vt/vt.c
@@ -994,8 +994,10 @@ static void hide_cursor(struct vc_data *vc)
 	if (vc_is_sel(vc))
 		clear_selection();
 
-	vc->vc_sw->con_cursor(vc, false);
-	hide_softcursor(vc);
+	if (con_is_visible(vc)) {
+		vc->vc_sw->con_cursor(vc, false);
+		hide_softcursor(vc);
+	}
 }
 
 static void set_cursor(struct vc_data *vc)


Helge
