Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797711424;
	b=zf4WTOPnVsDV0FKHHYxGLw1kYCR4QLgInFNdLYDQHvIsu5sRp9EAGDaiQxwsOGkFLPNs
	 ZT4zfwlTO6/nqY78gt/LSArpJZQpVrWeIk3uRi1+Zr6LnLR8ClQ1sQrZB+QvkBGJqARHX
	 3CfscVnfAnFn51qywa3HGUNLYKufnWyB5NiywZWbDZZlmDQt0q4RUAppCKrZUM5yGG1sN
	 8F/JPVfLAGjRxZ/lSZr6R9WPhnkE3mzVTTmbWKM7n4x3WGTOOMVvHJPM+TXXUocnhB/Cv
	 jFeD0yMBPBfQWiFim5fX68AznzHSoYqgRWttpODEN5hQv+16ZAf2lSToMyZ5QRCUAFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797711424;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=76GAa9vpZA7AmqBxDnVb5hV1UQuENm+iAie+/BCm7hs=;
	b=O80n2iuC572QHfysdDl0Em+Ayh4ShBMgOze3+GmrRBJNMICeBMpBEgcsaj7fJgIpBZm8
	 iSMkYPCwzVClRaNbJm+UlQGQBLj1egChhBxlHqzFyiyukTC+2ThRrsjlCUkMkOzyIHZbL
	 Z3Xy4asJA/BYpvdxHzOtISmNUjXjSggegNoM+wNXy5F1KpyX9G/jHE9y0oSkkjgNbrzX+
	 Zbs747b0jlaFfopU4Y3D9xduTZPRkRCBb4G5baMNe8LYSPWDYQvbfdZ6gf9tJmEQfjnHj
	 //vbMegosgFdTJZ67jAv+bg6XxPm+runYKw9TSvKO4iLn189uUCMyzXy/i+azpq01ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=O38o0uSk;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1861606A32F
	for <linux-hyperv@vger.kernel.org>; Sat, 19 Dec 2026 20:17:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1861606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=O38o0uSk
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5235be7be9so431468366b.2
        for <linux-hyperv@vger.kernel.org>; Sat, 19 Dec 2026 12:17:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797711422; x=1798316222; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=76GAa9vpZA7AmqBxDnVb5hV1UQuENm+iAie+/BCm7hs=;
        b=O38o0uSko1o296cM+hXaQDuIu8qEc/l48wKCQXraNRFtfVUGDZcou1DOwq+OHQZLL4
         WYSCjXR+MTc3bwJNK7MEWrk+c8OsYV/UcvfexaAB1JkQGH3ouBxivK3WhkjQeFvRFUhX
         gPM3pB7lY7A3NWe3kWpegRvO+8HuLkQzjCGTbBu9oVCt/sJuIJ5sjmXf3r6WxgMmM7az
         W+4/zoeRF9JVp24t+DpgmyXYd2M+9PQOqeNs2ItueNW9uv3MU3GowxvVz/a8QdwW8qY1
         UL5wimUIrZIuGse5bK0RUReEN1KUmis2WWUPFi9iOkiVAYTbolqFaYL7IxvD3A/0pYPq
         Dchg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797711422; x=1798316222;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=76GAa9vpZA7AmqBxDnVb5hV1UQuENm+iAie+/BCm7hs=;
        b=u7KB0YHeFcHLo0ff2C/wRaOi78LccYj99ge6HbdIWnYEJNjgzhzNwJDSgW2mrJrydI
         Cu1MmSVVYEFMHqZFefdY8fOB++8vHy8Yx0JGjBvrvyiNyx6G29eCu5a3uQUikuuGP1RR
         +ZwL9ujt8/RRDSLCvRlUwnfVhLKqCjaByu61uycYM+kAqeOvjWl+z0SXIm7DQBplYQlx
         eOzccL7hPb0dU7JRAv7NMleHhtrb8HVljaN8Q2V+vB2AmFjvHlXUnbcIe6kzjHXcPDW9
         flNdEAbJosFPxL31Q9TQqRm157SpXKNhRyfjrQHkIuYeQXEaR1kX/GroMDPGScrHXjX7
         iUww==
