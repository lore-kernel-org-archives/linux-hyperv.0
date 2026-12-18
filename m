Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578470;
	b=INp2ETJVY3mOUSAYszRo7z1u/3r3qqPhGlk27KlYst6Ih5Wog/z+DLz3h2ay0Mu0Oqsg
	 Gg3G0PrM070DmLGhi+LGfhgwQngorsNMfQHjhQA/n8tYD6SNSDpZ6tfLH+O8dKLhQr3n8
	 g0vbU153/Eu4ZertdtpRjiyYORltRngtLEy4kbm4eBnUj2KsGEAYreaplg2pjI4OgxKOd
	 XQx2n0htb31eSXM8jh+LXCWSOs4xX2hPHVo9XVon6ui86H9ztr8/rGIYj/FzdPMgTKzxZ
	 Ssd6/DaDiU5sUqQNeGltMee3ti94cASHhq+lKkpjldn89qQrtH66rrx+t/J4RE/phSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578470;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=6ReZG3LUe7ztIMjF8TIeVBhGEkTC5eYlvQVo0NGWmRQ=;
	b=JowNpOj2ZO+8oa6/R5s4i7KjUc/EMe7YMMtVbJhFbRMscS9nthW9DzmiJqGLrFZFi9bG
	 6opPsm7tCZASiIAkDjS4l0uSnzu0HEkeOeAEy4W0nU+KlcStYYp0msCqTRDk+jUOHMlPh
	 yCNAxY131OUFEeol9cvbhRs80xYJA4tfnNqApdfoLl8u2omQ02S8VL3Yu7xd5iQhXPZKl
	 SfISNAkXQq0m5pA+40tBytKWgWz6Q/og4oB3AxMFGdsgI3HL7kijwMD+f13kDWJs+vj6P
	 Hn34l471kU08rGFht+tnB5rpLOGsWepDFLS+Cr6YxFyvHuep6b4m01bnKyk9XZS026Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=MordCZnf;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 60741606A339;
	Fri, 18 Dec 2026 07:21:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60741606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=MordCZnf
Received: from eahariha-devbox.internal.cloudapp.net (unknown [20.114.54.184])
	by linux.microsoft.com (Postfix) with ESMTPSA id 9169420B716F;
	Thu, 17 Dec 2026 23:21:09 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 9169420B716F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797578469;
	bh=6ReZG3LUe7ztIMjF8TIeVBhGEkTC5eYlvQVo0NGWmRQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=MordCZnfu2fwQg19xRY9EVLFSEQ6E4slcxjo1lnwxzQMcQV87yqJ5mjSiEEu0XKrk
	 NzVZeX/kZXqPEtYWDrHSoOrAyWSDhvbhEju2nmBIr7dxJ9Fnsi0goQxaQk3H38A4VV
	 a+MLpv8HAM65PfqxTw36BttA3lGcll9trfgYJUk8=
From: Easwar Hariharan <easwar.hariharan@linux.microsoft.com>
Date: Fri, 18 Dec 2026 07:20:39 +0000
Subject: [PATCH RFC 2/3] x86/hyperv: Make fill_gva_list() available outside
 of mmu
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
Message-Id: <20261218-hyperv-pviommu-gsva-v1-2-4e3501505ea1@linux.microsoft.com>
References: <20261218-hyperv-pviommu-gsva-v1-0-4e3501505ea1@linux.microsoft.com>
In-Reply-To: <20261218-hyperv-pviommu-gsva-v1-0-4e3501505ea1@linux.microsoft.com>
To: Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
 Dexuan Cui <decui@microsoft.com>, Thomas Gleixner <tglx@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
 "H. Peter Anvin" <hpa@zytor.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
 zhangyu1@linux.microsoft.com
Cc: jacob.pan@linux.microsoft.com, tgopinath@linux.microsoft.com, 
 mhklinux@outlook.com, wei.huang2@amd.com, nathan.lynch@amd.com, 
 linux-hyperv@vger.kernel.org, linux-kernel@vger.kernel.org, 
 iommu@lists.linux.dev, 
 Easwar Hariharan <easwar.hariharan@linux.microsoft.com>
X-Mailer: b4 0.16.0

Incoming IOMMU patches follow the same gva_list semantics as the MMU to
flush the paravirtualized IOTLB. Make the helper function available for
reuse in the iommu subsystem. Also add the hv_ prefix to the helper to
preserve naming conventions.

Signed-off-by: Easwar Hariharan <easwar.hariharan@linux.microsoft.com>
---
 arch/x86/hyperv/mmu.c           | 39 ++-------------------------------------
 arch/x86/include/asm/mshyperv.h | 40 ++++++++++++++++++++++++++++++++++++++++
 2 files changed, 42 insertions(+), 37 deletions(-)

diff --git a/arch/x86/hyperv/mmu.c b/arch/x86/hyperv/mmu.c
index cfcb60468b01c..d88c6132a7414 100644
--- a/arch/x86/hyperv/mmu.c
+++ b/arch/x86/hyperv/mmu.c
@@ -13,44 +13,9 @@
 #define CREATE_TRACE_POINTS
 #include <asm/trace/hyperv.h>
 
