Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399551;
	b=wRvL7vc7AvYWbb4dXfmdCgQ58AxZ/M1V1nnIyAsIK0weEkyK5uoMh6LMQO29XNSQBwLq
	 iN5j2rRhes9aLehHWX0Bn4CES1ZYc1s9NlhYklVtVapufm+2hoHARoUgvHEQLLlHE7NLi
	 ytUwZEqm2fBdEiusFkpA5vkd+bqVs9fe1bPavLq2i1j/+DFX80eMeFmNLG2SeMvkPxCdZ
	 Rw8XiurvBXNF36pyQPGfjJg5behhPDjuMhHESQ/1vNOoNK9F6C0lTEVuLJZyyHZa/FOiN
	 8UvueLG4hNz4RZba7PWSo/mfDR0BSMrkgQ/jVragXWD9h6ReEBK3cxjxjUlaE60bkyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399551;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-MBO-RS-META:X-MBO-RS-ID;
	bh=psRsO4oSExyduGsPHduNG0ZvQ8fpjKr1YwcvHc0+K0s=;
	b=jCvd8MOc411LGfVstNwdYR/7fq+m23bW5vBokymyqhVYda+fT1gkUHfVpGU8O917WfM8
	 qU0kBbObu/JsioHIrffIT0yvOv6ssAW9QPQx+OPpBXCx932FrSTClIrTTP0FRpNKj52tF
	 OHpe7CpvEo1PMgqdGCMSlweIg50JuBoOIEuoho7V7dYKtaMKMpEwq8nCPR/6sIQa4WgmM
	 YMDJpzno+gJdQoF2DbLKitmIR8sW3Ot5Z1grbBBXauK1IafEOGAkMVYuvZAZBUW2ST7Ik
	 VElar0KsS1tfIZMTMoIbDpWxkTrpJJ3OHqvfsbcpxDj+neaVxJdxSakQZUI2nAtIiwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=eITR7Wne;
	arc=none smtp.remote-ip=80.241.56.152
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F556606A31D;
	Wed, 16 Dec 2026 05:39:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F556606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=eITR7Wne
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jq2lm6gz0zKqhP;
	Wed, 16 Dec 2026 06:39:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797399540;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=psRsO4oSExyduGsPHduNG0ZvQ8fpjKr1YwcvHc0+K0s=;
	b=eITR7WneBrIfjbiwVdcTgAAyk2eYJLUTsWs7XIHFVB/fOU61Krrqjhicoo5mlH/VQ8+CUj
	DwLIeoBrw9Q244Oqt/GEMJFNR3ABx8DD7NZ83pPH9MPl9XsxcRQRlbThA2n5p0fSMIRBDP
	cJ/J6rWMb9uHqshJOAbs5OUvqjoKh6hU/Svr73il5L+z0RnGVUM4se4wL9/a0wdmGunX8T
	Nk0xje0ZAIAW8s44B6ZP4LKcXAIBSnwOSPalPbULl+86JLoTErEexGXsQUlR2pBZlBwkbQ
	XDIODYdDgITDdU6N545yQtvXdvJm2PoAb5iCIKTwa38UU2m/xUWQ/w62CH/bRw==
From: Roman Kisel <vdso@mailbox.org>
To: akpm@linux-foundation.org,
	linux-kernel@vger.kernel.org
Cc: namjain@linux.microsoft.com,
	linux-hyperv@vger.kernel.org,
	Roman Kisel <vdso@mailbox.org>
Subject: [PATCH] mailmap: add entry for Roman Kisel
Date: Tue, 15 Dec 2026 21:36:33 -0800
Message-ID: <20261216053633.3889036-1-vdso@mailbox.org>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-MBO-RS-META: qii7hxqdi3jhsr8915k4wbxzywi74pdt
X-MBO-RS-ID: 0d5a450282509419a35

Map my personal email to my business email (now defunct).

Signed-off-by: Roman Kisel <vdso@mailbox.org>
---
 .mailmap | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.mailmap b/.mailmap
index 3b79640629dd..9716a9900b45 100644
--- a/.mailmap
+++ b/.mailmap
@@ -1066,3 +1066,4 @@ Zhu Yanjun <zyjzyj2000@gmail.com> <yanjunz@nvidia.com>
 Zijun Hu <zijun.hu@oss.qualcomm.com> <quic_zijuhu@quicinc.com>
 Zijun Hu <zijun.hu@oss.qualcomm.com> <zijuhu@codeaurora.org>
 Zijun Hu <zijun_hu@htc.com>
+Roman Kisel <vdso@mailbox.org> <romank@linux.microsoft.com>
-- 
2.56.1

