Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502162;
	b=smzqBQJ3eS9pZvJiCv1yDdvB2b5Jzp+c182nQg1jHjP5ukmKrEgx9CHtowjY+ZFzDQcR
	 l2tChd4h6wFVCokhsBE8iTZlapyz89KM9uuAooA1wzKGf1BI+pFW9a2hJcQo3sYv6vj+z
	 QZrR/sCHmyho87qCMsXFfGyw77MDTd7IGAANFeIsRt6Sl76WWs5BxwYJUxAWn6cmQe5DB
	 2IqUyqoqefj2ySEkLpcsul+zLehfMI0n6OdYYNReVPElgWVePfJQFBTBKtiwhMbo9rYpz
	 Tq0TBGJjNZhq3Z0msvlgN/DY46+VEmWni5F+LgczIAe435EOyGeLzE+Y6818Z98Mogw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502162;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PAZG6GIxOz0jPuC4jtoCaFcPu4e23c/gW0ukXUJZkiw=;
	b=fQqOEx1aElziv19eIKU+xOWeXMcmuhBhsU/tBpAuCOFuoMdCvwi7XPZ1HB3KMqEOJd+x
	 ezrTA1zy/HlKPXson5bxoNvmEcdlaJuOEygYQaU4ewYyTSbVsB5O2C6dEWSBLkT3JU8sa
	 yUas8WMeituDccD/MOkalB9DV9Z6vFic+4x7Mg7iKsuut+4GB4ACMoRWQ/oh1I8o8AL95
	 78meEJiwydwGHls8c3aKHVdeXVfPpnkQO1ARPTVnRuS5rrXPgSmdJRTIBw9AQ55Wy9+tg
	 +9gO0OGZQ2vvifUwcjhqMt6oCdjykQOcojWUirhz+JekruYfMvBUNkaWan2adG7QH/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UuxaqA1A;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eF+EbDsA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89835606A698
	for <linux-fbdev@vger.kernel.org>; Thu, 17 Dec 2026 10:09:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89835606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UuxaqA1A;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eF+EbDsA
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7bmfZ1859717
	for <linux-fbdev@vger.kernel.org>; Thu, 17 Dec 2026 10:09:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PAZG6GIxOz0jPuC4jtoCaFcPu4e23c/gW0ukXUJZkiw=; b=UuxaqA1AvvtNsJ/0
	93A0UTKAlvc2iimyY+iztnNzMqTIddVkzZcUhf9s7teOm1KD8HD/p+YQS7Q7Djqt
	8hgtxVNvNv6cp6zNTaFQssrhYAfFnYkIU71IArMW1VY3TNsK0NFrRYYiWa64PR9s
	Na/9lee1mwZqbXnKZEZ5MRpNraQSjjpuTWp7Zu0m7pA1whqDhHEYxtDI98kHSQ++
	3bYQUS4HYevya2AHrmA1ERGK3ENMIY0zYolOPUfIFWcu/pV30dOHQbz2MOoBul6y
	jFwXYw0NgOASvlmDgzW1eSfkTjkXGK95tfIf8C/bbV8N1kwBVRsO51nNHCJbhYP/
	X86+rw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51cj3xy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-fbdev@vger.kernel.org>; Thu, 17 Dec 2026 10:09:21 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-949b0d322fbso94501785a.3
        for <linux-fbdev@vger.kernel.org>; Thu, 17 Dec 2026 02:09:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797502161; x=1798106961; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PAZG6GIxOz0jPuC4jtoCaFcPu4e23c/gW0ukXUJZkiw=;
        b=eF+EbDsA/14xrZhUL6t4UM3zoNwOM69K0iiSr2KZqk0Cv8MpLBNx+2G+iHFelEyzzP
         YfO3zzk+z1ktyvOobaoq14liUxAXhVZlOEGJZ+hFIr+BUTiJRkoVM47F7LFIsRNasuXS
         Jve/dMx0G34wRLeUCHEgE79sBnbbvyqo7uFif3tUjLta98E9Rzd0EuGxxqN6QSUoyRUe
         Gm/t70+eZBx3aX3haIQYm+iwBnxjdRbFK+seoR8e1QsEY19NJcTEixvFu8NQBChtPcRg
         XE1tXYWFkjX30PYkWERKiczd7DsH57B5kKrFrQvqttbagV70WPba3sx78jTwgiGnr9fb
         XHvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502161; x=1798106961;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PAZG6GIxOz0jPuC4jtoCaFcPu4e23c/gW0ukXUJZkiw=;
        b=aqHe3Us72nQdjR5ieWmOmfMOjB0AVIwgpaqp47uidqqY4avZr19nBAMX6R93ib/Eo8
         b1OlJi83dZPOKJDonH3PUyoVfkL5X68vQJ6inT4pxLMWJqXmD0hPCUbWiPjvBC1YrZNt
         NbWbd9dLl2fpTqnMBjPybUpjJh13ZmxKtoSGH8WyLKgLL3fxwEtAEmnu36F9VH9//26a
         DvLf57YoQCDz1ds3BCU4V109M33UjJhOIEjeBixUCS292x80gtBhEb72mwVcNUtfr2gu
         kHZ0ekQ3jY+gpGp2WYA5oXjvpDv/g9Gpe0iQdidvUe507BrF4uKrW8Q1i9yLjFA+E0FS
         p+Rw==
