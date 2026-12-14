Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797289445;
	b=Kq+VhdStkXlY8Ndg4WUI6IBMSvBjq2p1zLs3LKDKBNPY9wJOtPOsFSESKjALFR5H9kl8
	 DRUFoMXK6X3Og9U7R0WZjiESyxqjDFcGO5uhXhAWnetfwYn9WUYbh+1pUs8B45jayBTYF
	 PRGY4MhUKehW16QlcKW1ezbugOpnh2/VuFpGLc3OyHePQKNwuCZ4uk/wsUDHje7sVJ1+7
	 j0Kyl9YvKOE9kg8BBHOZIEIK4POiBbiU5/PxK0vmxZ/vbvAHGMM4dBGkYUViOsb4etp0u
	 UFQz/6xaSYHn6oQYeJjqzn8sLX5l0LyRdahlkvxFI8GMNPYovceUyGtegjdvxsGV+vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797289445;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Spam-Status:X-Spam-Checker-Version;
	bh=6HsIhmchY12ws0j1Nx97HfsgkPyC00dguWKsrezCMYI=;
	b=GabJujBec7OYuX7G+eBKBOxaPmovaspV1SqKV9R5Qspps1NPfh2jgaBI7gsu5f3W5NA6
	 5QfXiP8tBcKzFfp7chPgBXqdXOEdaplE2oJ6qifkTqVt1XcjwFjgY0tCyCZyQE6+dGv0B
	 CbgIsb1DLJf5TC9fB+Syi8AwR2W/E9koC8R6S+zbKJ3GkTQXpmX/3eKoHch9ze9cd5IcS
	 SxFuOm45eB4DzEGhonySddKqOGjwlQyjhdJwMOGejj8n2wFs+X6F7sRdSF2kmbNU5TjJs
	 vEvcjhO2rW51PCdgnBqb3zfg9JlTYYDwfApupkbBjCeNWSp/rmZiREO9+frljyzC9kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=SetBC2N9;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 667FC606A329;
	Mon, 14 Dec 2026 23:04:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 667FC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=SetBC2N9
Received: from tdc1963028431.internal.cloudapp.net (unknown [4.206.51.9])
	by linux.microsoft.com (Postfix) with ESMTPSA id EBC2B20B716C;
	Mon, 14 Dec 2026 15:03:55 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com EBC2B20B716C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797289436;
	bh=6HsIhmchY12ws0j1Nx97HfsgkPyC00dguWKsrezCMYI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=SetBC2N9XC53XtgqOI0hjMMXvSejdjHDgdyp9seStCSuTohNwIE8f+vx7r2QffTlN
	 tqlWEpY2wQ5+oBJ4glI1VYQvpqkyCyW4h55Er4I+XF73ksUV305Xc6WU1M6a2ZJKcQ
	 XCSuVDA8t6qMhgPzZ8Za0n0iYShfD4a1rmbQvkkM=
From: Kameron Carr <kameroncarr@linux.microsoft.com>
Date: Mon, 14 Dec 2026 23:03:13 +0000
Subject: [PATCH 1/2] arm64: hyperv: Use a single helper for all hypercalls
 in CCA Realms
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
Message-Id: <20261214-hv-rsi-hypercall-timeout-v1-1-28251500a552@linux.microsoft.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797289440; l=2813;
 i=kameroncarr@linux.microsoft.com; s=20260918; h=from:subject:message-id;
 bh=97phXP2xWIWkRIx9h2wdQnDFRZQs2wua4Brxt0FwYQY=;
 b=u5steN2KQUxgdb6PWLDkROO9ktlbClXFJge44brctZhVLZAzl+v801Bm3rWA24M6Yf+6aNc0u
 AicGwsA2aQaBrzmtup/8cF2ANDXTck1KfdDgvtclGxGdu7lSn0DqS0R
X-Developer-Key: i=kameroncarr@linux.microsoft.com; a=ed25519;
 pk=koyQZrf1YWnqoNpw6BC3YdQv4sDWYNgQ+5NFCk56aQk=

Consolidate all Hyper-V RSI hypercalls through a single helper function.
This will allow the next patch to add timeout handling logic in a single
place.

No functional change intended.

Suggested-by: Mukesh R <mrathor@linux.microsoft.com>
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

