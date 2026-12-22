Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797906001;
	b=YkzYxMurETUOSJiWF1IjmnDFmNUTER5T31S9vItR1EjfaAx7CTLSatMPsF+RJhyv/ccU
	 EfM4AGqnmVezUzAgCVo8hbuReJraII9uGua5HQPMc6kqCjjFZiCqd0iMNbD01pOiW02X4
	 JiswFYwxZ+NcdLLsiRwcqJLzWgRQjbtaDNCrQB+y/Y6mZZpqsnp1jOc+ctqw7K02GoUO6
	 BUaQTDX8HtvbNVooKvtk5Wi0wrnIw6VL5smgwASLrpvXX5xAuTP4rIuqFNNAtvsrfeYC6
	 Lp3SCwDU/XJ1R7/ZOTkGsuXnnhWUfXsOc2G6XyKkKDXeG28PZHcj63K7zPuDswIFakA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797906001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aXC4omqZALV+A+PbKzb9HzPzTN+fYgYf7maqDTnbkT8=;
	b=rjBPyJC2voVtoy9cILwsvtk96ZgVq8J+zp3S7RM3CQF7tcJw2g10u2QdKrQ04lFEX7VD
	 Aw4dC0UONsztdqDh55xRyT+ZGUaQKQZnTRtXnp3n5hzmB1X+OjDGnbEPOkaGkCOdwPfat
	 hAESvl0t9sDhrE0pZnPRMJftUFMyH/MQsQgVxhbC9kgRN+NTQZ+/2crfXDg8RBzJvAfI8
	 3w/rx77u9QhiMrBZyJ0zfQFDdvSrE1/bEvYRBzjBZ5kYF3B5abvXXMO8G9Vl7Ksu5HDwL
	 1sp61imQ8jZeP0bGHxcX0MaL1AHSOQ4Dav1wqzFh1pX9Fe4aBnBHK1pel33ZjcOD7cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rfkRMM0k;
	arc=none smtp.remote-ip=209.85.160.46
