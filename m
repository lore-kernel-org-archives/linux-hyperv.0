Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797459296;
	b=YSaoBhAXl2KFL46Kgki2LvqwL0GnAqalnhZZ49RsjOTM5zavgtkNPv8ZBs0/2Hlw6YmY
	 Rnx2Skbohsm1M1uB+BmAmaToo1UrkW9kd3d+MT5n1rN+y1D4MprmQ4rRQfTDz53ptL6U9
	 pewTRU3sBrhmRQjQTbW6s0D/TwAQCmrPZfyR7wBhav/eo6B01fHOJmFlH/AS6IQPavUGy
	 65Un2RVghVw08huuRvBMjMxDlNhyoUXjPc8/2IO8gS/tJsdc7Hx5lgoz0oJM/pwF30z0O
	 pzF9+Wzn1IaY0oCDkkmzowasWWPs4BsNzj8lvTF7qOyb1f8VL67G6u8vtCUOB+8iXHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797459296;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=VJCgYQxO1y2LbfQbOVhRtxqBrvJbczZPqC54q2AFYcc=;
	b=kVpHOSZQVM6OgMN2as7hwKBbZh4CztbbHRPH5sK0ije/xb1AmUDb6RR16ZmrxL8rqOe1
	 u4xzq3u/PrwpJ1b1eAlMTJNdQxtmGgkzgYuWno5ItCkz4e8UumgR+wOF00PSI1g1wPt1r
	 hJCITR9lSk7oGjfAvNLoo90a/OR4/3ubDRNUUuNMB6CQTqat89/BxDQh0x1Lqw4NKZHD+
	 fvCPeuoYMfB18y3hAJe/pYJTQ0QLcyMPJLDU8VhyGQbGnzXvguxnVyUiO37i87VwsKE3i
	 ms1N5LCA7SRKymcOz7ZNusVWLV6XokzuOOTQnmFohNr32kG5KlUmhtlufSXllkNOCDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=bk0vD2Jq;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DC30E606A33F;
	Wed, 16 Dec 2026 22:14:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC30E606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=bk0vD2Jq
Received: from mrdev.corp.microsoft.com (192-184-212-33.fiber.dynamic.sonic.net [192.184.212.33])
	by linux.microsoft.com (Postfix) with ESMTPSA id 55C3220B7193;
	Wed, 16 Dec 2026 14:14:54 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 55C3220B7193
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797459294;
	bh=VJCgYQxO1y2LbfQbOVhRtxqBrvJbczZPqC54q2AFYcc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=bk0vD2JqeXv1Y9JmCivvJ1gzRwCJijSM3uwDs/WWOYBgojUJdQarxjDJ2bFX8bI9/
	 nBASs9NMlBEnQw46k6T17yeD4pW24xezrG60XoBrl38/MOWB3mIEKJuCdO8jzsm1a2
	 q3kYnuXs903I5rEz7EFSO9gfrp97QcVvD7prnUQE=
From: Mukesh R <mrathor@linux.microsoft.com>
To: linux-hyperv@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	mhkelley58@gmail.com,
	kameroncarr@linux.microsoft.com
Subject: [PATCH V1 3/3] x86/hyperv: Handle hypercall timeouts on hw confidential VMs
Date: Wed, 16 Dec 2026 14:14:43 -0800
Message-ID: <20261216221443.1983133-4-mrathor@linux.microsoft.com>
X-Mailer: git-send-email 2.51.2.vfs.0.1
In-Reply-To: <20261216221443.1983133-1-mrathor@linux.microsoft.com>
References: <20261216221443.1983133-1-mrathor@linux.microsoft.com>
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

On Hyperv when running on hw enabled confidential computing like TDX/SNP,
any hypercall can return with a timeout. In that case the hypercall must
be re-issued. If it is a repeat hypercall, then the caller is expected
to adjust the repeat start index in the input control parameter. Note,
this does not apply when running with paravisors. A paravisor will never
return with timeouts.

Easiest is to modify the bottom most leaf function to handle the
timeouts with special handling for repeat hypercalls.

Fixes: d6e0228d265f ("x86/hyperv: Support hypercalls for fully enlightened TDX guests")
Signed-off-by: Mukesh R <mrathor@linux.microsoft.com>
Reviewed-by: Roman Kisel <vdso@mailbox.org>
---
 arch/x86/hyperv/ivm.c          | 54 ++++++++++++++++++++++++++--------
 include/asm-generic/mshyperv.h | 12 ++++++++
 2 files changed, 53 insertions(+), 13 deletions(-)

diff --git a/arch/x86/hyperv/ivm.c b/arch/x86/hyperv/ivm.c
index 87857b2b2fdb..9c8316a9a00d 100644
--- a/arch/x86/hyperv/ivm.c
+++ b/arch/x86/hyperv/ivm.c
@@ -298,7 +298,7 @@ int hv_snp_boot_ap(u32 apic_id, unsigned long start_ip, unsigned int cpu)
 		__get_free_page(GFP_KERNEL | __GFP_ZERO);
 	struct sev_es_save_area *cur_vmsa;
 	struct desc_ptr gdtr;
