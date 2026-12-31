Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798745634;
	b=r6WYNasGaAJQbcURgqGvMdGuKKxfSqJhvXKAa6krfJYLJtc3EjKljnWHGOntIb0te5Wq
	 Lu06XknLtExZEIUK5CiUln4Xmp4nt695WXCn1g6J98UOM4MN3oOKYVDr5+3CuumWPfY5x
	 2cxwRwFtLZLAzgdN6wvM1YJiMEjWorcmCcYyEwsMV2ugo8GpcK6F+7736kkaHu9adirrz
	 uB60kizVicR75rMksvd816LrRLa7aKH42KvhIN8E6jNVgZQFicmD8SOYVP5S6ohjslnXa
	 fQ3pLxn+j7mEHMCRXxOOpjPKO4dwuw0g2KgEvFg5sHqTVSeIfgsNM3gvtPz27C5a3YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798745634;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eWU11mPKStJ5LeKaMKYreGE+tRz2suLKvuwWra9J0lA=;
	b=VQqtIi1+y7q8yaGPvwVExCupgL4kWYHf+frfboVHelhAKd3mxIOfKMRMVnXU/bT5C+Ud
	 oFJ2+u+1RUTuTCj1mSOyWYG4a4Ha6QdQhAEs8aWCEbWWH4d7ZF169h9DXrlll4hlxkEM8
	 jNjwwL3u0CzpJDlSAFG3IbYtNQtVKS2XeDLGLr9YK8rXK8ane7H97ZUeaI1crF8Vx/0MO
	 xYPeWfgt03wFqwiuzeSCf6YkRuSlljKULgTBfgbD0oBwvOeU7t825r1TppV9LbEHlKt07
	 EC9w5VBLO4JllE0nAVagYFxlqNRIGXGWV1W9pv+Tng9B03YpjAMsaVCkt1F8zuQqCaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JiFJ5PCr;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B444606A684
	for <linux-hyperv@vger.kernel.org>; Thu, 31 Dec 2026 19:33:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B444606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JiFJ5PCr
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3bb7f66702fso3836719a91.2
        for <linux-hyperv@vger.kernel.org>; Thu, 31 Dec 2026 11:33:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798745633; x=1799350433; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eWU11mPKStJ5LeKaMKYreGE+tRz2suLKvuwWra9J0lA=;
        b=JiFJ5PCrR90eJq4K9wOhackDiQ1ybyFOZG5qiipcsMLqZ1qUKXqa8B4RZadXBARqvq
         lhU1K4izNGM/nwwXoLU/CCkZ+f92Pd/l11BIjBKCuf0cCyGQpjxTT7Xe1i0ckQT+T/4i
         GzKyuPwL5Df8GIgIlW1TgDdKtTeKHWyjdaF5UpCT3BHe7gas18X1u/3TkLurypLVQ0ED
         ZYRpteLrgYePOkqZpHKKX2+JuXf9fuF5CIYxeNiA7+12CCPf8TSFbNsfP557Ov/MQW+v
         eGTzc8SlR5Nf1mlNPCXQvOYwEUcXhAIxGMCqcN6gekO1BSfh/KxMBwils7Imo6VgctU9
         sSVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798745633; x=1799350433;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eWU11mPKStJ5LeKaMKYreGE+tRz2suLKvuwWra9J0lA=;
        b=eBH1lYYVZhJeMKz4rFz2m9PemvCN7rU1JyLJyebjOYJ5fQrO5HMDUCZPDD15zOaaTC
         hd9MQWtVdwVUoOlIGQ5rWESyVLKpjnFEHzO4mP0AXBifKzNvaRUHoDeBc6uoJbssFKU6
         nV0n3+6opyuqmBZm3Lk7gtncddOZEvf+WqXTLrH1AZd6B6n7ikjXTrqnl+esLX04vTU4
         PN7+00lwQ0yrkcYcH8UAs/dnXW5MZdBjXFbS4RSsj+JA/i4hi9M+Vg3+m5tbu0wplCyP
         zHHFj7D/HQKlRiE81FC9w+OL9zw6nNp43Zmp830RG0EyHJUIkZZGbzP8IXvDhHfVx3Ft
         ouHg==
X-Forwarded-Encrypted: i=1; AL+hErFJy1NgoUGcDMd4LrlfhoyxpYc3gV2G4KOr9eKcfoWvPn6Gr9fQgZGDl+j8NEeHdRMQpehqxQJ0JoaRsK8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkNQVEDmoJRzbJ3hcO/8q+GAfDuqB0yX2566xQVzpmsDwxxQbC
	p+s3Zf5+imJMRPmgscS8XKb9JEAotwgHGIFBr50QCpog7nSpw7gjMA4u
