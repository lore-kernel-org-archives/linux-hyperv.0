Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798742729;
	b=f7kO0XUgDt+iTGOP6HRhYPxVJxZxpFO1IM2t43g+8E2Aj4xW3GvWg8aCsVcj3o66Plq5
	 fH4zVM1aeph5r5m5c4XfQuU009T58Bgf1q1yFaYYS7J3Bt+1/bME9bVdvjqtkSCU1/XyY
	 DhC0R1H+fdUeHVqWOt9Wv2GL/UkHFr8wcQU5XYOQX2qxqs+UFfnCCBZnKQOnAkX9NSkqn
	 r6vCACyOvMFQKdKr3NQOmMWTpdxMfLMrBpjFteo8i4koAqmc3+CZNt6QaQYof6kuvXYfg
	 cF2ddOwwpMZU8eeUf2AkTX9tQBtCH+Uq8WFUpERWG41GO3kys8FOPvQKE+NdoHA4Vhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798742729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qC4bRKJhJ61aCRdJ2DqTAPn/bOJRnUXGvbhrnGaPPGY=;
	b=UkBMv3nbWrQzBcYKimNJiexvCoh9vTiBM4CqcOaBMVLkMss8d5+qV8z1UlKzI7JJlwFj
	 RgnmY9nPyAcWZ8XHUnEgP2n2m+iwUl9amUlGLbU/wzOTB1N/hhRtASvltHVjGv6AcrEQk
	 Rr6lZgZsj+jbXb53ym21P8MOg75bHV1sHgwvAGcR1ogHj4I9mKJRq1TX9UA8iaGHKyUHb
	 sPuUmzCOoxCtL9/ZaEsAA7K07sN0XoSXHc56YySThYIZcvmxoIghSdHVxEUUkDHrublf0
	 zY0jB40z6J4+eY6MkjhwuIvqJipRHCmu6cFDRw8XMaQP8pZNRtPUVKEhNdGl4lIdWsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lU8PHjli;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A85A0606A683
	for <linux-hyperv@vger.kernel.org>; Thu, 31 Dec 2026 18:45:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A85A0606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lU8PHjli
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so59557695e9.0
        for <linux-hyperv@vger.kernel.org>; Thu, 31 Dec 2026 10:45:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798742727; x=1799347527; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qC4bRKJhJ61aCRdJ2DqTAPn/bOJRnUXGvbhrnGaPPGY=;
        b=lU8PHjliquXAfrDtPT+3fq1pnuhG1rWkiZKCryNwNPFXLKflInNixCg7E27uREn9VQ
         DLNd4a0i5dZb/1189PY/PTVef0xPmVSrRM9rljhOZGFWx+XahghuUMDuCF0DdQW7SnKu
         yO3DT3TBWyhTjplepkiaFJz8A/eBIfvSDDS3W/ksCyU7iuKzrrSGzVNsgmZ1G7TcJ83u
         1o4T0MCQaCNxgpkQCgpN6TRduN01wboRo7gwEm+D+oGlltSEb2IPs0fMAMOmFVf6QjHx
         Y1bS962mqMDI9bUuU36lKYDZDXtPSBTnmYcv/XvuU84gIFgQFOAPb4kouffbqlDTUMe0
         gjpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798742727; x=1799347527;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qC4bRKJhJ61aCRdJ2DqTAPn/bOJRnUXGvbhrnGaPPGY=;
        b=kPiM4vfU5iNkpLPBuvM/uunbMnO2y6d/pNi2FDWJ5emab+2DbuHsgckAz7Qap/ChxW
         pPeND1KgDm8qyrgBK1XuzTrYPpJ37AKYc6b1GH/dg7xsDMsQZFHp5wD9Fu7phx+vYwxH
         x67OBlG9sO3L5pX5Ock1Xpbv5OthP98p+hygMvcLbhKSB207T0JdpEsis2lCl5uWAVFQ
         Hss0scB7HZp8HqjE4qH5vmvf6AtXQvm6JpIRQJ/0/RMcFFPI818OTDLCQJw78yhRsyr8
         qtIu1qbspqisRuTDWGPd36YphAzjIoycyM3FEjcDSe7j1zvJJeYeXQZu1UReSVilsyJm
         tLHQ==