Received: from mail-oa1-f46.google.com (mail-oa1-f46.google.com [209.85.160.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB009606A333
	for <linux-hyperv@vger.kernel.org>; Tue, 22 Dec 2026 02:20:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB009606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rfkRMM0k
Received: by mail-oa1-f46.google.com with SMTP id 586e51a60fabf-46556b9e02cso249664fac.1
        for <linux-hyperv@vger.kernel.org>; Mon, 21 Dec 2026 18:20:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797905999; x=1798510799; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aXC4omqZALV+A+PbKzb9HzPzTN+fYgYf7maqDTnbkT8=;
        b=rfkRMM0kwz9O9a4I5odLp1E9OMWZkn4JnAI49hEfKUIbF32Sc641B3wSN3aXoRVSn2
         dsNTgFfu/WYEAD41ymJGESWz1RndNTe+Ntgkqw+x/VK+4tuHJIrzHy/XzxKjd+kU4EjS
         wOeGIJ1oY12i4membiYzVbXP1khSD6hvEUrocjpPWCnJHuvNKCun0fSCj//s+1HF32Ig
         HwXCACBowM3EreXcUuI5wvoOMo48JgTyey/Zcm0/WasU+IG4nkkbzQgd97Msv3oPZhHS
         o0dpEjOWq3LM8833csh0eUjK43gcJVGN7cjHsv/KFOWqxE7kvkNoIv5c3KYeBIv6LOdD
         eNJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797905999; x=1798510799;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aXC4omqZALV+A+PbKzb9HzPzTN+fYgYf7maqDTnbkT8=;
        b=ShcIRGmfoNOjXdFbwWT9eRDlrLysT5sKTDB+enx/+K2xPvgwo2fSfnE4DF0g3sLO8H
         +6mJ2D/TFM47XniWtrzpXDPNrNgEdfuUk2cY5B75TtZnCD1R7PHDyAF6i2BtDJyo4Q9d
         8D2h3njnUzIK+yS48JWZhtI/+O/inHPvCbqFju5PMzJJ9Z8HxIxbKvySxfu4DKM7EFTF
         1Z6TljCTYN8UU2cWBAjEzA7v+ds8cyeMMmUgyr5by/GcrQGEQ9trJICjF9YYa19VemgA
         iyklDVRWZ9dc69X7YLXwpLqEIqJk7hm+5AFvTUMOSMLZkoXVI706GmKZx+3z5hQgLzFY
         N0xg==
X-Forwarded-Encrypted: i=1; AL+hErHEqn3eiw69h04ueWP40bJttpFHowweFMlxZ9vLnD6LdSkNEtHkxrebuclH5bgliAvCUk54nFhXnSQotP4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEleR+2XdG9worEquGG//MY+yqDZgQSPrK3SbRTPZ1i9gaeysdf
	lMXZBeAhCUOnnw2mjB5lAWRvAQzFTlCalAgNvJ3JaaevIYKGfSBazBUp
X-Gm-Gg: AZFdTZf95oyopShHdfXqJ2FiiNfChCAtx5xZaiY0kOKTHFjV/WDIS5AhmAKbdq8nN7Q
	KmqG75zidyd1OFsBs/XV27Z2hjWvUNFFFOyZENu8plYr9+muqMiealszF//2bfz7ZyXCk+r0tbI
	0gmX5r/W4M1nFfg8inkirLQl2O5T9ZD4SntOh/YZOkwmUDN8zdxCKT7Hmq50n+jaM++eSXXkaA9
	w4Kfl1qgTa0/3gN1B/IZBWU7m/wNirlnv+A3Lz+RdTFyTK6gu0Yl17VwNjti34SYP6v4JKLWCne
	yXlBo0FO8M9YDEzwJaUhorl+DePMA5YE5C7jT2n86SrW8ZBErWSryJwhL0+6s56irTDs+4q4U3e
	G3AGhGEdLPpbUy3xqwNHdlaCEHJhHXD2PMg3a1jQ3w/G/M8Qp3GhpJ67yP/J0LB2pCs9Zx3PXiC
	fIeUwD+00vz9BE9PPN2MzEnvM/e906BelXyDe4Pk8l7cCJUbSKpg3IYbVe2b6Qj+WPf2wWD8h4o
	CJITh5hZlauLcCODhkZV2peXg+b+VGVyPzzpwp0rIp0v10/+lLsKBfhPivx7f7r1ZCA8uEQ3P3G
	i85MEOG4wl74QLfCklPkImpzHX5L8RLIXz1CBSYJxp+E8BQ/CedOPJESRBd0Z55nu4fBR8wXDEI
	ovV9qqd9ZHBno65KcdJoJpZ+tIs5NjV/zaV5GoIWLiC5t/fiqPtZBtvpc6IUVuSE1/JU/NIjXrf
	QPfCtYHDnyqNEK
X-Received: by 2002:a05:6870:e126:b0:50d:1b3f:daf0 with SMTP id 586e51a60fabf-51a76d41363mr446343fac.15.1797905999650;
        Mon, 21 Dec 2026 18:19:59 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-512097ae65asm8448602fac.6.2026.12.21.18.19.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 18:19:58 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>
Cc: Michael Kelley <mhklinux@outlook.com>,
	linux-hyperv@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] hv_balloon: Disable the channel callback while removing the device
Date: Tue, 22 Dec 2026 02:15:04 +0000
Message-ID: <20261222021952.1156521-2-oss.patchbox@gmail.com>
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

balloon_remove() cancels the balloon and hot-add work before it closes
the channel, so a host message that arrives in between queues the work
again. The work then runs while remove frees the hot-add regions, and
it sends its reply on the closed channel.

Disable the channel tasklet around the cancel and the close, as
balloon_suspend() already does.

Fixes: c51af826cf06 ("Drivers: hv: balloon: Execute hot-add code in a separate context")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
Compile-tested only: make W=1 drivers/hv/hv_balloon.o on hyperv-fixes
93204efc930b (x86_64), no new warnings.

 drivers/hv/hv_balloon.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/hv/hv_balloon.c b/drivers/hv/hv_balloon.c
index 39c1b793a893..1f4ba43767f9 100644
--- a/drivers/hv/hv_balloon.c
+++ b/drivers/hv/hv_balloon.c
@@ -2017,6 +2017,8 @@ static void balloon_remove(struct hv_device *dev)
 
 	hv_balloon_debugfs_exit(dm);
 
+	tasklet_disable(&dev->channel->callback_event);
+
 	cancel_work_sync(&dm->balloon_wrk.wrk);
 	cancel_work_sync(&dm->ha_wrk.wrk);
 
@@ -2036,6 +2038,8 @@ static void balloon_remove(struct hv_device *dev)
 #endif
 	}
 
+	tasklet_enable(&dev->channel->callback_event);
+
 	guard(spinlock_irqsave)(&dm_device.ha_lock);
 	list_for_each_entry_safe(has, tmp, &dm->ha_region_list, list) {
 		list_for_each_entry_safe(gap, tmp_gap, &has->gap_list, list) {

base-commit: 93204efc930bd7e1d6c4ac323e77b7d1bd856023
-- 
2.56.1

