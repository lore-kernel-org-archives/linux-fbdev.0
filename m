Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502161;
	b=nYlbhThtqV06uabyfm0N07D199KU7a9OpahBfAJdLr/bCQ2V4Qf+XbRbmOUmssDgiwrK
	 FQaODbuF2gvV4yCgj9f8wA6Fo991nQOBjse+KwHf9i9KDr7kmGxILMsXlWBlRPpV7pQrx
	 K7VQU8ZX/skTFwi0kdoQ9ZsnZ52nasokXtActBXgBggcTD+61+DdOBDy21M8GiKCPzJXD
	 aYlW0RmTI4sOYO7+w2VgW6IQ+XtyiCOkAPIxxhrRyS7X0EBl918qkujYa96PooI0IUBKL
	 xitKVW9SBSR05VZLaJVB4a7aptg4/kHI/H3rp6DGxUgWY3tzWxQxM5YS4qGIjJ3ZK7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502161;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=i/sHknYxxXnjjy9MhhbD9ScgbTSDqH9c58l1yUFHZf4=;
	b=JLVPNuJLnTbHwyVWBTRcMwctRYlAnGxZqLCe65JJqO+WPiuzFgBtzOANAcImKMzf2DSI
	 lo36VXRym5j2ei0Is5w4eamUvRfR/zYKciwRWIIVhzGfGvC+1U1PH/wxvV/JpDZsDWgbl
	 Egyn3JQ07/YaHr4/FHuNbqs7z8DozZbqZRKtr4Bd8JGhcjHX4ml9RsvQOMEH/V7HDhDTN
	 zBgxyaBRFapY6TwTjWVm8/1xbUZJg+vdJ1iSebQcVAi6DTU2T1EwMTMus8gudbO70av90
	 cmq9B+J3k55NMe3Tg00VFoHQ3RttuFxymOaSno0hUE034c8sbw0UwE6LKlNYvQLhzVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cnUF08H4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ER9RgujG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17277606A68B
	for <linux-fbdev@vger.kernel.org>; Thu, 17 Dec 2026 10:09:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17277606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cnUF08H4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ER9RgujG
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7c7sb2395648
	for <linux-fbdev@vger.kernel.org>; Thu, 17 Dec 2026 10:09:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	i/sHknYxxXnjjy9MhhbD9ScgbTSDqH9c58l1yUFHZf4=; b=cnUF08H4CGCwvpDW
	7ucm76GWFWEKpE/LCvE/mYX3qJM6FrB3qa68LF74oEJWfMqK9NJhmETFJAOYAwKQ
	kJg27GIUYQUM1Ajs9OZODyFp36lj4ykcBSVx5wOxOgZqoZ+JUkUk7s+hvVELhDQs
	iXtab7gRcD7aHSL/eY15Tjai9yUAl+oblt98TvEva6aBcN6FlaYDsLRZwINELk/V
	PpANbwsccdNus/6daliwTCLUCW6WOOSOa8JuKOH2jhxp4aGUVfY57d+dPCMd+lOE
	nxCVBk3e9fd+GjF8LPdGemKt+N4tx4yp0F6XxBbFB5gJSMjThRYZmg2bRUsHoBx3
	Fgd2+w==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxkrbg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-fbdev@vger.kernel.org>; Thu, 17 Dec 2026 10:09:20 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b075c37d7so136536785a.2
        for <linux-fbdev@vger.kernel.org>; Thu, 17 Dec 2026 02:09:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797502159; x=1798106959; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i/sHknYxxXnjjy9MhhbD9ScgbTSDqH9c58l1yUFHZf4=;
        b=ER9RgujGB+f6ssKsFDSbZCZZFO0n6/PLoRz5IaTWDSxDIuW0cvLIS9z15U9GRiFRu2
         Uhi+C6wQS/biCsa4irFgJkPNsKogJ/SFZi9NNbDzaQhLUTIJMNY8GqZa5Brh5PDpLN0W
         pbLxtnJUXmv14P01zdPuql1qwlC6btb2AM5SFjfqUnHZ0y2sooW2zgNh0DwLzXYWG5z7
         OtE66ApB7h4pMeBqQQ841CnzGEfae772HxEATjneinuMZDNOOQsNT3mVYrHO5CrTefsr
         cOnJxUHTLX6vDDRAhweiaT6+OiIdTNspvW8UYEMn68ysI+MjJWZEVLUIiPwUNSt//Ctj
         Vj2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502159; x=1798106959;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i/sHknYxxXnjjy9MhhbD9ScgbTSDqH9c58l1yUFHZf4=;
        b=QosDRcYdkHjsyoq/M748KZFqGJJiKG5kSi6h5/wzyl9hqmIoZikz5dn40s8PtGN8dR
         Jo9flqMvSjZ/kCYATuUFvsnjzuXWpregYh0OTcd30TQUeIBd+POgrJatPf6XJXXma2Ly
         pB8nuWoETtNT50iufT1KS9iWKVxKfoBDLEBYKKe9lMKigkib7aSeNltmZDqPHHbnE5sw
         6gcNbQrpT29pAvJkAd5agFGVNB+xwD+imS+DunM8/3L4hE/wqDZM9/6EvAwZpltIXdQd
         yXRme0h4/D1Zst+XE8Tjz9xLEhdhCmvRjdDDfUk1KPrcc2A6eCcrsSwiHsVhTT4iPEDH
         041Q==
