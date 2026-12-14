Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797289447;
	b=GeBlsigXNZwulXt8xITbYxp9dnLDFeQmr/pT5If/dGpG53zv6HhHvvV97yS9VNr/6jMs
	 J0aa16ykwif0wl7pyLvJl9KztSKhCUgk+5WTfNhMlI8oxcG49X8aSRCXGTt467/vXYqIc
	 BP525ciXIGQKIKuzXvECCRcSN7Bw0F3l9aMOvHcfDo+Xm+AezLK5LMEm16Ie4EAmtwpgI
	 qjkH5dKYX8YvR/itO7ZuyRQwAR8mRmSMwYJlm3nbTncmLgBRQOnT8MDCTDmHOH1OUO5PD
	 zgK5PajhWtQAAfyAHA0L9L0eTs9fqZyr59543abv3iH0ox/xW8ytqeta25SJMMWje2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797289447;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Spam-Status:X-Spam-Checker-Version;
	bh=Yj3rlzCvpNRo9ak4HWf6LHfnGsj+kvFQdxVp7Xh+sik=;
	b=DUwlZQANTafhgKBHa4nj0vmbW/qoR7QfCH+8o8N5CVGgAIjzAG9aSo9ADCaDao2wDp3Z
	 /pKpLM74fl4Tvp/RHcBUfMmGxNxB8bDlUCg0KgGn/1QrIrP6kqnbvnZPJfFM0XU9AIzae
	 F2+pK50QmCuwQuwBUpdbTy21QAwPPpCkyRRUPjtW07zY9WjeI+HgYb7lxpT1cZpbuaxeE
	 iOEekqkSgo5pVkaT6VaUehwPotaUvmrrDw0SjkYRXPsNMZYCS2pQpREPuYZG8zypvPRdB
	 EIM8FB1jCmyVnigN+0BZZAKa7poUg5FmRcv5ckYNryxRtmKOGD3jP6iD4OcDsM8WS9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=ZmlNoy+W;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 78A28606A327;
	Mon, 14 Dec 2026 23:04:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78A28606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=ZmlNoy+W
Received: from tdc1963028431.internal.cloudapp.net (unknown [4.206.51.9])
	by linux.microsoft.com (Postfix) with ESMTPSA id 63DA820B7175;
	Mon, 14 Dec 2026 15:03:59 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 63DA820B7175
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797289440;
	bh=Yj3rlzCvpNRo9ak4HWf6LHfnGsj+kvFQdxVp7Xh+sik=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=ZmlNoy+W/QARWnb3xzp+/tUpMzvNbn+hXSNWmKFm/epNUJss6K3kXGKqCJKrl7RBR
	 4PIdczH9gehs8i1Mk09SiOi6bkLfAtANunbAjZB6y79482+v4XFrkZZ17WDaxaa9vs
	 wydFUU2uqy/3RsIAqRvgJoDjFdo7z85rNZOR2sk4=
From: Kameron Carr <kameroncarr@linux.microsoft.com>
Date: Mon, 14 Dec 2026 23:03:14 +0000
Subject: [PATCH 2/2] arm64: hyperv: Handle hypercall timeouts in CCA Realms
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-hv-rsi-hypercall-timeout-v1-2-28251500a552@linux.microsoft.com>
References: <20261214-hv-rsi-hypercall-timeout-v1-0-28251500a552@linux.microsoft.com>
In-Reply-To: <20261214-hv-rsi-hypercall-timeout-v1-0-28251500a552@linux.microsoft.com>
To: Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
 Dexuan Cui <decui@microsoft.com>, Catalin Marinas <catalin.marinas@arm.com>, 
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Michael Kelley <mhklinux@outlook.com>, 
 Mukesh R <mrathor@linux.microsoft.com>
Cc: linux-hyperv@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797289440; l=2203;
 i=kameroncarr@linux.microsoft.com; s=20260918; h=from:subject:message-id;
 bh=JxjYY9XaHpBlrSTsZpRuwJSn49JnIccxVXmbQDieYvI=;
 b=N0jxJe6Ieyzn05IlXzDCYQgGsoiRuuWDwxNXS6bEJ6hx9EOgKtK9IschTftehiBNrvlOyicgr
 jfXQQ82E0CwC1x1iXYER0A/9OBSk/qnWbsca4r0b4YCO20L/UfBNIru
X-Developer-Key: i=kameroncarr@linux.microsoft.com; a=ed25519;
 pk=koyQZrf1YWnqoNpw6BC3YdQv4sDWYNgQ+5NFCk56aQk=

Typically when a hypercall runs for too long, Hyper-V returns to the
guest without advancing the guest's program counter. The guest
re-executes the hypercall after handling any pending interrupts, and the
hypercall continues where it left off.

This is not possible in CoCo VMs, where Hyper-V cannot control the
guest's program counter. Hyper-V instead returns HV_STATUS_TIMEOUT, and
the guest must reissue the hypercall. Currently, hv_rsi_host_call()
returns the timeout to its caller as an error which could result in a
BUG_ON(), etc.

Make hv_rsi_host_call() implement the same timeout handling logic as TDX
and SEV-SNP hypercalls. Interrupts must be disabled, because the caller
is using the CPU's rsi_host_call structure.

Suggested-by: Michael Kelley <mhklinux@outlook.com>
Suggested-by: Mukesh R <mrathor@linux.microsoft.com>
---
 arch/arm64/hyperv/hv_core.c | 25 ++++++++++++++++++++++---
 1 file changed, 22 insertions(+), 3 deletions(-)

diff --git a/arch/arm64/hyperv/hv_core.c b/arch/arm64/hyperv/hv_core.c
index b8eff75..f041a2f 100644
--- a/arch/arm64/hyperv/hv_core.c
+++ b/arch/arm64/hyperv/hv_core.c
@@ -29,16 +29,35 @@
  * Must be called with interrupts disabled, so that @hostcall cannot be
  * reused by an interrupt handler on this CPU.
  *
+ * Hyper-V may return HV_STATUS_TIMEOUT, then the hypercall must be
+ * reissued.
+ *
  * Return: the hypercall status
  */
 static u64 hv_rsi_host_call(struct rsi_host_call *hostcall)
 {
+	u64 control = hostcall->gprs[1];
+	u64 status;
+
 	lockdep_assert_irqs_disabled();
 
-	if (rsi_host_call(virt_to_phys(hostcall)) != RSI_SUCCESS)
-		return HV_STATUS_INVALID_HYPERCALL_INPUT;
+	for (;;) {
+		if (rsi_host_call(virt_to_phys(hostcall)) != RSI_SUCCESS)
+			return HV_STATUS_INVALID_HYPERCALL_INPUT;
 
-	return hostcall->gprs[0];
+		status = hostcall->gprs[0];
+		if (!hv_result_timeout(status))
+			return status;
+
+		if (hv_repcount(control)) {
+			control &= ~HV_HYPERCALL_REP_START_MASK;
+			control |= (u64)hv_repcomp(status) <<
+				   HV_HYPERCALL_REP_START_OFFSET;
+		}
+
+		hostcall->gprs[0] = HV_FUNC_ID;
+		hostcall->gprs[1] = control;
+	}
 }
 
 /*

-- 
2.45.4

