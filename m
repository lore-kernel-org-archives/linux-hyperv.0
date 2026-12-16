Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797459295;
	b=b0Mc0xWGac+BJsOFr/2Y8OkwX5jWu4I77I6Kl1TArxzMzFAeruyaoBDWRqPVSvJkBpgZ
	 T9rOMCTeAx3eXyWELTWq2hp4McZ1tF468fSt2Bq+8STiJ6AWUWLPTu3Pf6nz64hDJ7WBN
	 oqguGwbSciBMTmPLOoohb4lrbnXlqYy3fWiJ4jEQxaEkju80vOTac79lZ3m64HrRcU819
	 W4qppvEvNID6AXVXwub6qzEZ/aoMEAhxruLigAyVnCuriB4rZJ6ohbAT5a+vr+1uzjEPH
	 ud1EfO5wDz5rT6rlCVUZ1GpalLZ8UiJYsgYWu9mxM17a6Nfq4wk1F358Sx6GmQBx41Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797459295;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=0wg4qZFWtguzdgFj6Yw5vGkFMH6rJwzuXt+uqJZvu+w=;
	b=PcIHp2mocmlAEhASX5sA6ZA1iTD0kPrc7thvwUdrsvI+f2zQat/EG6FLRP87DkXX9dE/
	 Atmzo5uGj5ohPcbCPfEDQQGe7wAt5ETVeWRR+KlAcyEbvOEFFQmKxBdHi+HqG6NqP6TGI
	 3VgViKbEHx/Cd+v0bjhca+aKO4sIoYTaYqRdpE9qDFOT4xuTUIAAeECu8CaNwmko2UBWl
	 6gY7f9MBJ5lSitIxt414npl4IABl/Hh7nT0Wqz0QZsNv0cBaC72A5I4bJaTy9BpSVE7eo
	 5LjcnZH4fXtBajNm+E/6pwfbIlG9uMPn3U7yoT7jZeCfy1VscQrmbVJsVTID+j7b/Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=Mw8paLzT;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 02D2B606A336;
	Wed, 16 Dec 2026 22:14:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02D2B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=Mw8paLzT
Received: from mrdev.corp.microsoft.com (192-184-212-33.fiber.dynamic.sonic.net [192.184.212.33])
	by linux.microsoft.com (Postfix) with ESMTPSA id 645B720B718A;
	Wed, 16 Dec 2026 14:14:53 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 645B720B718A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797459293;
	bh=0wg4qZFWtguzdgFj6Yw5vGkFMH6rJwzuXt+uqJZvu+w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Mw8paLzTaoFqvIDTs+pXpmZD9aJ8BStSq2Qru2t152CdN/6kVrgm1Jt5+Ia3hN+Ru
	 jUU4se7hzgxhEviFld2UCiuY8E+iL8rLUMKb0mlp47BZRNB2Fbg+H0+8+HFnvfs71P
	 XXoOHn+HH/AlPnVnwxbpl/HzFsw4h8s1Ft9KwG00=
From: Mukesh R <mrathor@linux.microsoft.com>
To: linux-hyperv@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	mhkelley58@gmail.com,
	kameroncarr@linux.microsoft.com
Subject: [PATCH V1 2/3] Drivers: hv: Create REP_COUNT define
Date: Wed, 16 Dec 2026 14:14:42 -0800
Message-ID: <20261216221443.1983133-3-mrathor@linux.microsoft.com>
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

When a repeat hypercall completes, it returns completions as part of
the status in bits 43-32, and HV_HYPERCALL_REP_COMP_MASK is used to
extract and examine it. When issuing a hypercall, the actual repeat
count is part of the input struct at same bits. However, the same
COMP_MASK is used to set it. This maybe confusing for anyone reading
the code. Add HV_HYPERCALL_REP_COUNT_MASK and use it for counts
instead of REP_COMP.

Signed-off-by: Mukesh R <mrathor@linux.microsoft.com>
Reviewed-by: Michael Kelley <mhklinux@outlook.com>
---
 arch/x86/kvm/hyperv.c          | 2 +-
 include/asm-generic/mshyperv.h | 2 +-
 include/hyperv/hvgdk_mini.h    | 8 ++++++--
 3 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/arch/x86/kvm/hyperv.c b/arch/x86/kvm/hyperv.c
