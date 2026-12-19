Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678796;
	b=jXRO9T+0J9y0tEqe5PijTqE3c7uwumZNdHV2E/hRLAcmMT30onoNHnwQOEGK9mkB2ZWK
	 oXwZpyL/sB9RT2u6/DH8llqlVHNXPNtGCPNe+OZWDe5NE5+tZeoM+PRisw0JPGnmDVKMX
	 65Xrtey5+O3hBedQWhE3QR5B8rdacxA8V+WzpokMQtAE+kJ95c8m4ljOzHSH7lx8Ph5E5
	 k62l0U0EObGXAe3Ga74WHKGZtxVJnz9ow5ZpgH+EB2E6NbS6RXvUuzAPS4J6XsQigogxI
	 qcDkra125raxu3swt4IaBq5n0HhKOSwcueGcUEEdygP600ATJ2Gm7o+hKgOjyEExn0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678796;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=i/sHknYxxXnjjy9MhhbD9ScgbTSDqH9c58l1yUFHZf4=;
	b=NCoO5f3WaQTmantAm4vcy7hhpiTChVnLXPWyp3uTVsDh1J0te4xlYTRN1969tDSJkw2+
	 oGCuVRivhGzRl1jqUUSsBw0aBI+B6sYfhZJGrGM+uNhIHq0eFEQdqlYH/wrV02+SQXrwD
	 DF9U7PmJicU7327GGaGzMsNHJq+84/Ndw6io8YgOKzLh05ZP8BNSiCu4WkqkobdQZNFN6
	 bFXOzmOW5eUegYxI9VysxNF9plQbwVP75wyzCI0VUKWF2SH55DNveM0n691W3Jx6syswH
	 14j8N9rt50pkJzxV/hkbfwOLwjUNSFS2KS7/msnX+rXMrKdj91Yy7gmIV0ZhHOFjG+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YVM3Ely0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hmW+1tZC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7F66606A698
	for <linux-fbdev@vger.kernel.org>; Sat, 19 Dec 2026 11:13:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7F66606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YVM3Ely0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hmW+1tZC
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6u1VC3004604
	for <linux-fbdev@vger.kernel.org>; Sat, 19 Dec 2026 11:13:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	i/sHknYxxXnjjy9MhhbD9ScgbTSDqH9c58l1yUFHZf4=; b=YVM3Ely0eyWpt+kJ
	U7Fhl+VVq4V6Ea9TduVd6zQGAPazvTzBKxreNQFD+Y4kPFHRhOBi0yk7co3wz4DY
	MyKzh25tr17wmU7aOOQndZl4lasZ99fB0vjA4Jw7Ze1YHjpwd6rqFWm6HMAYqmjg
	zFG7Z0LA7xhbIgBfydxq53DAdN0ZfUzpp0QyZB6YdChxJtm+l7Y2Rxh7QY7IGju0
	883P00zbQyFHLfO3FRSC0/57ZlqMjai5FYN4TSqHjfuB61bZjtkIIiSnB8vEtssN
	qs32Hfg3sUUoF5Vq9WqF3vgGGhPhdL/WWr5tNmami/M2H4S2JlmPeAyFm89a7w+o
	xXaRLw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk79rjba-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-fbdev@vger.kernel.org>; Sat, 19 Dec 2026 11:13:14 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f5844e383so530893685a.1
        for <linux-fbdev@vger.kernel.org>; Sat, 19 Dec 2026 03:13:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797678794; x=1798283594; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i/sHknYxxXnjjy9MhhbD9ScgbTSDqH9c58l1yUFHZf4=;
        b=hmW+1tZC56YOO2K2Fvy/f9k1vD4w0pQzDNtmlEe1pBTGDSv8vwRXTp9CN9DCWUbwID
         uHNsgp3ABAkUTolKXFkLDp9DiDzTOHXYNjW4+QV/ism+pWzRE412ybyQpCKlmcCUP8nl
         zE0mb2ieaBPSkzbiwIOAF48sTtKdzwVOjFxfsKvZJLR0ZSpLzjF5K5r27M8WPVrlcFzK
         G/Fp3r4OO9YbdTDL16ET1i+cBy7Xr4eSdIBtMhxiZZqogLUsLA2Z38T9UUGVSTcibHJ5
         sczf1Qf8AmTUF9g0wgfuARj7H+AqK+A5l8hUBsDi/Rnk5NwW3u7D4nwqGcfnkcj98qWq
         WxjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797678794; x=1798283594;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i/sHknYxxXnjjy9MhhbD9ScgbTSDqH9c58l1yUFHZf4=;
        b=zfXZG4tJ3Pv/SH3znU0hIdGfak0YjVlpsOBPw2/UshmOAAQY24spu7sk08mVAND87w
         odhB/qy870WehkmNIgIHhniKAR5NLYtZYVnmNsCMFmU9CW4w4yS09diqvrW51lvE4SpN
         A9hmpc1mRUDFYPR449b+CwgsVgapgSxjgX1NgR7bW4hGz9GYpxj/luhMj+wolZN5EgwR
         9l340jwRz1iFJ3L55HbFgSFbiPE6VwBiFGCDqVK+HgzLPp3JCDrO+toFo79lSFH3MSrr
         qxhxnGtIs5UdQYSPrh6ta5MTrymBHZmns7Owjgl/XQ4TFDrYatgqbf344v+Mz4l2+AAj
         7CtA==