X-Forwarded-Encrypted: i=1; AL+hErFr1MtmlfQXaEjkjlcK4HPQmVJHDq7t/hNScgV9jHXYTY9i8A4nVb3UHjEYcve4OSGjMIgCWyFLGJtgLwQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGJiW+uqS9DdunKzDFvvqBUYytnx02IKtD0p7l/zv6OlMep1Tr
	Ihh4M1YseGTPAZYLKkTDcKovf0S74UPSKlNuSwEsy9qCqTcIjgerVl0bC5+LkmHFmg==
X-Gm-Gg: AZFdTZeliImzS8viiRVV4rEIlUyTavQ6UNz7Z8weeCEmVl4TC0S0e/nMg1Pxu7b0nQo
	9jD4sWXEje8oMGmN+FeHojP9/a3buxnzldGNErsKHNTPG9grh8oQqRIfNiUfaNvNGUuZWrgsMwN
	EOlkfqFcOG7G6BWU0Tbc+0wQhxBMbVM4xR3QoK+wTbDg/vyB4qzJuh64QOfnsbPJsj9v0rd099u
	ztPQAFcYfaySIJCyMMgn/jXgJUCcAy0r7/iDX1ZBjj02lEDprRwaupZ99F6cL1J59WGSeyHOqh0
	Lua6URfeM8lMk6kVR09reSKMEJY9xy4jszSRTeI83KjFkFj6+3Rnh2HdnH3z2kwkj7gxEhl0Yda
	YVWsYL83jr6zWr2kLzulvL2ibXCtrEbPpI7JV+xeipG6kK9Zzxv4uQACQu6AtYcPDLgbmBuEDIU
	G4HMCh7Pbvd2Pzf20vhl/1tIdbYWNv5GQB89Yx6U1IMgCgGxskCneZcKGpYrXA8Oj1c3j9qaIaM
	iIE0iQS7QCmphsICjPbRwEcSmQUDjs8eCaifS0YZrRn7rOlOzin0xcWO/fsOogv3ZIMwp8ZMwJJ
	KwjdiddUFhWFBLTCMVnoEjzJDBWloFk6dDMxOhM3J/fIHZT13k0jjwdYXdPqw0K8/8gETRLlyaU
	3OVSLkRt9u7yfJS2nJfLSI7Q+aF0flUCRSljDIlH73RYbyq5cy3Re482tb4KQwBDYOgb8p/5GAh
	M5HFiC+PdrhBMsZiUq/JUL27M8YkJIGANfNO+atB/PFGY9VhXAjjmQJ5TKi9eN5vKd0dMojcok6
	yUQbbDDZdZS+FbZYQqnefpGPKbkPUDpj64duRyujv/qbnbI/MPui5xp+/o8kF8MnHskbMsEysJI
	59Pgrn3iYeAdlPpQ6SVipGVMDlSkd6ZTbQ==
X-Received: by 2002:a17:907:1610:b0:c52:bd88:642d with SMTP id a640c23a62f3a-c599c6e3f3fmr140773166b.22.1797711421955;
        Sat, 19 Dec 2026 12:17:01 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a633975sm58060866b.54.2026.12.19.12.16.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:17:00 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev@vger.kernel.org,
	linux-hyperv@vger.kernel.org
Cc: haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	bpf@vger.kernel.org,
	gargaditya@linux.microsoft.com,
	mhklinux@outlook.com,
	mikelley@microsoft.com,
	sashal@kernel.org,
	sashiko-reviews@lists.linux.dev,
	ernis@linux.microsoft.com,
	stephen@networkplumber.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v3 0/3] hv_netvsc: fall back to one queue when a sub channel fails to open
