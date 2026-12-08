Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.75.33.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765635;
	b=4X/Kh5gYtYTz7920IBB3vTYWzH+l4WTMMEbw3qj84PPyTJ45iIC+waVCtGANbuFyImVp
	 BNqY/edzTY1MMbmAxoIgkcyVkDYpnh69G+3cmhC9/bBzNqhePK+Pv8wbmAgovJxkwtJEK
	 aAsMsKDe2My1JSYZa0Cst4FOAEpDOTplpOPWjWJ1VgtuIT4cQAKxJWpFFy20DxEeiq0ia
	 T+5UYoWKVsrbmuCCgR8wfsG1nU1AlzGBya6P/URWOpor5jh/4anPw/s6r1zJ+nyzB/seZ
	 nyDbf/4joimtZFKoultM9xEeWoC2nQ36aJYKPD2jAbYQ34KQ8A/HoRmqE2CbEQXZ8Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765635;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Spam-Level;
	bh=Q6SnLT3KNWAt+cGuD+IKYKeTdFXgyy2IVYZNX8Z0tQk=;
	b=mSnw7Eur0nIM+Ovn+9g5G9U2LO2vkwf2cDE0PDYDhcDEVD9wIaaRYZZOh+j9dTjTnVKm
	 vl0qIH5QOXZavKupQLDw0w8Qd1WDGt8jUa+FaY3NwLG/0KoGQ7enooykywYNyzaRwA3Lb
	 Wr7St5/A0mA0esJJCIR/L0ofupESqpM61+C3A7v2lMT4oD5L0re8VtrKC8X0LXxJulPLf
	 JVQY+gpRNEC+dzPdHW7cutLJHeLnd80GNOnmSEaVNZqkyeGhdXAWE8dp+RMYMNzwZb4mA
	 qhFilqvUrLxItZjAgUyVdZzrFzruQSt6bbgIZ5veZl0ls1hDtQ58G4n/bLOfVc4rwqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a1.net;
	spf=pass smtp.mailfrom=a1.net;
	dkim=pass header.d=a1.net header.i=@a1.net header.a=rsa-sha256 header.s=resmail1 header.b="OS/U8huO";
	arc=none smtp.remote-ip=80.75.33.5
