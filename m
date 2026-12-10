Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891852;
	b=fIZ5MenF8+TYj45/8spv1Brh0beab1DBKXL0ThMPgrfl8qrJJbG+7Jw8g1NvTOKW1Z8v
	 xbVPX56peWVTnV4FinmAAznBThzkAoDMJa6QbsUZOIBv7M7gLoBclod8Bf9IiZcbODeEl
	 CvkIKPrLK2+KOSfmQc3aqr5OztmIctSdlYzeJIfYcNrHbM0+vHt0/GKiQgDoAlqS7p7k9
	 KL3vqU5XajoyH7Y+dwtgYBGX6PDlyKGYOxo2UWYA9ANhJTCQIoCGgz2astd5puKa+atr8
	 PPGDDB9PwGBpGh/9vrQoOQouIvqZHluXJPT4+SQjsJXC6RBY/imcHtevK/N68IjV1LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891852;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Spam-Status:X-Spam-Checker-Version;
	bh=tQ9vIcaOy3j0ONpw7Y9tMcBbv2Vgv2CdkDDkkMZI8v4=;
	b=PCbN0KGhKmsdM306cuYMeBcNkDHpKDjGCPz9JFu9acBMWegG+irq9L8TnRD5YQQCkOFy
	 A0Vj1EACvcqCWgyrddfUI531pxfW3AdW62+RZHsXQp5p8zz9lIhXjDig55uq7D9oLQSUK
	 Oj2RIO1o5A4Kt7eddcOh+oADLxQVCyoCHotBZU08VLNNbc+iL1JvlysT2iISjW3WqPg9t
	 dZ1pN7egSo0vZwiS55I5ZwFlvUITsYisf8Wg/43ohvRfPQVb8u51C4XZm8NyhBdL4n3Q7
	 3EZ7uziZTpPG0BpMdJuMPoRt2hF/KDHqLiJ3Lm5GPy1UdrH/YlI3VZrLQ6S6xxYJyoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=YZi2Y5iO;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 843DB606A31A;
	Thu, 10 Dec 2026 08:37:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 843DB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=YZi2Y5iO
Received: from CPC-namja-026ON.localdomain (unknown [4.213.232.20])
	by linux.microsoft.com (Postfix) with ESMTPSA id 5ABE920B7167;
	Thu, 10 Dec 2026 00:37:26 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 5ABE920B7167
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796891848;
	bh=tQ9vIcaOy3j0ONpw7Y9tMcBbv2Vgv2CdkDDkkMZI8v4=;
	h=From:To:Cc:Subject:Date:From;
	b=YZi2Y5iOlv93w5a3DkDFrKzvgf6w5aJX4+/pkznFyrJmIc0cPzZShdRp0LIk4OesB
	 E3NYiAs8kEFWJnNkc3lAvsINMSi6Ks8QpPaUvDHUN/sNNW4v/0Mg3OvqsaivwonMWN
	 clpIBwXDPwdYe6P3BNT77W2WJNJCKkp6n7S4337g=
From: Naman Jain <namjain@linux.microsoft.com>
To: Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>
Cc: Saurabh Sengar <ssengar@linux.microsoft.com>,
	Michael Kelley <mhklinux@outlook.com>,
	linux-hyperv@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] mshv_vtl: Recheck pending work with interrupts disabled
Date: Thu, 10 Dec 2026 08:37:25 +0000
Message-ID: <20261210083725.430000-1-namjain@linux.microsoft.com>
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

mshv_vtl_ioctl_return_to_lower_vtl() checks for pending work with
__xfer_to_guest_mode_work_pending() before disabling interrupts, and
does not check again afterwards. A signal or reschedule IPI that
arrives between that check and local_irq_save() is missed, and the CPU
switches to VTL0 with the work still pending. The work is not handled
until the next return to VTL2, which can delay signal delivery and
rescheduling.

The generic guest entry code expects a final check with
xfer_to_guest_mode_work_pending() after interrupts are disabled, just
before entering the guest.

Fix this by checking xfer_to_guest_mode_work_pending() after
local_irq_save(). If work is pending, restore interrupts and go around
the loop again, so the work is handled with interrupts and preemption
enabled. Keep the earlier check so that interrupts are not disabled
needlessly when work is already known to be pending.

Fixes: 7bfe3b8ea6e3 ("Drivers: hv: Introduce mshv_vtl driver")
Cc: stable@vger.kernel.org
Signed-off-by: Naman Jain <namjain@linux.microsoft.com>
---
 drivers/hv/mshv_vtl_main.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/hv/mshv_vtl_main.c b/drivers/hv/mshv_vtl_main.c
index 4cbb17a2a6402..8b7c1e3ecd3d0 100644
--- a/drivers/hv/mshv_vtl_main.c
+++ b/drivers/hv/mshv_vtl_main.c
@@ -761,6 +761,10 @@ static int mshv_vtl_ioctl_return_to_lower_vtl(void)
 		}
 
 		local_irq_save(irq_flags);
+		if (xfer_to_guest_mode_work_pending()) {
+			local_irq_restore(irq_flags);
+			continue;
+		}
 		if (READ_ONCE(mshv_vtl_this_run()->cancel)) {
 			local_irq_restore(irq_flags);
 			preempt_enable();
-- 
2.43.0

