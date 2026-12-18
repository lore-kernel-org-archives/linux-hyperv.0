Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609020;
	b=eFwO2CzP4LdPq2xfvEuW5TcNIVEnkK0hIQ5p3SjWGQ11bFNipKJvnxJ1r0c4DlvCP3AZ
	 CRfZfhA1VzxfO1MGbuTJM/HmhUy9kDl9yoSrq+11hFbnQo5WKRyIM0y4rnLtcu8nLeOBF
	 wAZa5sjpofBzvWdksK0Ck+0qLrjZJ7qcp4el4k4tAu7ic/WaEcBOaXetZPkesK4MmUFRV
	 eq/L68QHuXdDZ3XZip15IJzS23PYYK2QlPMSt2Qj80q4lAja4t7CutVxyz7xwUXvqOoC+
	 +yAKJZiOUlI4xtTNZp7Bw4dDmK5TBlifMVHffe7eZsNYhl0WQzDKnWOPuJCrcb4KXtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XFnbBrLOg6vyViIIHi3m/XmiLF4ydU5lKndiyKbac+Q=;
	b=hBGKi/anJZpzGnQfD9lkovoAICyBcOP7I4R9Xy8iS5z9jUEmHnvxp54pxdpxqB+sSNlk
	 9DMkBzZNEz0zs5FirUCT8FA334CK7Ds/Ls39H7YKx7G2C/vQrNgWGThyuUFMnbnZ/C/d/
	 nwT1ONOe4h+EkzGNsfd0BEWkq8ZehxX2ElwcSAWaYtDBySe0SFsulCw34qBBE1xpMfSRt
	 oYut4xukFi14KYdg4ne5d3ZYny9lgOg/uzp4xyU02obZ+eEPY+XUnodbE3yrK4qbRGE/u
	 b9thN8K5lEzhqbOdQKFBtpBAPvZzrQK/vYoymlF6C44ofLv1Jqcs0PclVkvAEe3Rwlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=pqdCi8Js;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9190E606A32F
	for <linux-hyperv@vger.kernel.org>; Fri, 18 Dec 2026 15:50:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9190E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=pqdCi8Js
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so2419887a12.2
        for <linux-hyperv@vger.kernel.org>; Fri, 18 Dec 2026 07:50:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797609019; x=1798213819; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XFnbBrLOg6vyViIIHi3m/XmiLF4ydU5lKndiyKbac+Q=;
        b=pqdCi8JskcshE8Zs2vScOIFDjFpTYLhmMVbFug/Zs6TzeEqqsplwame/BAF/dDPoYX
         uW9jwqKQI+uqyvHJyMq3eKqr9o//3xH/OzI4W5qill5kzBfxl4Kl6haCcvCX3DzsVIjc
         wYGmYprJc0IGNjQMg1PJ37dLbrPKHJn/gkAStur4Cqq1NClZQJcsn/YuqTN7hFPY7kUY
         4oCuKh3RZTiOXQ+9ghmgEX0VPeVqAtjAu5estl6wY/uZ9p2a5htjH6IrJdzOQM460hGt
         LTSwHruR+7S8PR43DSLAqZE/pjMzuOMv1eXrB44EwgBTYG0nmmrLrAPooRq/K/XjQS74
         dl8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797609019; x=1798213819;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XFnbBrLOg6vyViIIHi3m/XmiLF4ydU5lKndiyKbac+Q=;
        b=YHZKSE+8IyX4Tl2SvIuDxXNPP4EOh5v/9oOwAJ70MZZf7lW0zqbGiyBCVeA+LFMF1/
         yqLmy10/yA4zO/uLzbsu6Iqxr8YXdoEBuk2WR8ILho9x0XbmcVP2A6XGWnO+MHQq1hKy
         YN8lrc/89XmzhTOPTSUW2MVrtoPK0AzEtuuRBu8ThKaYm2IPc58mZgxlYcvKrcHItsBr
         An/JwrIe966SjgXXk58a2ee1gUxEWobgiKB1dS3fl0lMK6y4LaU+1lZbMXQO4GqSH6DG
         kloAQ3ojSDMVWxVJauyqTKW2gPgCyOM0enLFvEaP7xSaHPoPJk/M7hjoW7GGds5cZvVS
         TG3A==
X-Forwarded-Encrypted: i=1; AL+hErGofVwHdV4pUPyzGf6EvPAkfAzn3dwRDnY9XJ16FvTLS+xUOBzQ9vP/iczgwf83lBSLERYVcgWz3t7fnaw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjzz1vRIZhVIE0rmVHabWuDRViA3jgiaItcjzahk/oC83fLLr1
	eEzrhmGgDG6joYJWAmJrVM5wRhsbYcxjIbkgFxDoTa4HHj8wSa38Q+t2ioOQ/EtETw==
