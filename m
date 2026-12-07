Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654996;
	b=iNSoq2RG82ui+uGx6csYlhDTZWurMTIz3TIVOWltUl5DsCXeqHDwtTt3F1TVSs7B0fiB
	 Ms9dsbVOHDW43aV9vkBaK6wusYj0YnnGBnnOQ3gHa3vQtU+ZWrY/cDtKqCUDmNlU/9Ht/
	 cYsGJVaDT3mHP+ZkpDrq4kBzMIzv1kR4HSAGBa8eQKgAzss0yOQ+sps2r3VB+pmSJqGpg
	 dVGAVYNqUc9Zph+4nV6lrlqYJSf5T2ly8IXbg2vgV2+no2/kfTmyS5j0vFHDT9bq5+HrR
	 ADWzgGK5lEwD9aLCWq+A9CCtnsPAdzJ5Lzo7c8ZPII1SEhVv5kMHCFSlS4B4L03SnFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654996;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=OqNZ5IoFaD1bH0rYSMKTR2xnMLqhevhuaejAoGqu12U=;
	b=nq5dDy9HZncorwy6NgOqYl5sLWYIz1a0g4yWUwRqYFPmPALmjpV0mFEDMdx5BiYTeR5d
	 TywEYwGkMG3EZ9MjWwzsPfXS2i+QWylPCRYUZB2njvOR1DsWRIiT10Vg7wK8ihEjQ4CE6
	 ytwwwOmhgm6BHluvZHNUVALPbJJUjaU44sWLJLuRM+B4ZWI7BzH1f8PbRQibGB01sU5tX
	 OR5qA3xQ9v7x1llLrT2igmD4UAk/Ec5zcmRgfGh8kPsB2IiCk0MKMTRHILcSuuvLpfEqz
	 DOj7CoSlNbKVT0Sjo0XLskFSdA6BmKVzh/2IZd9seqsYwOOlDf8985tQDRGHxDQxVRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=cJ2Bmduj;
	arc=none smtp.remote-ip=212.227.15.15
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7DA2606A33D
	for <linux-fbdev@vger.kernel.org>; Mon,  7 Dec 2026 14:49:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7DA2606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=cJ2Bmduj
DKIM2-Signature:  i=1; m=1; t=1796654993;
 mf=PGRlbGxlckBnbXguZGU+;
 rt=PGxpbnV4LWZiZGV2QHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.de;
 s=s31663417:rsa-sha256:r926MF1v56CETKFF9fgHy/7O74dk
   PU++o8Lk+UMSkb04JQEvSuLJEmnecf76OKNiodDa4RRWc0HBpSSkXiPVpoX+zcD9jxK7JyDfzIK
   B+JW/oVM3sY+5Wp39rFyoOjYi0xm4cYjdnkBIHeCp2goVmGH0rnYkp0O5SyVny0X9tV4q9XsroB
   eCUw53S/C28ghtfRG8t2USuUbJ0llRQZkwDtyJR5fRgPuc3VnFzK+jlIoxfOfXUTgqve0WZgfaj
   KuZXkbYaUuJiT9wqpmjWXHAtQrKfnMb1KGhgrJMmb4SU1lxM96X0L7OH2lZg3rvI0GL1UXNGFd5
   8eEEsS1m0TG8xg==;