-	u64 ret, retry = 5;
+	u64 ret;
 	struct hv_enable_vp_vtl *start_vp_input;
 	unsigned long flags;
 	int vp_index;
@@ -362,10 +362,7 @@ int hv_snp_boot_ap(u32 apic_id, unsigned long start_ip, unsigned int cpu)
 	start_vp_input->target_vtl.target_vtl = ms_hyperv.vtl;
 	*(u64 *)&start_vp_input->vp_context = __pa(vmsa) | 1;
 
-	do {
-		ret = hv_do_hypercall(HVCALL_START_VP,
-				      start_vp_input, NULL);
-	} while (hv_result(ret) == HV_STATUS_TIMEOUT && retry--);
+	ret = hv_do_hypercall(HVCALL_START_VP, start_vp_input, NULL);
 
 	local_irq_restore(flags);
 
@@ -389,12 +386,26 @@ int hv_snp_boot_ap(u32 apic_id, unsigned long start_ip, unsigned int cpu)
 u64 hv_snp_hypercall(u64 control, u64 param1, u64 param2)
 {
 	u64 hv_status;
+	bool rep_hcall = !!hv_repcount(control);
 
-	register u64 __r8 asm("r8") = param2;
-	asm volatile("vmmcall"
-		     : "=a" (hv_status),
-		       "+c" (control), "+d" (param1), "+r" (__r8)
-		     : : "cc", "memory", "r9", "r10", "r11");
+	for (;;) {
+		register u64 __r8 asm("r8") = param2;
+		asm volatile("vmmcall"
+			     : "=a" (hv_status),
+			       "+c" (control), "+d" (param1), "+r" (__r8)
+			     : : "cc", "memory", "r9", "r10", "r11");
+
+		if (!hv_result_timeout(hv_status))
+			break;
+
+		if (rep_hcall) {
+			u16 rep_comp = hv_repcomp(hv_status);
+
+			control &= ~HV_HYPERCALL_REP_START_MASK;
+			control |=
+				(u64)rep_comp << HV_HYPERCALL_REP_START_OFFSET;
+		}
+	}
 
 	return hv_status;
 }
@@ -438,15 +449,32 @@ static void hv_tdx_msr_read(u64 msr, u64 *val)
 
 u64 hv_tdx_hypercall(u64 control, u64 param1, u64 param2)
 {
+	u64 hv_status;
+	bool rep_hcall = !!hv_repcount(control);
 	struct tdx_module_args args = { };
 
-	args.r10 = control;
 	args.rdx = param1;
 	args.r8  = param2;
 
-	(void)__tdx_hypercall(&args);
+	for (;;) {
+		args.r10 = control;
+
+		(void)__tdx_hypercall(&args);
+		hv_status = args.r11;
 
-	return args.r11;
+		if (!hv_result_timeout(hv_status))
+			break;
+
+		if (rep_hcall) {
+			u16 rep_comp = hv_repcomp(hv_status);
+
+			control &= ~HV_HYPERCALL_REP_START_MASK;
+			control |=
+				(u64)rep_comp << HV_HYPERCALL_REP_START_OFFSET;
+		}
+	}
+
+	return hv_status;
 }
 
 #else
diff --git a/include/asm-generic/mshyperv.h b/include/asm-generic/mshyperv.h
index 279db07aefe1..b2cc84a18eee 100644
--- a/include/asm-generic/mshyperv.h
+++ b/include/asm-generic/mshyperv.h
@@ -122,6 +122,11 @@ static inline bool hv_result_success(u64 status)
 	return hv_result(status) == HV_STATUS_SUCCESS;
 }
 
+static inline bool hv_result_timeout(u64 status)
+{
+	return hv_result(status) == HV_STATUS_TIMEOUT;
+}
+
 static inline unsigned int hv_repcomp(u64 status)
 {
 	/* Bits [43:32] of status have 'Reps completed' data. */
@@ -129,6 +134,13 @@ static inline unsigned int hv_repcomp(u64 status)
 			 HV_HYPERCALL_REP_COMP_OFFSET;
 }
 
+static inline unsigned int hv_repcount(u64 control)
+{
+	/* Bits [43:32] of input control have 'Reps count' data. */
+	return (control & HV_HYPERCALL_REP_COUNT_MASK) >>
+					HV_HYPERCALL_REP_COUNT_OFFSET;
+}
+
 /*
  * Rep hypercalls. Callers of this functions are supposed to ensure that
  * rep_count, varhead_size, and rep_start comply with Hyper-V hypercall
-- 
2.51.2.vfs.0.1