X-Gm-Gg: AZFdTZddawjUdODO+KlNDY4HUNq6IZb8aSfx3ij+qzD4CsjPfqUpJiuUurt3tHuw/cx
	ZfzBJhUqz+PYPd/diEd0i4UmeF/X3NZX2mPxRvtaQmjLPHSTjuMahi6ba4G9rimfL/s4KPD2ADv
	0oo7zp5VjKOm1HcN9iSxUAGwCFO5mV1/UL1LiMaa8ytgr1iSPhWR0p7NhN+C5ExoHHSJx6xlYio
	5y6uUczrZXPyPsnL+KV2uoyNvdTllOm7SP+ib4y/C+7hqLRDZm5SH+nXxKf3gzErAglR2f9Qv6c
	ycP2iOm65ZBV8VO8C9/MwuX+DSn880p6wjPv4RzYDnbM7W/BpEdHAgF7YID3BUxI2VLnwPuBMM0
	qKzaugirj7zJQ1qozovcbhJcMgOnmsejaAB47dDMjTAyQKI7ffKWkfuoZBjq66SYh28JuhlENIC
	UeqIyDMW/wARYj9AgNmRqO9vbDzicVAmPixLoqX1qYs7AQDyRIy1dJqR0fe7PFIjxr5D2+7DzWA
	KsfqHE5q5yIYzQIx0CZO2hcqPByFoWiCw3CsJXwoQADdynPVwAsG2/D9KTlWJL3/i6AVoX8Op+4
	uJlihy8D5ktrTtyJKkKbViV6sh8+QqJ/u/xIOYqGvsnxoOt66FurSWEB8qVnbhPuiCBj/+2g0rY
	7Me6qyLgDkkQ4QhXycGolyn3X/Z4CgQqT0P1YZCvlIk1tVWVktS29lpbQVDvzf2b1I9EeyzMGpx
	MNVk10/2b/KIq4AZ68o1z+cQbZr+wAmTFdDooPCRZtB2W0F/6kkvHPpzPxM6/7EdZEClegFGcfy
	BXm4dv9PKKYaazUrIPpi8OFbNivvv3D96qcguX4WNUP5KXoPShfo3Bqlw0xc8mojodaxRUvmY3X
	FN2vYf4cwwnLJDn0xU1S63PLFylQlvlpD8k=
X-Received: by 2002:a05:6402:50cf:b0:6ba:128d:24c with SMTP id 4fb4d7f45d1cf-6ccb0239747mr1723195a12.34.1797609018812;
        Fri, 18 Dec 2026 07:50:18 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8fe82325asm3317506a12.13.2026.12.18.07.50.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:50:18 -0800 (PST)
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
	ernis@linux.microsoft.com,
	stephen@networkplumber.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 0/2] hv_netvsc: fall back to one queue when a sub channel fails to open
Date: Fri, 18 Dec 2026 16:50:16 +0100
Message-ID: <20261218155018.993217-1-julius@bairaktaris.de>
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

Patch 2 records which sub channels opened and falls back to one queue
otherwise. Patch 1 makes the channel count and the NAPIs added for it
agree wherever the count is lowered, which the fallback relies on.

Tested in a Hyper-V guest (WSL 2, 16 vCPUs) on the WSL 6.18.58.1 kernel
with both patches applied to its hv_netvsc, using fail_page_alloc limited
to vmbus_alloc_ring() during an MTU change: 6 of 15 sub channel rings
failing (3 runs) and all 15 failing (3 runs). In each run the device fell
back to one queue with every RSS indirection entry at 0, only the primary
channel kept a ring, ethtool -L combined 16 worked right away, and
ethtool -L combined 1 then left one RX and one TX queue; no warnings.
With v1, the same 6-of-15 case left 10 channels with a ring
behind one RX queue, an indirection table for 16 queues, a channel
maximum of 1, and 16 RX and TX queues after ethtool -L combined 1
(3 runs).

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

v1: https://lore.kernel.org/netdev/20261114220358.5429-1-julius@bairaktaris.de/

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (2):
  hv_netvsc: delete the NAPIs of the channels a lower count drops
  hv_netvsc: fall back to one queue when a sub channel fails to open

 drivers/net/hyperv/hyperv_net.h   |  5 ++
 drivers/net/hyperv/netvsc.c       | 54 ++++++++++++++-----
 drivers/net/hyperv/netvsc_drv.c   | 88 +++++++++++++++++++++++++++----
 drivers/net/hyperv/rndis_filter.c | 49 +++++++++++++----
 4 files changed, 164 insertions(+), 32 deletions(-)


base-commit: 3e1ea6f1406fba17c026b3acbd5998edcb7c7240
-- 
2.53.0

