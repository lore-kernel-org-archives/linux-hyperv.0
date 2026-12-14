Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797290732;
	b=dc2hS78Vz2Pz/wgSAKC/ug+ai0rBycHuWDgLl633GiFRW/MeRQsCeAXJw+Ldn70awqHz
	 EZW2YBJ77T3eC3gbIkIChL5pt4vdvMBHkhdip1Sjf8axFFU3PM+y7zIylm6+6dTYLGU+p
	 nFps0b6gYMJHDIevZ44OAUyZdJcaJJLW+eorAKYAfjRWSuIGnCw9GQJQS8LCFZEhxdZol
	 kaXTcQVec9GR/5LfK9MsCVP3tAd0cONmzf/aKsT+xhZBdV1vw7aMD9c3BSNbF2T9kSXj2
	 nYbIPVLJ9E0jRqEdbm2wgAig/iN6wHXIMID4nomn7Re3RucBNoH9tKxWRr/F8kjCCGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797290732;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Spam-Status:X-Spam-Checker-Version;
	bh=92S4egK6H61xXHK+NEY6EFXe8YhD0cG6HnZrk0LMm/A=;
	b=uyEmQ/FXCqB+SjJadVYeQh80gWOC79VSFo7bYspkXNz43XWOLETWVukpPXspl++vwXIC
	 j+IBTlsbN/g7OpC3ZM5obgz5sdl8uC4InU6P7oOvJfurOB8QkfYkqrT3RkeS9/4psBbPr
	 RSVlyZIb6Vz4gicLEWo5KK2iZoghG4ae4CywKgzl0H9TLz8JmyQh+dqUATw/9aumBl0/8
	 JNeb2C8VRS69kkhIujehTVSQuh7u9OLmaSx+V/dbkXfrDuylkWTIjHj9q9tHyqtnpxUvC
	 AXhqaBLjGoJxCxmNqhUTXsi0CbopnO9K0L9zZ7wstcx+1aH1c+X5b/KGKrjszVbdcFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=bwbY196j;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F2979606A332;
	Mon, 14 Dec 2026 23:25:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2979606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=bwbY196j
Received: from tdc1963028431.internal.cloudapp.net (unknown [4.206.51.9])
	by linux.microsoft.com (Postfix) with ESMTPSA id 7FFFD20B716D;
	Mon, 14 Dec 2026 15:25:24 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 7FFFD20B716D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797290725;
	bh=92S4egK6H61xXHK+NEY6EFXe8YhD0cG6HnZrk0LMm/A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=bwbY196jkFGU961izQOwcMR7veparB5k0ySlYVLjARm43aTFrlAZQs6yu7V/L6yPE
	 m+f09HJGeNTI/Wy6aGQ9YMy+bAm4TUmm8Vmeo+L0+B3m8DYgQ+B9FGPsuGJM3sSviG
	 8rYNuus0f0sEqWFse4wMbtE08d2x/TYDrHcqWVXs=
From: Kameron Carr <kameroncarr@linux.microsoft.com>
Date: Mon, 14 Dec 2026 23:25:19 +0000
Subject: [PATCH v2 2/2] arm64: hyperv: Handle hypercall timeouts in CCA
 Realms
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
Message-Id: <20261214-hv-rsi-hypercall-timeout-v2-2-872d382a3fe4@linux.microsoft.com>
References: <20261214-hv-rsi-hypercall-timeout-v2-0-872d382a3fe4@linux.microsoft.com>
In-Reply-To: <20261214-hv-rsi-hypercall-timeout-v2-0-872d382a3fe4@linux.microsoft.com>
To: Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
 Dexuan Cui <decui@microsoft.com>, Catalin Marinas <catalin.marinas@arm.com>, 
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Michael Kelley <mhklinux@outlook.com>, 
 Mukesh R <mrathor@linux.microsoft.com>
Cc: linux-hyperv@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, 
 Kameron Carr <kameroncarr@linux.microsoft.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797290728; l=2266;
 i=kameroncarr@linux.microsoft.com; s=20260918; h=from:subject:message-id;
 bh=bzOD21LmTymi23SX6ghPgNPXTQ732K8Fjj5NwUF9OXg=;
 b=YvXatQrhHMnBodLf98bBk2kTWK8joSM9t5z3nnOyvxaEjYX7IV3E/EpvHtMjTGr7P7MS34ZPc
 O3F3qa4pIHiC4863vB8xOF7x1804ueqlIeU+iVngRaLfUxew/CXoaGw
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
Signed-off-by: Kameron Carr <kameroncarr@linux.microsoft.com>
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