X-Forwarded-Encrypted: i=1; AL+hErH0a/cEa/fVJn45XcXMUEPXsda8nnawUNQofGfUzEh7CY9dvvG0rtURGvjNN1m+PYtgnsvbfRBc6dvu3Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uH6T8zuSg+LUqxJg9l11nVcC2yTK92pgT2IZOMS2YmAlP+Ey9XN
	6BI3SBBRyjUjJFe75UwSQgwuN7rHXLG6Nv31QArOlg5Pa/K7ZVPSh9QEqjKQ7S7nR4gqXU3J/jF
	grhCo8hxtv+70STSLp5mRbEnw1ydfg7S2xyUtIzJN7gu2L9sgOuYqCwsbC/+MJ33YqQ==
X-Gm-Gg: AZFdTZdxnWTJa24HQh2TG0Yu4olBpydCugkR+0nvlot0IMw3Zqt9euxFcCifP1dLZIJ
	j1sL0SApfX4dv8fllMY319aDtRclwS81XvzMSKrne09D1UDamvvUe+5Lr/OVWRu4QtKB3BxIZUj
	ngFnlY0mBgsHE9EFV1udDB1UXw0Scb32FRiOCGmC1OsvFLoYGOBES68vYPEBrXyiNnZBOf0ANsc
	kWgACB4Nm8g4YtZJ2QdFCCJ0K9v65Cc/Q1A7+xoJmq351Y4uaOIzAFSkKzV8TcV0id2XK7gdIh/
	Phr5Lg571bRMHryCji2sjkgxD9D1+3VbedLLY6z/Qs32Hze+HZGhTsauw18Zy1++9niyebWA5Bm
	AJVy2eFUOH8nfVr9HmfytWUqGWqlLCq6QuclunIIFd97okc155vik9FeKQK9iYvhtfS+p9T27dK
	vbyWckW8Lp8n79326uhoKlC9X9Lm7XSsRz2ZOjq5KhlF4BS7kpDdoFKjXAEcsKsUV5/cXd7BJo
X-Received: by 2002:a05:620a:410f:b0:950:a0b:878e with SMTP id af79cd13be357-951da0ba350mr229416385a.11.1797678794003;
        Sat, 19 Dec 2026 03:13:14 -0800 (PST)
X-Received: by 2002:a05:620a:410f:b0:950:a0b:878e with SMTP id af79cd13be357-951da0ba350mr229412385a.11.1797678793466;
        Sat, 19 Dec 2026 03:13:13 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27d11bsm4625791fa.20.2026.12.19.03.13.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:13:10 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:12:59 +0200
