Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797290730;
	b=4kAfQcEnD3D3ow1xjo0Aqi+/FcgqMCbH1c37W0kklhk0khMRVmfKCxgzx6fQ1eAPNhFH
	 DcteTqTqNKOKWyqpow9b5SqnArhCnCcmz+dhC5T0NajhTHkymifXEE8uQtXqqPDw3yzQt
	 ZmFHgPSiZnb1smDxrKTXSP3TaO5KXazj0mTgf3YXnU6dmKrdmD9wkkpDJQHyRhU22c4pC
	 gg549eW4IuM33xr2hZ+fZP6x/g8bz8SKM0LirLCa5WqUpj7yD0zC2zwVol6jcibhjxkSW
	 XXJ1QP5Qkt+spQoP26UyNOuok6TZyw+DYp03ywjIXpvDE5m6m8U5snqgQ13+BgStEqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797290730;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Spam-Status:X-Spam-Checker-Version;
	bh=YcGLDuP/OVcCiKqIMJqN8CgESYDR5uZRqJIJtC4nmcA=;
	b=xxr8YutB8Iol3iQqUKX0UP0nRoG1d+vSxVmgFMBZNI8x0DKLOUNq3PP36mjflwykeBrR
	 YDcMJl1VtuSymzuSQXO9epTXiLw+Jd4VkmjKN1CEJOfkOQUUPgeDlFpFGK1xRu3D03Cs4
	 UFG85MszCLxjNqJuH1WZb7g7Pgv5q605sTsgHfGN+En5bH77z5GfRI/72PWTS2uPAzZzD
	 2wEMNUKdjwFolZAbOaH5wtD7q+slVPM/anapzgEHkrL4N1BAz4K1qaWDqQcD1VMaIoFGx
	 Rnj0etRRNReZv0tQvmp6im3NdL8fJ7NaZkN7/n6vsN5ammFJbzOPS2GbnHWTXmiL3HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=E193VtG4;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6FA07606A32C;
	Mon, 14 Dec 2026 23:25:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FA07606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=E193VtG4
Received: from tdc1963028431.internal.cloudapp.net (unknown [4.206.51.9])
	by linux.microsoft.com (Postfix) with ESMTPSA id 4BF0C20B716C;
	Mon, 14 Dec 2026 15:25:23 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 4BF0C20B716C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797290724;
	bh=YcGLDuP/OVcCiKqIMJqN8CgESYDR5uZRqJIJtC4nmcA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=E193VtG4IwJKU5CVfTIi0samYDlOepB0j/H6kGGZ30KFH3mVSsGCbRRjst9634yWO
	 AS9u4VBt/l5zUMrBQowk5TSPjHZd4mu0Aor0L6PDiRTKG2lgmagPEB6OCYCYLhJLav
	 G92Mt68sNacKhnI7u9Syff+M439PDRn/7tT1HvfE=
From: Kameron Carr <kameroncarr@linux.microsoft.com>
Date: Mon, 14 Dec 2026 23:25:18 +0000
Subject: [PATCH v2 1/2] arm64: hyperv: Use a single helper for all
 hypercalls in CCA Realms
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
Message-Id: <20261214-hv-rsi-hypercall-timeout-v2-1-872d382a3fe4@linux.microsoft.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797290727; l=2876;
 i=kameroncarr@linux.microsoft.com; s=20260918; h=from:subject:message-id;
 bh=aR+OwHsGU9jBHJLnvFMUjSDYzb6bHpBZ4CmX70mUqxg=;
 b=qWqaOn3SQLDfVUqrpJStUmiwnZ2ao7nGF70MSMjFgcdR4XrlIM9uqQapMGvdqnXLP4OKvnJTs
 eZUdmQY4opzADbdfQotHJQ2xvn4WFNq1KOs2fAendNbJiADco+Y8ZTN
X-Developer-Key: i=kameroncarr@linux.microsoft.com; a=ed25519;
 pk=koyQZrf1YWnqoNpw6BC3YdQv4sDWYNgQ+5NFCk56aQk=