Message-Instance:  m=1;
 h=sha256:
   Pr1VXqLSj0KeXesjzQzJal5galJ9TtM/LfKIpTNTlnM=:
   qKxC7nBWe3RLrG40n6nvvtskuCgXface7QZJFbbY4qE=,
  sha512:
   FNCLnyoEjC9SMZUn3xki8pefiVTnC4iEVWd7yb+KG6apz82gK555Y4MvonxP1lWnaDFOPhBJNEYTFDkw1QRQbA==:
   b+3DmxbqgWfA4tl5G/WkXo6q/TyZHqx3OshXGNn7JAe/0k+saPs+NkJxPcWCHFfTKsBla7JQ3Gf0fiXGEP/+sw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796654993; x=1797259793; i=deller@gmx.de;
	bh=OqNZ5IoFaD1bH0rYSMKTR2xnMLqhevhuaejAoGqu12U=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=cJ2BmdujZ5DCP7PUE413ogtJNXZ1j7B1yA2Iiw1h6DW9f6EmVS48m/Irgwe6HEcX
	 Z4AVi/Zeamnz6J8aPdjThLkXY2LSWVOtE+LLIfXLTSjLV9AuCJL3I8y2+JmFCptjm
	 y5NKRiH/r5kVsFEeWDlj5EKGLKXQL9lgLLslVV37gXdNPnA9W92b3iKiq1L0z6+fT
	 /uzt4P2ZwQf1I1S1EI8GarVd1Nt3TcbOrT3qaXiupHilqt2/bMMv9x+1eMR6hbVY1
	 34zSoF+8cIPMDBwU7JJEUyNbmjheLN2+DUeSNlXtFACsZ0u7D2BUtjjiKyska/bRu
	 1iu//GyQtplspQp2Tw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1ML9yS-1xrYgs44gc-00Ueci; Mon, 07
 Dec 2026 15:49:53 +0100
Message-ID: <75376d24-be9f-4c70-89f0-0c276f5fcd1e@gmx.de>
Date: Mon, 7 Dec 2026 15:49:51 +0100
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
Subject: Re: [PATCH 05/08] viafb: fix cursor position and size
To: Johann Klammer <klammerj@a1.net>, FlorianSchandinat@gmx.de,
 linux-kernel@vger.kernel.org, linux-fbdev@vger.kernel.org
References: <25960a54-d148-4061-8ca7-1a70a2252fd2@a1.net>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <25960a54-d148-4061-8ca7-1a70a2252fd2@a1.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:3To+4pN0g6lfv3J+bOPMHWTE1OaNMjtFhuDHYsDfuQ4fwnaBbhr
 fmWgZ/pIdebU4cahKcYWxe95lce3syvpzwlEeRhgutpNO+gXP+e+/QW5DUiyaz+sP1eRcyk
 NClrQYF6V4fLQckhnrcb3z6hmQdMGatAOMQST2EsGbdmQZ17iJpgJ5QnXqWvMMi3Ytj2nJJ
 /eh+p2PTWJ1h1gXivLYMQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:dmemUIyw1UY=;frrcA5423UmOKeo4G+qVuLm0u1Q
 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
 kB1ue5UrKvwg=

On 12/5/26 23:23, Johann Klammer wrote:
> Motivation: get those low-res modes working.
> the hardware cursor is ignorant of doublescan.
> y coordinate and cursor height has to be doubled, so it displays correct=
ly.
>=20
> From: [GPT-6]
> Signed-off-by: Johann Klammer <klammerj@a1.net>

same comments as before...