X-Forwarded-Encrypted: i=1; AL+hErH1sbE1MqTPYcRK9SlRetGigFtCDXjng57HiX4nydi3UeAVZ7zg3W+P8Auu1yO4jsiSVCD9jXar2BRLlVs=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7EuA/DLvNZfFTiE8dIbr82gk98Ec14UimACwEfjgBs/Zyvlg7
	L6Q99FrM2uUc75USHdtozka/cAbcUWAJOwfECZLQldJDAgLfgou9vcI=
X-Gm-Gg: AZFdTZdO7N7M78Ah+YzSKQurZF2sFf1J/j0+inbnK/gQpj9t5zyI8+ZSDaZRBoOubpM
	xEE/nbLhxzEahwTI8ke7Y03AGrFyCqARAOW9ED2OB5gUPmq7BxN04f40MQonZBlPv4In1wbbzOt
	ONl0quXAvJOBLavXLN5N4wx6a5ut97Z5l4NLUQFxcPrYfSydU29WaujLYnuWEwfOX3fJs0nIg/x
	uTR+PN7IOCNeSNpiyX1P8iPChEOC5a9yilrVpjHk6JvBIh8J/4WaTIffKOxoVTkRHEQChNQY4pd
	o+en+LnLiAGDmubvBzIPvnL04TQ4oX7zbrrVzrZs5fmlxBhR8ss2qxJ77bS90JPJwL6kZLIGiCl
	cCMlLHBxchYAj9ctoxEDFHXpKltwRJq6MXslGDF1+EBs+g/HTlANfn0zcmLW5KCuwYCgGuBrl0D
	WsxE74uk5uuHwgFnRwQHPrqLMayVgOtzauDp4JZP7w332zD2mclRCEYMOuGoyxn0OiuRaIjrnbo
	kfWG83qRdv6j5vH+2M/XeCN1ssODL31hLRajnhEXE/fcUJUAak0s08vP7WsucE3lifLIR2W+fW3
	UM4l8sGuSz2vx7lwKYapglhF+vfzJ9m8KI76
X-Received: by 2002:a05:600c:8709:b0:4bd:bba8:3ca1 with SMTP id 5b1f17b1804b1-4bdcf88fc41mr474580395e9.3.1798742726997;
        Thu, 31 Dec 2026 10:45:26 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdd83888d2sm608721515e9.4.2026.12.31.10.45.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 10:45:26 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>
Cc: "K . Y . Srinivasan" <kys@microsoft.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-hyperv@vger.kernel.org,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH net] hv_netvsc: clamp pkt_alignment_factor to prevent shift overflow
Date: Thu, 31 Dec 2026 18:45:18 +0000
Message-ID: <20261231184518.4045250-1-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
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

From: Tristan Madani <tristan@talencesecurity.com>

rndis_filter_init_device() computes nvdev->pkt_align as
1 << init_complete->pkt_alignment_factor, where the factor
comes from the RNDIS INITIALIZE_COMPLETE message. When the
factor exceeds 31, the shift produces undefined behavior.
Values above PAGE_SIZE alignment are nonsensical for packet
padding.

Clamp the factor to ilog2(PAGE_SIZE) so that the shift
result stays within a valid and useful range.

Fixes: 7c3877f275ee ("hv_netvsc: Implement batching in send buffer")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
 drivers/net/hyperv/rndis_filter.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/hyperv/rndis_filter.c b/drivers/net/hyperv/rndis_filter.c
index 9622513275069..7ecb721ce694d 100644
--- a/drivers/net/hyperv/rndis_filter.c
+++ b/drivers/net/hyperv/rndis_filter.c
@@ -1118,7 +1118,9 @@ static int rndis_filter_init_device(struct rndis_device *dev,
 	if (status == RNDIS_STATUS_SUCCESS) {
 		dev->state = RNDIS_DEV_INITIALIZED;
 		nvdev->max_pkt = init_complete->max_pkt_per_msg;
-		nvdev->pkt_align = 1 << init_complete->pkt_alignment_factor;
+		nvdev->pkt_align = 1 << min_t(u32,
+					      init_complete->pkt_alignment_factor,
+					      ilog2(PAGE_SIZE));
 		ret = 0;
 	} else {
 		dev->state = RNDIS_DEV_UNINITIALIZED;
-- 
2.47.3