Received: from smtpout05.a1.net (smtpout05.a1.net [80.75.33.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 942E1606A32F;
	Tue,  8 Dec 2026 21:33:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 942E1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=a1.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a1.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=a1.net header.i=@a1.net header.a=rsa-sha256 header.s=resmail1 header.b=OS/U8huO
Received: from [192.168.0.2] (unknown [100.70.237.21])
	by smtpout05.a1.net (Postfix) with ESMTPA id 4jkXK26VS3zGrqnn;
	Tue,  8 Dec 2026 22:33:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a1.net; s=resmail1;
	t=1796765623;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Q6SnLT3KNWAt+cGuD+IKYKeTdFXgyy2IVYZNX8Z0tQk=;
	b=OS/U8huOrSqYOKJiZVKG+rFnPeA9z7NZGjMfyTVN2IA/6kfT5VTL249whhtDahMbCSB+/I
	r9pnN0QBMX1hOUsDxRTC3zqpJUJB6u98TXE9uytdV13uUHRTCzCx3uOpBO5tzfFZHfvkBj
	duDVqN3b+iQOWMGvZYNp1unY6Reg/wT5jRj3jhWQcU4TdybaYp7El33XDa8+8IkfWsB34V
	euUOKm8JxEVJk1cxmJI4igAZJkhh7oJGArYZTlMSHNkuJRbcYgqu62xY1unmE3vBwNPOpO
	MKT1OydUuSvQ7kLvL/rx1lamSYoxjo7Oe+/VENvc3fgv9pndoNJm2sPzo+SqVKCv06Ba7Q
	prFfnPVrI5XshxDa16quAJmiGjAexVlXpa/xxCaMibYR54cE6PNGHx9524+1kpNz5k9WRC
	OgSPCJXDixAeCx7etTlfv09qFTxJ1T2RBikWj1aaP1NRWn+yTVgwTdgaigOqnSMoYyel8T
	rv2sAtje96rdVKzT14J9FoWhtWe0X5S6YAu0GjtRv4PjFtc0TkH4kee/OdUaSe3MnRzqU7
	vr55fXjwmc2bw8QUGIAs47hJaCE6ooiMlaV31xFjb1fAMMu4yPDJQK4nR2C8mUI3Iyildf
	pQ92CJgBX6War0kTR/gyZ0HXQg/il7G+PkFlPv1+daw3YMK6yoGU8=
Message-ID: <40ab03d8-ed22-4518-b9a7-c372c248d48b@a1.net>
Date: Tue, 8 Dec 2026 22:33:24 +0100
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 04/08] viafb: fix broken depth selection
To: Helge Deller <deller@gmx.de>, FlorianSchandinat@gmx.de,
 linux-kernel@vger.kernel.org, linux-fbdev@vger.kernel.org
References: <ee9fe3dd-623f-44ac-be13-4eebf811bf5a@a1.net>
 <79289c23-42cd-4e7f-bbca-fb514602d694@gmx.de>
Content-Language: en-US
From: Johann Klammer <klammerj@a1.net>
In-Reply-To: <79289c23-42cd-4e7f-bbca-fb514602d694@gmx.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Level: **

On 12/7/26 15:47, Helge Deller wrote:
> On 12/5/26 23:22, Johann Klammer wrote:
>> Motivation: get X/fbdev working
>> BUG: x.org's fbdev won't switch modes successfully,
>> due to a broken depth selection logic using fb_get_color_depth().
>> This replaces it with a saner one.
>>
>> Signed-off-by: Johann Klammer <klammerj@a1.net>
>> ---
>> diff '--color=auto' -uprN -x '*.o' -x '*.ko' -x '*.mod*' -x '*.a' -x '*.cmd' -x modules.order -x Module.symvers -x .tmp_versions linux-7.3.0-gentoo.orig/drivers/video/fbdev/via/viafbdev.c linux-7.3.0-gentoo.work/drivers/video/fbdev/via/viafbdev.c
>> --- linux-7.3.0-gentoo.orig/drivers/video/fbdev/via/viafbdev.c    2026-12-05 21:06:25.716339069 +0100
>> +++ linux-7.3.0-gentoo.work/drivers/video/fbdev/via/viafbdev.c    2026-12-05 21:23:05.684366305 +0100
>> @@ -182,10 +182,17 @@ static inline int get_var_refresh(struct
>>       return PICOS2KHZ(var->pixclock) * 1000 / (htotal * vtotal);
>>   }
>>   +static int viafb_pixbits(struct fb_var_screeninfo *var)
>> +{
>> +    return var->red.length +
>> +    var->green.length +
>> +    var->blue.length;
>> +}
>> +
>>   static int viafb_check_var(struct fb_var_screeninfo *var,
>>       struct fb_info *info)
>>   {
>> -    int depth, refresh;
>> +    int depth, refresh, pixfmt;
>>       struct viafb_par *ppar = info->par;
>>       u32 line;
>>   @@ -205,25 +212,31 @@ static int viafb_check_var(struct fb_var
>>           return -EINVAL;
>>       }
>>   -    depth = fb_get_color_depth(var, &info->fix);
>> -    if (!depth)
>> -        depth = var->bits_per_pixel;
>> +    depth = var->bits_per_pixel;
> 
> was fb_get_color_depth() really wrong? Why?
> 
> Below are more space cleanups needed.
> 
here's some of the artifacts left over from a debugging session.


these are all from an 
'X -query <host>'


the logfile
---------------------------------------------------------------------------------

[ 40915.094] 
X.Org X Server 1.21.1.24
X Protocol Version 11, Revision 0
[ 40915.134] Current Operating System: Linux fiona 7.3.0-gentooEDENsmall #39 PREEMPT Fri Dec  4 08:57:47 CET 2026 i686
[ 40915.134] Kernel command line: root=/dev/nfs longhaul.enable=1 video="viafb:viafb_bpp=8,viafb_mode=800x600,viafb_refresh=75" ip=dhcp rw BOOT_IMAGE=vmlinuz-7.3.0-gentooEDENsmall 
[ 40915.163]  
[ 40915.177] Current version of pixman: 0.46.4
[ 40915.204] 	Before reporting problems, check http://wiki.x.org
	to make sure that you have the latest version.
[ 40915.204] Markers: (--) probed, (**) from config file, (==) default setting,
	(++) from command line, (!!) notice, (II) informational,
	(WW) warning, (EE) error, (NI) not implemented, (??) unknown.
[ 40915.265] (++) Log file: "./Xorg-test.log", Time: Fri Dec  4 20:24:37 2026
[ 40915.286] (==) Using config file: "/etc/X11/xorg.conf"
[ 40915.300] (==) Using system config directory "/usr/share/X11/xorg.conf.d"
[ 40915.306] (==) ServerLayout "X.org Configured"
[ 40915.306] (**) |-->Screen "Screen0" (0)
[ 40915.307] (**) |   |-->Monitor "Monitor0"
[ 40915.311] (**) |   |-->Device "Card0"
[ 40915.312] (**) |-->Input Device "Mouse0"
[ 40915.312] (**) |-->Input Device "Keyboard0"
[ 40915.313] (**) Allowing byte-swapped clients
[ 40915.313] (==) Automatically adding devices
[ 40915.314] (==) Automatically enabling devices
[ 40915.314] (==) Automatically adding GPU devices
[ 40915.314] (==) Automatically binding GPU devices
[ 40915.315] (==) Max clients allowed: 256, resource mask: 0x1fffff
[ 40915.318] (WW) The directory "/usr/share/fonts/TTF" does not exist.
[ 40915.318] 	Entry deleted from font path.
[ 40915.319] (WW) The directory "/usr/share/fonts/OTF" does not exist.
[ 40915.319] 	Entry deleted from font path.
[ 40915.320] (WW) The directory "/usr/share/fonts/Type1" does not exist.
[ 40915.320] 	Entry deleted from font path.
[ 40915.321] (WW) `fonts.dir' not found (or not valid) in "/usr/share/fonts/100dpi".
[ 40915.322] 	Entry deleted from font path.
[ 40915.322] 	(Run 'mkfontdir' on "/usr/share/fonts/100dpi").
[ 40915.323] (WW) `fonts.dir' not found (or not valid) in "/usr/share/fonts/75dpi".
[ 40915.324] 	Entry deleted from font path.
[ 40915.324] 	(Run 'mkfontdir' on "/usr/share/fonts/75dpi").
[ 40915.325] (WW) The directory "/usr/share/fonts/TTF" does not exist.
[ 40915.325] 	Entry deleted from font path.
[ 40915.326] (WW) The directory "/usr/share/fonts/OTF" does not exist.
[ 40915.326] 	Entry deleted from font path.
[ 40915.327] (WW) The directory "/usr/share/fonts/Type1" does not exist.
[ 40915.327] 	Entry deleted from font path.
[ 40915.328] (WW) `fonts.dir' not found (or not valid) in "/usr/share/fonts/100dpi".
[ 40915.328] 	Entry deleted from font path.
[ 40915.328] 	(Run 'mkfontdir' on "/usr/share/fonts/100dpi").
[ 40915.329] (WW) `fonts.dir' not found (or not valid) in "/usr/share/fonts/75dpi".
[ 40915.329] 	Entry deleted from font path.
[ 40915.330] 	(Run 'mkfontdir' on "/usr/share/fonts/75dpi").
[ 40915.330] (**) FontPath set to:
	/usr/share/fonts/misc,
	/usr/share/fonts/misc
[ 40915.331] (**) ModulePath set to "/usr/lib/xorg/modules"
[ 40915.331] (WW) Hotplugging is on, devices using drivers 'kbd', 'mouse' or 'vmmouse' will be disabled.
[ 40915.331] (WW) Disabling Mouse0
[ 40915.332] (WW) Disabling Keyboard0
[ 40915.332] (II) Module ABI versions:
[ 40915.332] 	X.Org ANSI C Emulation: 0.4
[ 40915.333] 	X.Org Video Driver: 25.2
[ 40915.333] 	X.Org XInput driver : 24.4
[ 40915.334] 	X.Org Server Extension : 10.0
[ 40915.346] (--) using VT number 7

[ 40915.347] (II) systemd-logind: logind integration requires -keeptty and -keeptty was not provided, disabling logind integration
[ 40915.386] (--) PCI:*(1@0:0:0) 1106:3122:1106:3122 rev 3, Mem @ 0xe4000000/67108864, 0xe8000000/16777216, BIOS @ 0x????????/131072
[ 40915.387] (II) "glx" will be loaded. This was enabled by default and also specified in the config file.
[ 40915.388] (II) LoadModule: "glx"
[ 40915.396] (II) Loading /usr/lib/xorg/modules/extensions/libglx.so
[ 40915.428] (II) Module glx: vendor="X.Org Foundation"
[ 40915.428] 	compiled for 1.21.1.24, module version = 1.0.0
[ 40915.429] 	ABI class: X.Org Server Extension, version 10.0
[ 40915.430] (II) LoadModule: "fbdev"
[ 40915.433] (II) Loading /usr/lib/xorg/modules/drivers/fbdev_drv.so
[ 40915.436] (II) Module fbdev: vendor="X.Org Foundation"
[ 40915.437] 	compiled for 1.21.1.24, module version = 0.5.1
[ 40915.437] 	Module class: X.Org Video Driver
[ 40915.438] 	ABI class: X.Org Video Driver, version 25.2
[ 40915.438] (II) FBDEV: driver for framebuffer: fbdev
[ 40915.478] (II) Loading sub module "fbdevhw"
[ 40915.481] (II) LoadModule: "fbdevhw"
[ 40915.498] (II) Loading /usr/lib/xorg/modules/libfbdevhw.so
[ 40915.501] (II) Module fbdevhw: vendor="X.Org Foundation"
[ 40915.501] 	compiled for 1.21.1.24, module version = 0.0.2
[ 40915.502] 	ABI class: X.Org Video Driver, version 25.2
[ 40915.504] (**) FBDEV(0): claimed PCI slot 1@0:0:0
[ 40915.504] (II) FBDEV(0): using default device
[ 40915.507] (II) FBDEV(0): Console is 8bpp, defaulting to 32bpp
[ 40915.507] (==) FBDEV(0): Depth 24, (==) framebuffer bpp 32
[ 40915.508] (==) FBDEV(0): RGB weight 888
[ 40915.508] (==) FBDEV(0): Default visual is TrueColor
[ 40915.508] (==) FBDEV(0): Using gamma correction (1.0, 1.0, 1.0)
[ 40915.509] (II) FBDEV(0): hardware: Via (video memory: 65272kB)
[ 40915.509] (II) FBDEV(0): checking modes against framebuffer device...
[ 40915.510] (II) FBDEV(0): 	mode "1920x1080-current" test failed
[ 40915.510] (II) FBDEV(0): 	mode "1920x1080-current" not found
[ 40915.511] (II) FBDEV(0): checking modes against monitor...
[ 40915.511] (II) FBDEV(0): Virtual size is 800x600 (pitch 800)
[ 40915.512] (**) FBDEV(0):  Built-in mode "current": 49.5 MHz, 46.9 kHz, 75.0 Hz
[ 40915.512] (II) FBDEV(0): Modeline "current"x0.0   49.50  800 816 896 1056  600 601 604 625 +hsync +vsync -csync (46.9 kHz b)
[ 40915.512] (==) FBDEV(0): DPI set to (96, 96)
[ 40915.513] (II) Loading sub module "fb"
[ 40915.513] (II) LoadModule: "fb"
[ 40915.514] (II) Module "fb" already built-in
[ 40915.514] (**) FBDEV(0): using shadow framebuffer
[ 40915.515] (II) Loading sub module "shadow"
[ 40915.515] (II) LoadModule: "shadow"
[ 40915.523] (II) Loading /usr/lib/xorg/modules/libshadow.so
[ 40915.526] (II) Module shadow: vendor="X.Org Foundation"
[ 40915.526] 	compiled for 1.21.1.24, module version = 1.1.0
[ 40915.527] 	ABI class: X.Org ANSI C Emulation, version 0.4
[ 40915.533] (EE) FBDEV(0): FBIOPUT_VSCREENINFO succeeded but modified mode
[ 40915.533] (EE) FBDEV(0): mode initialization failed
[ 40915.534] (EE) 
Fatal server error:
[ 40915.537] (EE) AddScreen/ScreenInit failed for driver 0
[ 40915.545] (EE) 
[ 40915.554] (EE) 
Please consult the The X.Org Foundation support 
	 at http://wiki.x.org
 for help. 
[ 40915.561] (EE) Please also check the log file at "./Xorg-test.log" for additional information.
[ 40915.562] (EE) 
[ 40915.695] (EE) Server terminated with error (1). Closing log file.
---------------------------------------------------------------------------------

an strace of the process
---------------------------------------------------------------------------------

916   ioctl(9</dev/tty0<char 4:0>>, VT_OPENQRY, 0x717f44) = 0
916   ioctl(10</dev/tty7<char 4:7>>, VBG_IOCTL_VMMDEV_REQUEST_BIG or VT_GETSTATE, 0xbfa2abf6) = 0
916   ioctl(10</dev/tty7<char 4:7>>, VT_ACTIVATE, 0x7) = 0
916   ioctl(10</dev/tty7<char 4:7>>, VT_WAITACTIVE, 0x7) = 0
916   ioctl(10</dev/tty7<char 4:7>>, VT_GETMODE, 0xbfa2abfc) = 0
916   ioctl(10</dev/tty7<char 4:7>>, VT_SETMODE, 0xbfa2abfc) = 0
916   ioctl(10</dev/tty7<char 4:7>>, KDSETMODE, KD_GRAPHICS) = 0
916   ioctl(10</dev/tty7<char 4:7>>, TCGETS2, {c_iflag=ICRNL|IXON|IUTF8, c_oflag=NL0|CR0|TAB0|BS0|VT0|FF0|OPOST|ONLCR, c_cflag=B38400|CS8|CREAD|HUPCL, c_lflag=ISIG|ICANON|ECHO|ECHOE|ECHOK|IEXTEN|ECHOCTL|ECHOKE, c_line=N_TTY, c_cc=[[VINTR]=0x3, [VQUIT]=0x1c, [VERASE]=0x7f, [VKILL]=0x15, [VEOF]=0x4, [VTIME]=0, [VMIN]=0x1, [VSWTC]=0, [VSTART]=0x11, [VSTOP]=0x13, [VSUSP]=0x1a, [VEOL]=0, [VREPRINT]=0x12, [VDISCARD]=0xf, [VWERASE]=0x17, [VLNEXT]=0x16, [VEOL2]=0, [17]=0, [18]=0], c_ispeed=38400, c_ospeed=38400}) = 0
916   ioctl(10</dev/tty7<char 4:7>>, KDGKBMODE, [K_UNICODE]) = 0
916   ioctl(10</dev/tty7<char 4:7>>, KDSKBMODE, K_OFF) = 0
916   ioctl(10</dev/tty7<char 4:7>>, TCSETS2, {c_iflag=IGNBRK|IGNPAR, c_oflag=NL0|CR0|TAB0|BS0|VT0|FF0|, c_cflag=B9600|CS8|CREAD, c_lflag=, c_line=N_TTY, c_cc=[[VINTR]=0x3, [VQUIT]=0x1c, [VERASE]=0x7f, [VKILL]=0x15, [VEOF]=0x4, [VTIME]=0, [VMIN]=0x1, [VSWTC]=0, [VSTART]=0x11, [VSTOP]=0x13, [VSUSP]=0x1a, [VEOL]=0, [VREPRINT]=0x12, [VDISCARD]=0xf, [VWERASE]=0x17, [VLNEXT]=0x16, [VEOL2]=0, [17]=0, [18]=0], c_ispeed=9600, c_ospeed=9600}) = 0
916   ioctl(11</dev/fb0<char 29:0>>, FBIOGET_FSCREENINFO, 0xbfa2a9f8) = 0
916   ioctl(12</dev/fb0<char 29:0>>, FBIOGET_FSCREENINFO, 0xbfa2aa58) = 0
916   ioctl(12</dev/fb0<char 29:0>>, FBIOGET_FSCREENINFO, 0x207814c) = 0
916   ioctl(12</dev/fb0<char 29:0>>, FBIOGET_VSCREENINFO, 0x2078190) = 0
916   ioctl(12</dev/fb0<char 29:0>>, FBIOPUT_VSCREENINFO, 0xbfa2ab0c) = 0
916   ioctl(12</dev/fb0<char 29:0>>, FBIOGET_VSCREENINFO, 0x2078230) = 0
916   ioctl(12</dev/fb0<char 29:0>>, FBIOPUT_VSCREENINFO, 0xbfa2aadc) = 0
916   ioctl(12</dev/fb0<char 29:0>>, FBIOPUT_VSCREENINFO, 0x2078230) = 0
916   ioctl(10</dev/tty7<char 4:7>>, KDSETMODE, KD_TEXT) = 0
916   ioctl(10</dev/tty7<char 4:7>>, KDSKBMODE, K_UNICODE) = 0
916   ioctl(10</dev/tty7<char 4:7>>, TCSETS2, {c_iflag=ICRNL|IXON|IUTF8, c_oflag=NL0|CR0|TAB0|BS0|VT0|FF0|OPOST|ONLCR, c_cflag=B38400|CS8|CREAD|HUPCL, c_lflag=ISIG|ICANON|ECHO|ECHOE|ECHOK|IEXTEN|ECHOCTL|ECHOKE, c_line=N_TTY, c_cc=[[VINTR]=0x3, [VQUIT]=0x1c, [VERASE]=0x7f, [VKILL]=0x15, [VEOF]=0x4, [VTIME]=0, [VMIN]=0x1, [VSWTC]=0, [VSTART]=0x11, [VSTOP]=0x13, [VSUSP]=0x1a, [VEOL]=0, [VREPRINT]=0x12, [VDISCARD]=0xf, [VWERASE]=0x17, [VLNEXT]=0x16, [VEOL2]=0, [17]=0, [18]=0], c_ispeed=38400, c_ospeed=38400}) = 0
916   ioctl(10</dev/tty7<char 4:7>>, VT_GETMODE, 0xbfa2abd4) = 0
916   ioctl(10</dev/tty7<char 4:7>>, VT_SETMODE, 0xbfa2abd4) = 0
916   ioctl(10</dev/tty7<char 4:7>>, VBG_IOCTL_VMMDEV_REQUEST_BIG or VT_GETSTATE, 0xbfa2abce) = 0
916   ioctl(10</dev/tty7<char 4:7>>, VT_ACTIVATE, 0x1) = 0
916   ioctl(10</dev/tty7<char 4:7>>, VT_WAITACTIVE, 0x1) = 0
916   +++ exited with 1 +++
---------------------------------------------------------------------------------



some abridged/annotated gdb output:
---------------------------------------------------------------------------------
catch syscall ioctl
run

(gdb) p/x $ecx
$30 = 0x4601   (FBIOPUT_VSCREENINFO)
(gdb) p/x $edx
$31 = 0xbfffee8c
(gdb) x/40wx $edx
0xbfffee8c:     0x00000780      0x00000438      0x00000780      0x00000438
0xbfffee9c:     0x00000000      0x00000000      0x00000020      0x00000000   <--- 32bit requested
0xbfffeeac:     0x00000000      0x00000008      0x00000000      0x00000000
0xbfffeebc:     0x00000008      0x00000000      0x00000000      0x00000008
0xbfffeecc:     0x00000000      0x00000000      0x00000000      0x00000000
0xbfffeedc:     0x00000000      0x00000002      0x00000000      0x00000000
0xbfffeeec:     0x00000001      0x00001690      0x00000080      0x00000148   <--- left and right margins are swapped.   128, 328  fbset -i outputs 328 128
0xbfffeefc:     0x00000020      0x00000003      0x000000c8      0x00000005   
0xbfffef0c:     0x00000002      0x00000000      0x00000000      0x00000000
0xbfffef1c:     0x00000000      0x00000000      0x00000000      0x00000000

after the return
0xbfffee8c:     0x00000780      0x00000438      0x00000780      0x00000438
0xbfffee9c:     0x00000000      0x00000000      0x00000008      0x00000000      <--- 8 bit depth
0xbfffeeac:     0x00000000      0x00000008      0x00000000      0x00000000
0xbfffeebc:     0x00000008      0x00000000      0x00000000      0x00000008
0xbfffeecc:     0x00000000      0x00000000      0x00000000      0x00000000
0xbfffeedc:     0x00000000      0x00000002      0x00000000      0x00000000
0xbfffeeec:     0x00000001      0x00001690      0x00000148      0x00000080     <--- here they are corrected.
0xbfffeefc:     0x00000020      0x00000003      0x000000c8      0x00000005
0xbfffef0c:     0x00000002      0x00000000      0x00000000      0x00000000
0xbfffef1c:     0x00000000      0x00000000      0x00000000      0x00000000


4600 is FBIOGET_VSCREENINFO
Catchpoint 1 (call to syscall ioctl), 0xb7592640 in ioctl () from /usr/lib/libc.so.6
(gdb) p/x $ecx
$33 = 0x4600
(gdb) x/40wx $edx
0x6ec390:       0x00000000      0x00000000      0x00000000      0x00000000
0x6ec3a0:       0x00000000      0x00000000      0x00000000      0x00000000
0x6ec3b0:       0x00000000      0x00000000      0x00000000      0x00000000
0x6ec3c0:       0x00000000      0x00000000      0x00000000      0x00000000
0x6ec3d0:       0x00000000      0x00000000      0x00000000      0x00000000
0x6ec3e0:       0x00000000      0x00000000      0x00000000      0x00000000
0x6ec3f0:       0x00000000      0x00000000      0x00000000      0x00000000
0x6ec400:       0x00000000      0x00000000      0x00000000      0x00000000
0x6ec410:       0x00000000      0x00000000      0x00000000      0x00000000
0x6ec420:       0x00000000      0x00000000      0x00000000      0x00000000

(gdb) p/x $ecx
$34 = 0x4600
(gdb) x/40wx $edx
0x6ec390:       0x00000320      0x00000258      0x00000320      0x00000258
0x6ec3a0:       0x00000000      0x00000000      0x00000008      0x00000000
0x6ec3b0:       0x00000000      0x00000008      0x00000000      0x00000000
0x6ec3c0:       0x00000008      0x00000000      0x00000000      0x00000008
0x6ec3d0:       0x00000000      0x00000000      0x00000000      0x00000000
0x6ec3e0:       0x00000000      0x00000000      0x00000000      0x00000000
0x6ec3f0:       0x00000001      0x00004eea      0x000000a0      0x00000010
0x6ec400:       0x00000015      0x00000001      0x00000050      0x00000003
0x6ec410:       0x00000003      0x00000000      0x00000000      0x00000000
0x6ec420:       0x00000000      0x00000000      0x00000000      0x00000000

(gdb) p/x $ecx
$35 = 0x4601
(gdb) x/40wx $edx
0xbfffee5c:     0x00000320      0x00000258      0x00000320      0x00000258
0xbfffee6c:     0x00000000      0x00000000      0x00000020      0x00000000
0xbfffee7c:     0x00000000      0x00000008      0x00000000      0x00000000
0xbfffee8c:     0x00000008      0x00000000      0x00000000      0x00000008
0xbfffee9c:     0x00000000      0x00000000      0x00000000      0x00000000
0xbfffeeac:     0x00000000      0x00000000      0x00000000      0x00000000
0xbfffeebc:     0x00000001      0x00004eea      0x000000a0      0x00000010
0xbfffeecc:     0x00000015      0x00000001      0x00000050      0x00000003
0xbfffeedc:     0x00000003      0x00000000      0x00000000      0x00000000
0xbfffeeec:     0x00000000      0x00000000      0x00000000      0x00000000

(gdb) p/x $ecx
$36 = 0x4601
(gdb) x/40wx $edx
0xbfffee5c:     0x00000320      0x00000258      0x00000320      0x00000258
0xbfffee6c:     0x00000000      0x00000000      0x00000008      0x00000000
0xbfffee7c:     0x00000000      0x00000008      0x00000000      0x00000000
0xbfffee8c:     0x00000008      0x00000000      0x00000000      0x00000008
0xbfffee9c:     0x00000000      0x00000000      0x00000000      0x00000000
0xbfffeeac:     0x00000000      0x00000000      0x00000000      0x00000000
0xbfffeebc:     0x00000001      0x00004eea      0x000000a0      0x00000010
0xbfffeecc:     0x00000015      0x00000001      0x00000050      0x00000003
0xbfffeedc:     0x00000003      0x00000000      0x00000000      0x00000000
0xbfffeeec:     0x00000000      0x00000000      0x00000000      0x00000000
---------------------------------------------------------------------------------