> ---
> diff '--color=3Dauto' -uprN -x '*.o' -x '*.ko' -x '*.mod*' -x '*.a' -x '=
*.cmd' -x modules.order -x Module.symvers -x .tmp_versions linux-7.3.0-gen=
too.orig/drivers/video/fbdev/via/viafbdev.c linux-7.3.0-gentoo.work/driver=
s/video/fbdev/via/viafbdev.c
> --- linux-7.3.0-gentoo.orig/drivers/video/fbdev/via/viafbdev.c	2026-12-0=
5 21:25:49.332370762 +0100
> +++ linux-7.3.0-gentoo.work/drivers/video/fbdev/via/viafbdev.c	2026-12-0=
5 21:29:38.968377017 +0100
> @@ -774,7 +774,7 @@ static int viafb_cursor(struct fb_info *
>   	void __iomem *engine =3D viapar->shared->vdev->engine_mmio;
>   	u32 temp, xx, yy, bg_color =3D 0, fg_color =3D 0,
>   		chip_name =3D viapar->shared->chip_info.gfx_chip_name;
> -	int i, j =3D 0, cur_size =3D 64;
> +	int i, cur_size =3D 64;
>  =20
>   	if (info->flags & FBINFO_HWACCEL_DISABLED || info !=3D viafbinfo)
>   		return -ENODEV;
> @@ -793,6 +793,8 @@ static int viafb_cursor(struct fb_info *
>  =20
>   	if (cursor->set & FB_CUR_SETPOS) {
>   		yy =3D cursor->image.dy - info->var.yoffset;
> +		if(info->var.vmode & FB_VMODE_DOUBLE)
> +			yy *=3D 2;
>   		xx =3D cursor->image.dx - info->var.xoffset;
>   		temp =3D yy & 0xFFFF;
>   		temp |=3D (xx << 16);
> @@ -890,19 +892,46 @@ static int viafb_cursor(struct fb_info *
>   			break;
>   		}
>  =20
> -		if (cur_size =3D=3D 32) {
> -			for (i =3D 0; i < size; i++) {
> -				cr_data->bak[j] =3D (u32) cr_data->data[i];
> -				cr_data->bak[j + 1] =3D ~cr_data->bak[j];
> -				j +=3D 2;
> -			}
> -		} else {
> -			for (i =3D 0; i < size; i++) {
> -				cr_data->bak[j] =3D (u32) cr_data->data[i];
> -				cr_data->bak[j + 1] =3D 0x0;
> -				cr_data->bak[j + 2] =3D ~cr_data->bak[j];
> -				cr_data->bak[j + 3] =3D ~cr_data->bak[j + 1];
> -				j +=3D 4;

The lines below are getting too long.
Please check if the following "{" can be dropped, e.g.
by moving stride, dbl and row,col,dst definitions up to the function
beginning.
Then use checkpatch to verify if it complains.

> +		{
> +			int stride =3D (cursor->image.width + 7) >> 3;
> +			int dbl =3D (info->var.vmode & FB_VMODE_DOUBLE) &&
> +				(cursor->image.height <=3D 32);
> +			int row, col, dst =3D 0;
> +
> +			if (cur_size =3D=3D 32) {
> +				for (row =3D 0; row < cursor->image.height; row++) {
> +					u32 row_bits =3D 0;
> +					for (col =3D 0; col < stride; col++)
> +						row_bits |=3D (u32)cr_data->data[row * stride + col] << (col * 8)=
;
> +					cr_data->bak[dst] =3D row_bits;
> +					cr_data->bak[dst + 1] =3D ~row_bits;
> +					dst +=3D 2;
> +					if (dbl) {
> +						cr_data->bak[dst] =3D row_bits;
> +						cr_data->bak[dst + 1] =3D ~row_bits;
> +						dst +=3D 2;
> +					}
> +				}
> +			} else {
> +				for (row =3D 0; row < cursor->image.height; row++) {
> +					u32 row_lo =3D 0, row_hi =3D 0;
> +					for (col =3D 0; col < stride && col < 4; col++)
> +						row_lo |=3D (u32)cr_data->data[row * stride + col] << (col * 8);
> +					for (col =3D 4; col < stride && col < 8; col++)
> +						row_hi |=3D (u32)cr_data->data[row * stride + col] << ((col - 4) =
* 8);
> +					cr_data->bak[dst] =3D row_lo;
> +					cr_data->bak[dst + 1] =3D row_hi;
> +					cr_data->bak[dst + 2] =3D ~row_lo;
> +					cr_data->bak[dst + 3] =3D ~row_hi;
> +					dst +=3D 4;
> +					if (dbl) {
> +						cr_data->bak[dst] =3D row_lo;
> +						cr_data->bak[dst + 1] =3D row_hi;
> +						cr_data->bak[dst + 2] =3D ~row_lo;
> +						cr_data->bak[dst + 3] =3D ~row_hi;
> +						dst +=3D 4;
> +					}
> +				}
>   			}
>   		}
>  =20