X-Forwarded-Encrypted: i=1; AL+hErFogT7WbEPUrLjuHDBBLvMP18AOJmc0F2/jd/a4b7gmDmm1A+ubbKPVLxu2wBHFqGiE1oF1lWtFX/dRAg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHd+ZaNM2y2L71WqCrSx85IjGjm0XdPD53xaGi6ncxGxcU7iLoE
	gULgRD6QguedOQo5EJsAKpS9kHqfZGfTLX9qZjpHdj8ovRo7BOj5ItPTQPibOK/8qJgat6qbw0R
	R3HS86ixamyN+kvIfTMvgf+IkDDilH1dwJ2gVLeFG1K3LtAl6UxtGIFhfhIUq+Wc46g==
X-Gm-Gg: AZFdTZdWc/UKw+AyUDBs44hNFcc47fG65UFBmEJWpAXBkNJRjQi3LPY1xdf092GF7RH
	/N6uwAgjFhHMDs2j4w9BD3Nk3l9dLrTtB8JC1EIQ+/6vs/OnT2YzVThkkBJPaATQ0zDAkJVxzEj
	mLiKVfX3cUnCwilLbTmYY4Ti8W+Qzst9sf2XO0ozpzjaKp9E7lSWgU9m8uYMjJqFFAlLx3kW97o
	aVZFkC2ffM1T8LUq4NBqKfRg370X408pTAsgoI72dobRcp95oZRqyCnMqqEeKuhZNNMaloRMfsu
	kz3YjEjp4aZN89y/xW0jx3lhDXf6TIH8rBOexw3y32HjBbaDNiu26aQeyGWcRqKVR6uHOKcMLHj
	0sr3xS412PofNt9gV6+jqreE7iFLWqugjX4VSmcr7lInB93EWRnioVn3eiPgS6qFmp8/zSvkFsP
	Uh/NMEnlgdDYetwNAAwPzUFLbkuIss49d6cRDsoOqIYjEguqhwgeyeu4gtas82PJf5hR0SlkgY
X-Received: by 2002:a05:620a:2616:b0:94c:8bb7:dfe2 with SMTP id af79cd13be357-94f11c0dda9mr198090985a.47.1797502160986;
        Thu, 17 Dec 2026 02:09:20 -0800 (PST)
X-Received: by 2002:a05:620a:2616:b0:94c:8bb7:dfe2 with SMTP id af79cd13be357-94f11c0dda9mr198087285a.47.1797502160497;
        Thu, 17 Dec 2026 02:09:20 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de3a15e7sm11926671fa.14.2026.12.17.02.09.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:09:19 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:09:01 +0200
