Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798746754;
	b=T52EL9V79QKcQ1N976jLrGTeFJo70AwqOfZ292MjcJ/9haaMcaQdLqbI5KhaTMTPb7Kr
	 mTrU4K1/JrnlFM31SmMbmmRTeVc4YjnQC9PjK4X5OaaXfnKZ9hWcGFCt5wpFGA8haWpj1
	 qX8+ZNycwcGCVchc7aaiLbRmMOOikx3z54PyjDSEITAcdFd9tZgO0kUZv0jnD7ffDhchI
	 NMyubNyhjTz5Bq39ppNHeKrUyARHrWBVard7dOcRpHu+HP+xy5g9VmZeCCY6cMCMaRC61
	 UzQPf1GPrxWsCL/YWGvzHvOpgkSQth3fS792FW61Uge7pT7iGbgqy6JottsLcLjAgvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798746754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kXeY2YWU9EyxKNJv/+NlhK7qXHr6joPq2nLlZqL0EI8=;
	b=0bIPIVo2onZyGmQMOrMt5PAaFU6qif3eMiokFL1sHXMSaZFLSpfQvADszZdheTpVeiJq
	 mrNI8a8a/Oh0PZplxf5F+4Op/9GBgy810J+Z8CmQHIFshTEYukuwjOda9pho4L6F+KL8B
	 FjTiHALOtqrB3KhUUvDBI1Dk5nfJTlE2PTz961eoKf2UOZBhSJKcaM6ot+8ZrTv2XaDKe
	 EdkhSBk7j08h+gxumC/kCFfovhZEMrD/ncHU8HUBE3upA75L64+t7gr0b/i/PtES8S/1R
	 M0DAWHJYgAXpxTzlQMUu2+xMl6ss902gku7Qf0RWzY9m2UI3FrNLAyGwGAR5n1Qj1Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=olMWirHN;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EC58606A684
	for <linux-hyperv@vger.kernel.org>; Thu, 31 Dec 2026 19:52:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EC58606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=olMWirHN
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdd1aca78bso54594245e9.3
        for <linux-hyperv@vger.kernel.org>; Thu, 31 Dec 2026 11:52:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798746753; x=1799351553; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kXeY2YWU9EyxKNJv/+NlhK7qXHr6joPq2nLlZqL0EI8=;
        b=olMWirHNGJkXxB9tiB5vQe2rUtuUOOnSz6VknblVAsAs0xCqglRUkkO8gUdtHldm4R
         k4EJ7v/6uriLdLXHu6FakIDPqJOjvVcZXj+QAWzhAnEUhcW4EXDyGgRUdC8TpZEA+Zf5
         MBQQGmQik8Y7Xo0FkksRbSgHfOtkRZKE3Q/DMHK4CYLIFTroIjAoSVmQxxz0M12SUmhJ
         pJm165mTg9Xr1UpVzNv5Et63xp17uTfRGhgRhTiect8YvkfubgJNxOfyisc/Cmie781+
         SwDnLDwK+sH4mTXdAa4bcpfpnmUYqFq7ltWfNzgHDG5vcVrHqHSCMb3wB3gX+EDrlivV
         8RZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798746753; x=1799351553;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kXeY2YWU9EyxKNJv/+NlhK7qXHr6joPq2nLlZqL0EI8=;
        b=dOs4ZjYEuJHycWhK/p3ywwTahC34e5PhteGUYUdXoN3sLiGXSgvcCvW2Uk0oXKvzeR
         f6gHPs/ad0IZQPn09jnpYuVaZKkPTKc+zFRH44iq7gp5Shy7Hy0+qpR4261FJ/lW9zxR
         ZO1h4YBvoE6NOF+9zerGrqITQjHNlYbTQAfhb9Tdftolqc0XxSM1WNdm0ihFyRUoc4BO
         gPO1tAepqWni+CEUVm6WcBpSJjQJmHh1miDk4lbtJD8asoDnwYiJuIzgRtPIrsmT3x/z
         BazyYH6VbsFvdH9Qr1Rh9Rjbs26wFpzHW4Us3zkhIg3KPNIYi+OTfsZTqQ3EViRfoc+x
         9WMA==
X-Forwarded-Encrypted: i=1; AL+hErHKVHY5eNgtuJlNKZsaQL+BLw0T4avP5XsvdOVYuT5LHYpoCO38JAnj0vftUC5ySI+evNrMt07TotMcpB0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvCf8cQjkQmedAnf/i0TK2n5lNO3TGDlJSi3YPa17fXrp3bL6G
	qggnsoiFsNlbr55kHUhmAAhIev9Ry6jeJ1SVXwI2uKg5Gy5gR85k1og=
