Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798809679;
	b=LTyirKlxHVPSKhlVD/8LXOjhtjLMIwfRnSJEc4mtYakkMmoM4apdhYc4ng0NQddBGebo
	 k0b1t8iznaWCi2xBBuVbjjletLT5JXVc5PlsbPoxUky8isneawTdNrW/eVxOkqhEQgL6V
	 rSmndx2IsaY2Aa++h6j0UW+xzeiT1AE8RXMHI+wGjxqVB/bStz+JdDcQEz5BW1e+R/VcX
	 4/s05+6LOLggqeQcdIuRIpVaQevFbvdSGS3heXTFLbldElUGacxmHjKq9fTpWXgdw2h3Q
	 oNDjGcFXnHPa9dNNzSoFXhw+xRerV2EQa8M8QRD/E6G9kBjOO2kbc2NiSZLRQRrmktg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798809679;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=jmNRv+4JJekAYI2ra29OshTnXSmHtfB+BqQVE05QpjI=;
	b=Okk3KscLxTV/t2XqpzTtGtK+mF56gUxqxTvrwWsuOJnFoTW5YxAuaJiH/sSoRBk/FAMf
	 KmuWx9bZFflGwTGJnGvbRtt8VpvyNqicnTbpHNE4xN6zqytR89aeT7AwB+gTOcGq94tn6
	 X0RrKrkCvjC5VQz3LCdUpcF7MFsYYkYdxijOTy9ZFV3FpGQQQ9GZZGOM2c4rooYgfBx5C
	 o2svIzWYYpiB0+dfAlOpcKFNyJy3vsR99M84Uo9qPKQlUPIKzh9varrToXJaelYVufrRa
	 0ygbDOV1lSzTAGqQ0BttaC4ZdUYznjYmFvHBxhZf4rKB8X8DTM6uyYE0L9+KlrF5GBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YCpkh4FF;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43591606A31F;
	Fri,  1 Jan 2027 13:21:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43591606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YCpkh4FF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=jm
	NRv+4JJekAYI2ra29OshTnXSmHtfB+BqQVE05QpjI=; b=YCpkh4FFj34YPnR4Iv
	jYe2U0KrUyR7RwJe9zcm5s4Hth5jWONjdiHV9XG3Rje2TwF9FzSwGbG6TeoAkMPF
	On7S8uUgIdLIqTXR3sGuXhxBace4Z9AmEoVKQ2V7fdP7Ufe1CpxRoQwuPULwcPQ8
	kkI3cZFqlGNSLZSy15tiNsLgM=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wDnrxUaqDdrJe5BUA--.3396S2;
	Fri, 01 Jan 2027 21:20:27 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: stephen@networkplumber.org,
	shacharr@microsoft.com,
	linux-hyperv@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] net: mana: initialize EQ fields before registering IRQ
Date: Fri,  1 Jan 2027 21:20:25 +0800
Message-ID: <20270101132025.3169483-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wDnrxUaqDdrJe5BUA--.3396S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGF1rZryrCryUZw15ZrykGrg_yoW5Gr43pr
	4Fg34jkr48tF42v34jqws5XF15Ca9Y9F4q9Fn7GF43ur47GFn7XryDGryYvrs7Zwn3W3WF
	yF13Za9xJF1DAFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UfwIgUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7RvYKWs3qBu7pAAA33

mana_gd_create_eq() calls mana_gd_register_irq() before setting
queue->eq.callback, queue->eq.context, queue->head's initial owner
bit, and queue->eq.log2_throttle_limit.  mana_gd_register_irq()
publishes the queue to gic->eq_list via list_add_rcu(), making it
immediately visible to mana_gd_intr() on that MSI-X vector.

If an interrupt arrives before queue->head is initialized with
INITIALIZED_OWNER_BIT(log2_num_entries), mana_gd_process_eq_events()
computes a non-zero old_bits against a zeroed EQE ring, fails to
stop at the empty-ring check, consumes up to 5 zeroed entries,
permanently misaligns queue->head by advancing it before the owner
bit is ORed in, and rings the hardware doorbell with
INVALID_QUEUE_ID.  callback, context, and log2_throttle_limit are
likewise uninitialized when the queue enters gic->eq_list.

Initialize callback, context, head, and log2_throttle_limit before
calling mana_gd_register_irq().

Found by LLM-assisted static analysis.
Compile-tested only on x86_64; not tested on real hardware.

Fixes: ca9c54d2d6a5 ("net: mana: Add a driver for Microsoft Azure Network Adapter (MANA)")
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/net/ethernet/microsoft/mana/gdma_main.c |   11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/microsoft/mana/gdma_main.c b/drivers/net/ethernet/microsoft/mana/gdma_main.c
index ab942d5bfe05..5dc5ab0a4939 100644
--- a/drivers/net/ethernet/microsoft/mana/gdma_main.c
+++ b/drivers/net/ethernet/microsoft/mana/gdma_main.c
@@ -1071,17 +1071,18 @@ static int mana_gd_create_eq(struct gdma_dev *gd,
 		return -EINVAL;
 	}
 
+	queue->eq.callback = spec->eq.callback;
+	queue->eq.context = spec->eq.context;
+	queue->head |= INITIALIZED_OWNER_BIT(log2_num_entries);
+	queue->eq.log2_throttle_limit = spec->eq.log2_throttle_limit ?: 1;
+
+	/* Initialize EQ fields before publishing queue to gic->eq_list. */
 	err = mana_gd_register_irq(queue, spec);
 	if (err) {
 		dev_err(dev, "Failed to register irq: %d\n", err);
 		return err;
 	}
 
-	queue->eq.callback = spec->eq.callback;
-	queue->eq.context = spec->eq.context;
-	queue->head |= INITIALIZED_OWNER_BIT(log2_num_entries);
-	queue->eq.log2_throttle_limit = spec->eq.log2_throttle_limit ?: 1;
-
 	if (create_hwq) {
 		err = mana_gd_create_hw_eq(gc, queue);
 		if (err)
--
2.43.0

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3