Date: Sat, 19 Dec 2026 21:16:58 +0100
Message-ID: <20261219201701.1672758-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

When a netvsc sub channel fails to open, for example when its order-8
ring buffer allocation fails in a guest with fragmented memory,
rndis_set_subchannel() treats it as open and the next MTU change, down
or channel change hangs in netvsc_wait_until_empty() with RTNL held.
WSL 2 users hit this when the host changes the MTU of the guest NIC
(https://github.com/microsoft/WSL/issues/41622).

Patch 3 records which sub channels opened and falls back to one queue
otherwise. Patch 1 makes the channel count, the NAPIs added for it and
the XDP program references held for it agree wherever the count is
lowered, which the fallback relies on. Patch 2 keeps the RSS key across
an attach with one channel; the fallback, which keeps the channel
maximum for ethtool -L, is a second way to that state.

Tested on WSL 2's own NIC, with the patched driver loaded as a module
on the 6.18.58.1 WSL kernel (16 channels), 3 runs per case. With
fail_page_alloc making 6 or all 15 sub channels fail to open, the device
ends up with one queue and an RSS table without entries for missing
rings, and ethtool -L raises it to 16 and lowers it to 1 again. After
ethtool -L combined 1 and back to 16, the host gets netvsc_hash_key. An
XDP program attached while sub channel setup is pending is freed after
an MTU change or after the fallback.

v3:
- netvsc_detach() drops to one channel when open_chn is below num_chn,
  not only when cancel_work_sync() returned true; it returns false when
  subchan_work was running and failed rtnl_trylock() (Aditya Garg).
- netvsc_drop_channels() also puts the XDP program references of the
  channels it drops, which a program attached while subchan_work was
  pending leaked on every path that lowers the count (Aditya Garg).
- netvsc_drop_channels() lowers num_chn before it deletes the NAPIs and
  waits for one RCU grace period for all of them instead of one per
  NAPI (Sashiko).
- New patch 2: keep the RSS key across an attach with one channel
  (Sashiko: all-zero RSS key after the one-channel fallback).
- Comments that repeated the commit messages are shortened.
- Rebased onto net 8873630a6911.

v2:
- New patch 1: delete the NAPIs of the channels that a lower channel
  count drops, and fill the indirection table once the count is final
  (Sashiko: NAPIs above the granted count never deleted).
- Record which sub channels opened in netvsc_sc_open() instead of reading
  the vmbus channel state (Sashiko: use-after-free in
  rndis_subchannel_opened(), false match on the primary channel).
- When a sub channel opened, set the device up again with one channel,
  which closes the sub channels that opened, keeps the host's channel
  maximum for ethtool -L and gives an indirection table for one queue
  (Sashiko: ethtool -L cannot raise the count, stale indirection table,
  opened sub channels left open).
- Set the real queue counts to 1 whenever the device ends up with one
  channel.
- Rebased onto net 3e1ea6f1406f.

v2: https://lore.kernel.org/all/20261218155018.993217-1-julius@bairaktaris.de/
v1: https://lore.kernel.org/netdev/20261114220358.5429-1-julius@bairaktaris.de/

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (3):
  hv_netvsc: delete the NAPIs of the channels a lower count drops
  hv_netvsc: keep the RSS key across an attach with one channel
  hv_netvsc: fall back to one queue when a sub channel fails to open

 drivers/net/hyperv/hyperv_net.h   |  6 ++
 drivers/net/hyperv/netvsc.c       | 69 ++++++++++++++++++-----
 drivers/net/hyperv/netvsc_drv.c   | 94 ++++++++++++++++++++++++++++---
 drivers/net/hyperv/rndis_filter.c | 54 ++++++++++++++----
 4 files changed, 188 insertions(+), 35 deletions(-)


base-commit: 8873630a6911df9962469a69b7f36a73fb1a27fa
-- 
2.53.0