index 5d2e3617c952..ce40bb48016b 100644
--- a/arch/x86/kvm/hyperv.c
+++ b/arch/x86/kvm/hyperv.c
@@ -2579,7 +2579,7 @@ int kvm_hv_hypercall(struct kvm_vcpu *vcpu)
 	hc.code = hc.param & 0xffff;
 	hc.var_cnt = (hc.param & HV_HYPERCALL_VARHEAD_MASK) >> HV_HYPERCALL_VARHEAD_OFFSET;
 	hc.fast = !!(hc.param & HV_HYPERCALL_FAST_BIT);
-	hc.rep_cnt = (hc.param >> HV_HYPERCALL_REP_COMP_OFFSET) & 0xfff;
+	hc.rep_cnt = (hc.param >> HV_HYPERCALL_REP_COUNT_OFFSET) & 0xfff;
 	hc.rep_idx = (hc.param >> HV_HYPERCALL_REP_START_OFFSET) & 0xfff;
 	hc.rep = !!(hc.rep_cnt || hc.rep_idx);
 
diff --git a/include/asm-generic/mshyperv.h b/include/asm-generic/mshyperv.h
index 3d737d51da3b..279db07aefe1 100644
--- a/include/asm-generic/mshyperv.h
+++ b/include/asm-generic/mshyperv.h
@@ -143,7 +143,7 @@ static inline u64 hv_do_rep_hypercall_ex(u16 code, u16 rep_count,
 	u16 rep_comp;
 
 	control |= (u64)varhead_size << HV_HYPERCALL_VARHEAD_OFFSET;
-	control |= (u64)rep_count << HV_HYPERCALL_REP_COMP_OFFSET;
+	control |= (u64)rep_count << HV_HYPERCALL_REP_COUNT_OFFSET;
 	control |= (u64)rep_start << HV_HYPERCALL_REP_START_OFFSET;
 
 	do {
diff --git a/include/hyperv/hvgdk_mini.h b/include/hyperv/hvgdk_mini.h
index c7ab9e50ef6b..948f09bb4bdd 100644
--- a/include/hyperv/hvgdk_mini.h
+++ b/include/hyperv/hvgdk_mini.h
@@ -522,9 +522,9 @@ union hv_vp_assist_msr_contents {	 /* HV_REGISTER_VP_ASSIST_PAGE */
 #define HV_HYPERCALL_VARHEAD_MASK	GENMASK_ULL(26, 17)
 #define HV_HYPERCALL_RSVD0_MASK		GENMASK_ULL(31, 27)
 #define HV_HYPERCALL_NESTED		BIT_ULL(31)
-#define HV_HYPERCALL_REP_COMP_OFFSET	32
 #define HV_HYPERCALL_REP_COMP_1		BIT_ULL(32)
-#define HV_HYPERCALL_REP_COMP_MASK	GENMASK_ULL(43, 32)
+#define HV_HYPERCALL_REP_COUNT_OFFSET	32
+#define HV_HYPERCALL_REP_COUNT_MASK	GENMASK_ULL(43, 32)
 #define HV_HYPERCALL_RSVD1_MASK		GENMASK_ULL(47, 44)
 #define HV_HYPERCALL_REP_START_OFFSET	48
 #define HV_HYPERCALL_REP_START_MASK	GENMASK_ULL(59, 48)
@@ -533,6 +533,10 @@ union hv_vp_assist_msr_contents {	 /* HV_REGISTER_VP_ASSIST_PAGE */
 					 HV_HYPERCALL_RSVD1_MASK | \
 					 HV_HYPERCALL_RSVD2_MASK)
 
+/* Hypercall output status */
+#define HV_HYPERCALL_REP_COMP_OFFSET	32
+#define HV_HYPERCALL_REP_COMP_MASK	GENMASK_ULL(43, 32)
+
 /* HvFlushGuestPhysicalAddressSpace hypercalls */
 struct hv_guest_mapping_flush {
 	u64 address_space;
-- 
2.51.2.vfs.0.1