Subject: [PATCH v3 5/7] arm64: dts: qcom: sm8150-hdk: fix FSA4480 address
X-Mailing-List: linux-fbdev@vger.kernel.org
List-Id: <linux-fbdev.vger.kernel.org>
List-Post: <mailto:linux-fbdev@vger.kernel.org>
List-Help: <mailto:linux-fbdev+help@vger.kernel.org>
List-Subscribe: <mailto:linux-fbdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-fbdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-fbdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-sm8150-display-card-v3-5-19c16f1f2afe@oss.qualcomm.com>
References: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
In-Reply-To: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
        Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
        Kiran Gunda <quic_kgunda@quicinc.com>,
        Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1089;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ECTUFgtUqudJY5qusYbII7NG0G1SrokUzlAf+SstO7Q=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI7TCz/fth8FM8HpCnemzqgDDGw6QN5HX3t2u2
 9c4WXI0kr2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayO0wgAKCRCLPIo+Aiko
 1anXCACDXiXdgjItiktOXGEppxAlnoVCgPxeMRs//mUttrF7b4UX1l9zuOXFbWnv/FKeDe/ZDf2
 2iQ/P0plu3V6jBDD4pCyLr071Hchf51vsJVW8QbvcHJCYjjuRfuX9AFkrCT5cwk32GUYXuYvKq9
 vbwqgE5zBES/PFL7IuMVV3v1nvhfSk2KX5AKQFZHCMfHVZr3V9bRbbjW6I3vEYiG5O4VzSZDrsL
 bZN55V8a2G8Pyiz9RYVriajcCqh1mzzoYd6+VdiK77vNvjOumXg2i3s+CerIbivzQqKGpKIbR4G
 5EAFSMDa0E33zy2gCmFDQc2BgEUVimTFwvZWKHovj+mlBTfK
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX7BImp3FzZw78
 9AZBub0WSiUdtocs40gkLzU+1XUnkxqHaSi9nKXko4ypvu0RxT9r9b7yg60p+AFhB0MV1IUs+KV
 B9MRPV5H5DCqbe9IAf1ACZbEkig1dTE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX7KSlfdxCEk3x
 kp3tds8lYd9zWJZNVCCNxRNu1YNC5jsnDK+f+rbF4cB0El6/6uFZlK0aFyV6Dg/wQhSZtxyIwJT
 X3NCHROyRavwsIoHm2bP/leKH740albyOvU+Dt67lNTJR1rUUjepd6hesgPKCvzMQi1CqgfdpvZ
 Z925+UFjQHMNsKnniD6mF0tBsGH/zLI2AHInlTjA3QfDYTsDCqiBXNTWejmWFcmVAAAJLEWtfD/
 vTpt8lrYpE26UUssdXVvmbXYNkKVNYLePCGmFHfFUWeWyBO4xQXaE1K9WTzV3oMJd5PYzso0PPP
 ykKgfV6IrfnFr7hya/sQ9zV/MpZehYszfSyqwx65+6m7S8cYD1oiZFWwViG7LYImYuGoqSgJEha
 TA3HefrYT5I6Odc3XHB8PFmrLqXigMnvBej7F0F9+NRJKXaKM4ysbNpdeCGUSxGoWlBapXOJdma
 B/YtNprYAkXFGkrcfEA==
X-Proofpoint-ORIG-GUID: WZ75lMIO17JmA642TLo8PwWSW6Kokpln
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b23b4d1 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=a8YgrFIUZnlsYaPg6kkA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: WZ75lMIO17JmA642TLo8PwWSW6Kokpln
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170040

The FSA4480 on the SM8150 HDK responds at 0x43 rather than 0x42. With
the wrong address the mux driver fails to probe, the Type-C controller
and the DisplayPort controller keep waiting for it and the display
subsystem never binds.

Fixes: ba712fd55c7b ("arm64: dts: qcom: sm8150-hdk: enable DisplayPort and USB-C altmode")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8150-hdk.dts | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sm8150-hdk.dts b/arch/arm64/boot/dts/qcom/sm8150-hdk.dts
index cdced5c848d3..8f4ea981bb89 100644
--- a/arch/arm64/boot/dts/qcom/sm8150-hdk.dts
+++ b/arch/arm64/boot/dts/qcom/sm8150-hdk.dts
@@ -434,9 +434,9 @@ &i2c4 {
 
 	status = "okay";
 
-	typec-mux@42 {
+	typec-mux@43 {
 		compatible = "fcs,fsa4480";
-		reg = <0x42>;
+		reg = <0x43>;
 
 		interrupts-extended = <&tlmm 152 IRQ_TYPE_LEVEL_LOW>;
 

-- 
2.47.3