-/* Each gva in gva_list encodes up to 4096 pages to flush */
-#define HV_TLB_FLUSH_UNIT (4096 * PAGE_SIZE)
-
 static u64 hyperv_flush_tlb_others_ex(const struct cpumask *cpus,
 				      const struct flush_tlb_info *info);
 
-/*
- * Fills in gva_list starting from offset. Returns the number of items added.
- */
-static inline int fill_gva_list(u64 gva_list[], int offset,
-				unsigned long start, unsigned long end)
-{
-	int gva_n = offset;
-	unsigned long cur = start, diff;
-
-	do {
-		diff = end > cur ? end - cur : 0;
-
-		gva_list[gva_n] = cur & PAGE_MASK;
-		/*
-		 * Lower 12 bits encode the number of additional
-		 * pages to flush (in addition to the 'cur' page).
-		 */
-		if (diff >= HV_TLB_FLUSH_UNIT) {
-			gva_list[gva_n] |= ~PAGE_MASK;
-			cur += HV_TLB_FLUSH_UNIT;
-		}  else if (diff) {
-			gva_list[gva_n] |= (diff - 1) >> PAGE_SHIFT;
-			cur = end;
-		}
-
-		gva_n++;
-
-	} while (cur < end);
-
-	return gva_n - offset;
-}
-
 static bool cpu_is_lazy(int cpu)
 {
 	return per_cpu(cpu_tlbstate_shared.is_lazy, cpu);
@@ -150,7 +115,7 @@ static void hyperv_flush_tlb_multi(const struct cpumask *cpus,
 		status = hv_do_hypercall(HVCALL_FLUSH_VIRTUAL_ADDRESS_SPACE,
 					 flush, NULL);
 	} else {
-		gva_n = fill_gva_list(flush->gva_list, 0,
+		gva_n = hv_fill_gva_list(flush->gva_list, 0,
 				      info->start, info->end);
 		status = hv_do_rep_hypercall(HVCALL_FLUSH_VIRTUAL_ADDRESS_LIST,
 					     gva_n, 0, flush, NULL);
@@ -226,7 +191,7 @@ static u64 hyperv_flush_tlb_others_ex(const struct cpumask *cpus,
 			HVCALL_FLUSH_VIRTUAL_ADDRESS_SPACE_EX,
 			0, nr_bank, flush, NULL);
 	} else {
-		gva_n = fill_gva_list(flush->gva_list, nr_bank,
+		gva_n = hv_fill_gva_list(flush->gva_list, nr_bank,
 				      info->start, info->end);
 		status = hv_do_rep_hypercall(
 			HVCALL_FLUSH_VIRTUAL_ADDRESS_LIST_EX,
diff --git a/arch/x86/include/asm/mshyperv.h b/arch/x86/include/asm/mshyperv.h
index 20d947c2c758b..cb81a21497794 100644
--- a/arch/x86/include/asm/mshyperv.h
+++ b/arch/x86/include/asm/mshyperv.h
@@ -56,6 +56,41 @@ bool hv_isolation_type_tdx(void);
 DECLARE_STATIC_CALL(hv_hypercall, hv_std_hypercall);
 #endif
 
+/* Each gva in gva_list encodes up to 4096 pages to flush */
+#define HV_TLB_FLUSH_UNIT (4096 * PAGE_SIZE)
+
+/*
+ * Fills in gva_list starting from offset. Returns the number of items added.
+ */
+static inline int hv_fill_gva_list(u64 gva_list[], int offset,
+				unsigned long start, unsigned long end)
+{
+	int gva_n = offset;
+	unsigned long cur = start, diff;
+
+	do {
+		diff = end > cur ? end - cur : 0;
+
+		gva_list[gva_n] = cur & PAGE_MASK;
+		/*
+		 * Lower 12 bits encode the number of additional
+		 * pages to flush (in addition to the 'cur' page).
+		 */
+		if (diff >= HV_TLB_FLUSH_UNIT) {
+			gva_list[gva_n] |= ~PAGE_MASK;
+			cur += HV_TLB_FLUSH_UNIT;
+		}  else if (diff) {
+			gva_list[gva_n] |= (diff - 1) >> PAGE_SHIFT;
+			cur = end;
+		}
+
+		gva_n++;
+
+	} while (cur < end);
+
+	return gva_n - offset;
+}
+
 /*
  * DEFAULT INIT GPAT and SEGMENT LIMIT value in struct VMSA
  * to start AP in enlightened SEV guest.
@@ -258,6 +293,11 @@ static inline struct hv_vp_assist_page *hv_get_vp_assist_page(unsigned int cpu)
 {
 	return NULL;
 }
+static inline int hv_fill_gva_list(u64 gva_list[], int offset,
+				unsigned long start, unsigned long end)
+{
+	return 0;
+}
 static inline int hyperv_flush_guest_mapping(u64 as) { return -1; }
 static inline int hyperv_flush_guest_mapping_range(u64 as,
 		hyperv_fill_flush_list_func fill_func, void *data)

-- 
2.53.0

