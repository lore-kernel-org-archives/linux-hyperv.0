Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460869;
	b=bZfgWEkGtgi7kbBLPwXRktGGVGGmMdhGWJnMqZQNsiTqI5ZhAUGbiVqJ+lJbDnAhrPhQ
	 0iWFEjetJOsYX0K8OcqKu9aPZNhQrkp+ywSNYdSHhP8GlKMUiw0D/bClOzTb9QGoMyVIN
	 mDEBX5zYchUKmr8rhyGjQkHcYg3OpuIsFsbzJP47OV9heRMm/tBFwHYtJU6ZvEIzhKpF7
	 t/+SoxdGO8rMxBM6udXUrEuIIr9ludCjtHFpkl/tpC7EllFBN7Pvy8aWlJSapAdPqsrXt
	 ZBv9UPvUcnrTyY/Nf/EMMaZjH0lpu3dbdcHI32ymBhumvMB6kRKPzuj8QAB98o/Ya8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460869;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Spam-Status:X-Spam-Checker-Version;
	bh=mviH9+ypXSwQZa2+mQDoLJiQd7jnUzgQrfhMm8SKY8E=;
	b=EZ0vhYP6Sy7llJhOgP40JrhXRT/pIekQOrzQWSrLP2kG0OA45ZcfHDDhaYrv4sMWkKRg
	 E7luhNL3tJoKp29P0IR86WfsddU512j7MiKRodcFr8ilKxAQxaSS6RzFr+kXtD9ig18u4
	 2IkN9aFnoPfyxK0AfabXz89HiVawb3jtTd99b5m8eI9vQOoU//IMkX7Vg4L2RsneMutXt
	 M9CiAcUqZG/Icx/eFJD+ljKZTfgbVRVygCa6VDCqVU6BZXIIUy41sK9ICjrQGzt6alLhN
	 Cu5KNOEQvkczS7SdFpgEglm3PwAX6kTeb09J9ieDf1yAn+N6YcsguDmFrlwcfHdvJiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=V0ElGV32;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D1E20606A31D;
	Wed, 16 Dec 2026 22:41:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1E20606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=V0ElGV32
Received: from mrdev.corp.microsoft.com (192-184-212-33.fiber.dynamic.sonic.net [192.184.212.33])
	by linux.microsoft.com (Postfix) with ESMTPSA id 11E0F20B7169;
	Wed, 16 Dec 2026 14:41:07 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 11E0F20B7169
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797460867;
	bh=mviH9+ypXSwQZa2+mQDoLJiQd7jnUzgQrfhMm8SKY8E=;
	h=From:To:Cc:Subject:Date:From;
	b=V0ElGV32fmw8PPSiSZeF8BwBdjDidI/V9QQwuXI/UtLyR1vIdhjlwtPJpgSiBxopK
	 KRV50HkuenLgqHixNhAmPVED+HZWdxIMmbYvrcNkqcB8sSKRTdxV1dsMCJ2UNFeR+g
	 kHgGQrDgTvqS88V6kTFs2X3G/+6574pCA+vQXH30=
From: Mukesh R <mrathor@linux.microsoft.com>
To: linux-hyperv@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	mhkelley58@gmail.com,
	kameroncarr@linux.microsoft.com
Subject: [PATCH] Drivers: hv: Remove loop from hv_do_rep_hypercall_ex()
Date: Wed, 16 Dec 2026 14:40:47 -0800
Message-ID: <20261216224047.1992027-1-mrathor@linux.microsoft.com>
X-Mailer: git-send-email 2.51.2.vfs.0.1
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

While a rep hypercall on HW confidential VMs (aka CVMs) returns back when
timeouts occur, on regular VMs it returns only on success or failure. Upon
success, the rep comp is guaranteed to be same as the rep count.
So remove the unnecessary loop. Since, historically a loop has always
existed for the repeat hypercalls, add a WARN() to catch any issues.

Also, nmi intervals are rather large, in seconds. Any hypercall that
is stuck for that long is unacceptable. Remove touch_nmi_watchdog()
to catch such bugs.

Signed-off-by: Mukesh R <mrathor@linux.microsoft.com>
---
 include/asm-generic/mshyperv.h | 16 +++-------------
 1 file changed, 3 insertions(+), 13 deletions(-)

diff --git a/include/asm-generic/mshyperv.h b/include/asm-generic/mshyperv.h
index b2cc84a18eee..a1a4fe071707 100644
--- a/include/asm-generic/mshyperv.h
+++ b/include/asm-generic/mshyperv.h
@@ -152,24 +152,14 @@ static inline u64 hv_do_rep_hypercall_ex(u16 code, u16 rep_count,
 {
 	u64 control = code;
 	u64 status;
-	u16 rep_comp;
 
 	control |= (u64)varhead_size << HV_HYPERCALL_VARHEAD_OFFSET;
 	control |= (u64)rep_count << HV_HYPERCALL_REP_COUNT_OFFSET;
 	control |= (u64)rep_start << HV_HYPERCALL_REP_START_OFFSET;
 
-	do {
-		status = hv_do_hypercall(control, input, output);
-		if (!hv_result_success(status))
-			return status;
-
-		rep_comp = hv_repcomp(status);
-
-		control &= ~HV_HYPERCALL_REP_START_MASK;
-		control |= (u64)rep_comp << HV_HYPERCALL_REP_START_OFFSET;
-
-		touch_nmi_watchdog();
-	} while (rep_comp < rep_count);
+	status = hv_do_hypercall(control, input, output);
+	if (hv_result_success(status))
+		WARN_ON_ONCE(hv_repcomp(status) != rep_count);
 
 	return status;
 }
-- 
2.51.2.vfs.0.1