X-Gm-Gg: AZFdTZd0nDOSMxBI5SnYsMqLOAY+VuaXngZ/XZaJbw0mM3ivEuJlbBwZw6WnZ/1rD79
	0EgMjF9apFyNGcrduG+6gHp64KVVxC2Pa6pvfSM60O9RL8qzY3X0AouZ6wItRXDosc3hY+PDX+/
	/EvKsuhvPZh0jdIqcRP9AchJpBGKtrhAPAXYiqcf0xaDenWyJpCG00p2iNC94cgwPWsCaeW6Ns6
	/SmOU+3AgVPyaK2/Iq6W1SH3GgNs3JGwQ825V0KXHBJzuQCbxy3FPXpUxojAhhTqOmJy6xWI1F+
	j2XGlH5HadJLSWYCgP/F6EjsTVqGam8dGNGVpQ2OUfWtqfsHWpt2GUVN4J/WvNPf3ONHeMYU38h
	iS6vX7zTqxdtB0KX48FRwHGXfbyHVEMjlGu6F2QdNNqBIrIUm5CviWNSxhnbn3XWeOnvMAu/ljk
	QRHD8yIhGLKOXm4uFn+oyWsPAKALRt4//6joY3li4en+uv+x39FTe2jeg+lg+aLSl4zQ/k//e6m
	csUhw8vW2LIBHyI3ddTEJEMJJ+vskqmdQyQv7qz/7Ho+WuOGVW4KGwOkmUNKgLARPMvqcSH8taI
	QXBVByD/eG3l1TaPR40oTzoDDf6IG/m3BujrNUX0Ra+eCR3tgGuO2eDULA==
X-Received: by 2002:a05:600c:8b6c:b0:4bc:2f60:29e4 with SMTP id 5b1f17b1804b1-4bdcf8e8545mr466921675e9.34.1798746752589;
        Thu, 31 Dec 2026 11:52:32 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm778979465e9.1.2026.12.31.11.52.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 11:52:32 -0800 (PST)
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
	Stephen Hemminger <stephen@networkplumber.org>,
	Shachar Raindel <shacharr@microsoft.com>,
	linux-hyperv@vger.kernel.org,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH net] net: mana: prevent integer overflow in DMA buffer allocation
Date: Thu, 31 Dec 2026 19:52:22 +0000
Message-ID: <20261231195222.4076988-1-tristmd@gmail.com>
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

mana_hwc_alloc_dma_buf() computes q_depth * max_msg_size to
determine the DMA buffer size. Both values originate from the
hardware channel initialization. When their product exceeds
U32_MAX, the multiplication wraps around, allocating a buffer
much smaller than expected while the subsequent per-request
pointer arithmetic writes past the allocation.

Add a check_mul_overflow() guard before the allocation. This
mirrors the fix in commit 0c5517452422 ("RDMA/mana_ib: Fix
integer overflow during queue creation") for the same pattern
in the RDMA path.

Fixes: ca9c54d2d6a5 ("net: mana: Add a driver for Microsoft Azure Network Adapter (MANA)")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
 drivers/net/ethernet/microsoft/mana/hw_channel.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/microsoft/mana/hw_channel.c b/drivers/net/ethernet/microsoft/mana/hw_channel.c
index fb9f38f65911c..9cacbc76fc339 100644
--- a/drivers/net/ethernet/microsoft/mana/hw_channel.c
+++ b/drivers/net/ethernet/microsoft/mana/hw_channel.c
@@ -470,13 +470,16 @@ static int mana_hwc_alloc_dma_buf(struct hw_channel_context *hwc, u16 q_depth,
 	int err;
 	u16 i;
 
+	if (check_mul_overflow((u32)q_depth, max_msg_size, &buf_size))
+		return -EOVERFLOW;
+
 	dma_buf = kzalloc_flex(*dma_buf, reqs, q_depth);
 	if (!dma_buf)
 		return -ENOMEM;
 
 	dma_buf->num_reqs = q_depth;
 
-	buf_size = MANA_PAGE_ALIGN(q_depth * max_msg_size);
+	buf_size = MANA_PAGE_ALIGN(buf_size);
 
 	gmi = &dma_buf->mem_info;
 	err = mana_gd_alloc_memory(gc, buf_size, gmi, false);
-- 
2.47.3