X-Gm-Gg: AZFdTZciL7FLWg7wLW0vb957X4v+5NqdjHkTTD314WzqS6cYcGbU22T8U/zC9xgwHJG
	T1HyXx7G5vE07vqV2jAZ5vhzSvVwU1QaS75k141mKD7E4eVWymC/0y120/sd3XR1jCRSQHeXQgx
	SFL9rGafdNQ8odpP0MIWbWEZe+wEg/noYQ7QiWBxG52QceBBgh/D9RCNVewn6k589nFpDxwi14u
	QMzhHuCPF9WjSCOmtILeBZwgqbz+h1ss3XEtf5hgXThgVU7//92zQZNiLziaLMmrRh5Hs59kTD8
	W4ooNVft+Zmt8V2jPlxkq4mC2cKLpvtUy6LBYaiBMBQjFNVyxGMRjRhQbdYksV2z0J7bw1COHB4
	7yuHOe8qYgGWJ7bJ/BXlqNaOZJqXJY2YC+wFhT7/xHeZ1GyifKUajnzZEP+MXryRBoNEuSBHFWP
	N0ZnddjVaG+f9eJFoTO5JD6CW4I+XzLBkpU5J3VN2q3OhbUvDNUJTqWKv6LlA0gtu9k5512UXrS
	2M8Gut+drEoZdDVCtpYwuREA9vs4Y0p1dTw4go7nZ7ZegGhCtPvsfyGa/I7WB9cA1+itSttCEQ5
	Co28Zg3QXzXX01PjXIe3ZHNrlztQfqVwaGzohO/gpafzrv2BHINOXjENpFQ8qNlp09QAhf2QoX6
	nOARzaOW3
X-Received: by 2002:a17:90a:d443:b0:3bc:78ba:c891 with SMTP id 98e67ed59e1d1-3bc78ca215fmr10947517a91.21.1798745632472;
        Thu, 31 Dec 2026 11:33:52 -0800 (PST)
Received: from localhost.localdomain ([182.69.132.232])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6fb3441asm60595243a91.5.2026.12.31.11.33.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 11:33:51 -0800 (PST)
From: Arnav Garg <gargarnav2007@gmail.com>
To: sgarzare@osdev.it,
	bobbyeshleman@meta.com
Cc: mhal@rbox.co,
	decui@microsoft.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	stable@vger.kernel.org,
	netdev@vger.kernel.org,
	virtualization@lists.linux.dev,
	linux-hyperv@vger.kernel.org
Subject: [PATCH net v2] vsock: drop the transport of a failed connect() in listen()
Date: Fri,  1 Jan 2027 01:03:41 +0530
Message-ID: <20261231193341.8077-1-gargarnav2007@gmail.com>
X-Mailer: git-send-email 2.50.1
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

If connect() fails, the socket goes back to SS_UNCONNECTED but hangs on to
its transport. listen() is fine with that, so you can end up with a
listener that has vsk->transport and vsk->trans set.

The virtio receive path doesn't expect that. It skips the transport check
for TCP_LISTEN, and virtio_transport_space_update() uses vsk->trans as a
struct virtio_vsock_sock as long as it isn't NULL. If the failed connect()
went over virtio too, no harm done. But on a Hyper-V guest vsk->trans is a
struct hvsock, so a loopback connection to the listener takes tx_lock on
top of hvsock::vm_srv_id. That starts with the local port, so the lock
looks taken and the CPU gets stuck. Any local user can hang the guest.

Drop the old transport in listen(). There's no need to call its release()
first, an SS_UNCONNECTED socket never got connected so there's nothing to
shut down. listen() after a failed connect() still works.

Fixes: c0cfa2d8a788 ("vsock: add multi-transports support")
Cc: stable@vger.kernel.org
Suggested-by: Michal Luczaj <mhal@rbox.co>
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Arnav Garg <gargarnav2007@gmail.com>
---
v2:
 - just call vsock_deassign_transport() in listen() instead of the full
   reset, no new helper (Michal)
v1: https://lore.kernel.org/netdev/20261230082915.47911-1-gargarnav2007@gmail.com/

Tested on mainline with KASAN and lockdep, using a small fake G2H transport
that copies struct hvsock and hv_sock's init/connect. It still crashes
without the patch and is clean with it, and vsock_test over loopback
passes. I saw the original hang on a real Hyper-V guest (Azure), but
haven't run the fix there.

 net/vmw_vsock/af_vsock.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/net/vmw_vsock/af_vsock.c b/net/vmw_vsock/af_vsock.c
index 4d37980f4..d755c3361 100644
--- a/net/vmw_vsock/af_vsock.c
+++ b/net/vmw_vsock/af_vsock.c
@@ -1989,6 +1989,11 @@ static int vsock_listen(struct socket *sock, int backlog)
 
 	vsk = vsock_sk(sk);
 
+	/* If a transport is inherited from a failed connect(), drop it.
+	 * No point invoking transport->release() for unconnected sockets.
+	 */
+	vsock_deassign_transport(vsk);
+
 	if (!vsock_addr_bound(&vsk->local_addr)) {
 		err = -EINVAL;
 		goto out;
-- 
2.50.1 (Apple Git-155)