Consolidate all Hyper-V RSI hypercalls through a single helper function.
This will allow the next patch to add timeout handling logic in a single
place.

No functional change intended.

Suggested-by: Mukesh R <mrathor@linux.microsoft.com>
Signed-off-by: Kameron Carr <kameroncarr@linux.microsoft.com>
---
 arch/arm64/hyperv/hv_core.c | 42 +++++++++++++++++++++++++++---------------
 1 file changed, 27 insertions(+), 15 deletions(-)

diff --git a/arch/arm64/hyperv/hv_core.c b/arch/arm64/hyperv/hv_core.c
index 2f6fc14..b8eff75 100644
--- a/arch/arm64/hyperv/hv_core.c
+++ b/arch/arm64/hyperv/hv_core.c
@@ -19,6 +19,28 @@
 #include <hyperv/hvhdk.h>
 #include <asm/mshyperv.h>
 
+/*
+ * hv_rsi_host_call - Invoke a hypercall from a Realm using
+ * RSI_HOST_CALL
+ *
+ * @hostcall: This CPU's entry in hv_hostcall_array, holding the
+ * hypercall registers. Updated with the registers returned by Hyper-V.
+ *
+ * Must be called with interrupts disabled, so that @hostcall cannot be
+ * reused by an interrupt handler on this CPU.
+ *
+ * Return: the hypercall status
+ */
+static u64 hv_rsi_host_call(struct rsi_host_call *hostcall)
+{
+	lockdep_assert_irqs_disabled();
+
+	if (rsi_host_call(virt_to_phys(hostcall)) != RSI_SUCCESS)
+		return HV_STATUS_INVALID_HYPERCALL_INPUT;
+
+	return hostcall->gprs[0];
+}
+
 /*
  * hv_do_rsi_hypercall - Helper function to invoke a hypercall from a
  * Realm world using the RSI interface.
@@ -40,10 +62,7 @@ static u64 hv_do_rsi_hypercall(u64 control, u64 input1, u64 input2)
 	hostcall->gprs[2] = input1;
 	hostcall->gprs[3] = input2;
 
-	if (rsi_host_call(virt_to_phys(hostcall)) == RSI_SUCCESS)
-		ret = hostcall->gprs[0];
-	else
-		ret = HV_STATUS_INVALID_HYPERCALL_INPUT;
+	ret = hv_rsi_host_call(hostcall);
 
 	local_irq_restore(flags);
 	return ret;
@@ -134,10 +153,7 @@ void hv_set_vpreg(u32 msr, u64 value)
 		hostcall->gprs[4] = msr;
 		hostcall->gprs[6] = value;
 
-		if (rsi_host_call(virt_to_phys(hostcall)) == RSI_SUCCESS)
-			status = hostcall->gprs[0];
-		else
-			status = HV_STATUS_INVALID_HYPERCALL_INPUT;
+		status = hv_rsi_host_call(hostcall);
 		local_irq_restore(flags);
 	} else {
 		arm_smccc_1_1_hvc(HV_FUNC_ID,
@@ -186,13 +202,9 @@ void hv_get_vpreg_128(u32 msr, struct hv_get_vp_registers_output *result)
 		hostcall->gprs[3] = HV_VP_INDEX_SELF;
 		hostcall->gprs[4] = msr;
 
-		if (rsi_host_call(virt_to_phys(hostcall)) == RSI_SUCCESS) {
-			status = hostcall->gprs[0];
-			result->as64.low = hostcall->gprs[6];
-			result->as64.high = hostcall->gprs[7];
-		} else {
-			status = HV_STATUS_INVALID_HYPERCALL_INPUT;
-		}
+		status = hv_rsi_host_call(hostcall);
+		result->as64.low = hostcall->gprs[6];
+		result->as64.high = hostcall->gprs[7];
 		local_irq_restore(flags);
 	} else {
 		args.a0 = HV_FUNC_ID;

-- 
2.45.4