Subject: [PATCH v4 3/6] arm64: dts: qcom: pm8150l: add LCDB regulators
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
Message-Id: <20261219-sm8150-display-card-v4-3-693ea967f968@oss.qualcomm.com>
References: <20261219-sm8150-display-card-v4-0-693ea967f968@oss.qualcomm.com>
In-Reply-To: <20261219-sm8150-display-card-v4-0-693ea967f968@oss.qualcomm.com>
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
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1022;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=vFZdnIVDELGQorrLXqxIgOkdgfdot0pm1EFYHmCBaeo=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJma6gW5NBu1KMH4Ck2im4QexwzC77D/OLMzoj
 GkNfUxYP/eJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZmugAKCRCLPIo+Aiko
 1bjnCACLK4nYebqzLGvUTJrfDxstNFvUGpC7lBv6FiCOLaSEO7zO6nNkg7wxJLZKFxLCeCF6NU7
 72OmuRZ/bnCiocCO59GGwD6cK4Ivz8cqS8Cq5Q1mRuu27GmINbec5tklZmR8w4p4PnAm/FEAEvf
 6QQ5ajqa8iEIFggoOKh3wIz6788XQRgjuzGzHqamkc4vcEbiVOI4OJgoa7QJcoJtNwV4u7nsd8O
 /N3LwoTeBsdvbknkF77awWoLjqf6HFIqj8TeHJRN2+AvlKjOe6GTeXf//QuS1Z1oI1s/32vocdd
 EmW2hc1zzkjQ9OcB5V9ZJuYJ1y+JM1qT1SUAE7f2juAlzAWQ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX2LnhZQ65tzFB
 J68WZ/Nmsu62sVyRbnWdqNrW/9yPCoA206Al4j4L/qnpqOgq73UENcm+Pn0ufiqeJbCuOe++oom
 kPHzwXWp2N7SLh1YbAA/NU7JideXhP0=
X-Proofpoint-GUID: Iow7roOWsgKKsk_qJc9MlrqFrTLKmDF8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX52H02m3r5VBj
 3YDirvr0tQLzArjS5iM0UocUx3Os5bTNyYnVVO03Yj9OvlapahDOZcwGuHSneH8q1/PnDUc+Rrf
 Znt+2qR4JZMFq0OxMRA0s3VixqXFOEPTBYuTZT5QRk9QfcQZ5dzrXUAtcsvWUD0baRuBIEp36mv
 J5LqO7YW3dXwUleFWz4oYgbt6OSz+Z2A3LPw2BdAuBxa2vDmdRjC90GBAJuHOuvH6IEQIiFmYWQ
 fh1YQdy7LgujYCecTUvZUbHq01EHgh0lyOd8UK2dhQt3jSTGTPrCJkJIOqXeuLzdbUnLgVq88lm
 Riiip/wmih+3DuISRP0BRTcqTimExgYiZ+nqGKBnEZCL5fTx+ORuci201+AHVBhODgbGfWgOraq
 c2tx1pdR2zTxM2ZRwMkXNnkPg/nokQkIce4LbL7dNy7OKre5m0ZrtJXA4vXaALNhFaOP6ePOU7Q
 Qxm4SiyQsd/q6+kCN1A==
X-Authority-Analysis: v=2.4 cv=ULJIjyfy c=1 sm=1 tr=0 ts=6b2666cb cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=iSqtJsaWCaQ-tE2kz_kA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: Iow7roOWsgKKsk_qJc9MlrqFrTLKmDF8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190044

Describe the LCDB block providing the LCD bias rails. Leave empty
regulator nodes, forcing board files to provide correct voltage.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/pm8150l.dtsi | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/pm8150l.dtsi b/arch/arm64/boot/dts/qcom/pm8150l.dtsi
index 3911d6d0d2e2..8d2136d165b1 100644
--- a/arch/arm64/boot/dts/qcom/pm8150l.dtsi
+++ b/arch/arm64/boot/dts/qcom/pm8150l.dtsi
@@ -141,5 +141,19 @@ pm8150l_wled: leds@d800 {
 
 			status = "disabled";
 		};
+
+		pm8150l_lcdb: regulator@ec00 {
+			compatible = "qcom,pm8150l-lcdb";
+			reg = <0xec00>;
+			interrupts = <0x5 0xec 0x1 IRQ_TYPE_EDGE_RISING>;
+
+			status = "disabled";
+
+			pm8150l_lcdb_ldo: ldo {
+			};
+
+			pm8150l_lcdb_ncp: ncp {
+			};
+		};
 	};
 };

-- 
2.47.3