X-Forwarded-Encrypted: i=1; AL+hErFg9Z50obhTUK+/8UwUNCH45rcx0zts2g1B0uC9FwMnsjYcS93qvL2jdryGAhQSoODy1fwiiMu/nZzurA==@vger.kernel.org
X-Gm-Message-State: AB4q+uETmgPtK9Nb280pqzBO5l3WX/i55u3ERqIBr6uG0GNH9vehtodf
	BSR4A4YRjYNpDJOVpstmTpW/iS6NB2nidCRJz05aGfFNDSkQf37c+Ur2P69cLtErOKYFEjHPEZQ
	U83F2GMKY7iuu7I62V8Uw3YZkRZHc2HzYAGGMpUt3u6rW18VaszMIpBH6wLVAV6Sisw==
X-Gm-Gg: AZFdTZeKyN9EiGi8uKNiU9cg8wzCDwuoXyt8KkZivLeQwM/vFTZUKP1MqYTtWCXoDe7
	Afj87tXgOMyDiCf+XhsS5ayzlOoP/RfmiwwNqyNlAfKgRgL9Ez1zOGppodM5FIosMJP8JtBRVvJ
	+gvIe5yLYSCUt/W4Z2g68e2Gy5DRNrljKsVCZGxE5dUmxDNpT7BFlfE6Sxk2fsDp1/HUiyehR4u
	0YEGe6brJgzcd+lSlj+hadUltrXkporjn/aE0ySQ3ksR5KVTNuWOZoj7JJvXKRmXXYfCVjzMllQ
	3ltAqkSFwW2MmQaXZsdHy12c2+PG6VY/0MeeYXiKrzEP41dRoX96+J2P5qEILMhJ+qFFjZd6600
	jfZcdLqZ+d2n23kiylUc+e3yC/no/efIXwYKEXSyr41w/30ldLspzDUGynEV2Eg+ZtqvL97Jub1
	3GY2GrACKn2PFEA6FO7qg4Gtn7FQMwKIp9qgJrtK/NepBiXAU+mp6ZeuXGmXpgobxC2zGfClhg
X-Received: by 2002:a05:620a:c4b:b0:94d:81c9:82c4 with SMTP id af79cd13be357-94f116212f9mr201488285a.26.1797502159425;
        Thu, 17 Dec 2026 02:09:19 -0800 (PST)
X-Received: by 2002:a05:620a:c4b:b0:94d:81c9:82c4 with SMTP id af79cd13be357-94f116212f9mr201483885a.26.1797502158947;
        Thu, 17 Dec 2026 02:09:18 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de3a15e7sm11926671fa.14.2026.12.17.02.09.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:09:17 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:09:00 +0200
Subject: [PATCH v3 4/7] arm64: dts: qcom: pm8150l: add LCDB regulators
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
Message-Id: <20261217-sm8150-display-card-v3-4-19c16f1f2afe@oss.qualcomm.com>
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
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1022;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=vFZdnIVDELGQorrLXqxIgOkdgfdot0pm1EFYHmCBaeo=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI7TCKYl3GKQvCdYtLCR3YZ4Uz6FOPo8HxrO2W
 c7+BzBBR5qJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayO0wgAKCRCLPIo+Aiko
 1fYSB/0es67vtOcHQGvqacL6JbuST5kYU0ffguMuqhc9ZeDcUGi10Qy/75qNXSjJXm64Rb9Yt7g
 eqRHeFy9rhnqcWqiNXj0FSPrOHrF7fpj2+WLb44fYbtQim8lu8XwA8bvPRvmFNkYcajQmKev4tq
 RpolwKR+g2jsA4zf8Vn8AXh5WYcEJWdwhsdkM03qDf3dzPHnQwiNF4kzkHcSbuAvL2asvREAiTi
 kZa4zfD3Hlr2jcH1HA9VpjL0P/JIurahUXo95NcCPIY43kdvy00jaVe2TfDiJqIFJ0k0Hh0nhrd
 K0EbCQoUf9F0kqSxzUALEyfe0oMV2wiKciJFwqOJWxTP6RgG
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: tcz-7Ez9n7rgBxBDjnd5ncegaMusI33-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX8ak0PRHe6pq5
 JN3Q2HqzyZk4EJOg/Z9ziXy+EST7DSZrPmokweNNd2odc9ezaelY6Cp/+530Itb/Yho76Do6z3X
 72b/j5XPJcFR6JH9pxWdVbzTEjB9+44=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b23b4d0 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=iSqtJsaWCaQ-tE2kz_kA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX22FPZekxZfIZ
 c0mDvOgg+oJGLbDxn2NMAvG8S4zGR4xUej8Y5g+YhjjYodb62IXoOCRzbrQ3J0iSfJWvQEOjPa0
 AzdJnUqUdSJIeMnQdqp+isCvIRR9f7z7EoJdAGTIPVqzuLdOSvHy6WEXsrGWLmjHVxWTck1aThQ
 uT0VY4owONjI/LpxEtTMac/VdQm5aVQm3ghUKwf1J1pJXRZ4MmvEjgD12gqWp7wYfgRGt1qkRHy
 QMWILQ2ybroYkL1KESdHdxMOF9CByQ+3TEZuQvmB3hZZ6a2S9k6UKq3EGQrsPRy1nkVvrnUHTKw
 UmN7dv7zkSZMlND13O9/66rU0flQlSk4KETOVELRs1OemiAADYeCOcmsGmsZlLR9wrcz9iX6Jpo
 ZhR/eNihCYgYpU7MDg1ug9gq/6i23wy0iC+c+mr+DDzHeW56lUg0jcD5S/y1Y+L7/alP4vAlySF
 rx+S2G29wZ0T6v5UBgA==
X-Proofpoint-ORIG-GUID: tcz-7Ez9n7rgBxBDjnd5ncegaMusI33-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170040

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

