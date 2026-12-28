Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798452878;
	b=dYAGfokf0XF4sd7Y8COfHGRbxUWcmC3Z3hRJ0rjQEY8uIgHc4OjXjIf3XQKSPDm92tmA
	 R2VWPWbT5kvYfyBDDIz6tJGkxW9FCQpNQ4iqlfNVmrn2P6jnVjZl+cq36ORxJq1U1XWcu
	 0tYk2ODjgIkEim+8tiosBQycha+kyfInyXpFn1SlREUANZPV1QCmrLFPlfKg4MdzH8Nr2
	 tvv8ssOhs0fsp1bPx+wgVBaSE90FTlWDkJeB7EcTVp/rQuhsmvQ1bIzE0JU6WUzbaOvSe
	 2r6v2bX20Ms1hmc23mTX+NjHA9onazOW3OOD6VyKwM8bRqFTTpKpLm6T4bloLSOnorQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798452878;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=PntbAEn0f4MPJJ7z6RqUiMqd8BporS3owzSwyu67/KM=;
	b=23b5QOZPcuGtiVf5yHSW1Y5JTMpFidchV+Vk4Gcy4JsB2uSTmcHsiSTJvHy6LQhQ5RdL
	 4wOrMwpgpB/XpXg5vREjv3o1jTwE60R9PZjiaAQ9SvwcYa4W0HpzeXuIvZnrPYaYidVxY
	 Zudggg4u13vdaX3hrkr5+01dPq928Q1Zl8MSBzLq082+Yxoa57Fo3NSQyyGxUGJuP1egm
	 cXjr+xUlhgmuaFBS1BGHR1Gv3a9ynh84G2oivGk36RDZwHFQzs2JVFHnGKoPaXoHx/Eo4
	 +MqFO8dexAzHaA6c4Md9vuOmoFLzcZCHrBsf+uUF5di6s1TXb919rpR5q0K0iOkAGDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=NQdii18m;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E62D2606A31F;
	Mon, 28 Dec 2026 10:14:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E62D2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=NQdii18m
Received: from weh-cvm-dev-vm.y50bckvjo0hefgfnzfztsfttff.phxx.internal.cloudapp.net (unknown [20.169.55.37])
	by linux.microsoft.com (Postfix) with ESMTPSA id D53C320B718D;
	Mon, 28 Dec 2026 02:14:29 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com D53C320B718D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1798452870;
	bh=PntbAEn0f4MPJJ7z6RqUiMqd8BporS3owzSwyu67/KM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=NQdii18m1hHDtOylbV4fLNFMCyDAkzg9IGpPTeSMZFGQ6EgWe4Ec1G7jxGcujA+qB
	 3+FCN6A7vGLqZ29lOMUpseuRvXI2jb3bq64qHZ5ZKWYpBi8lQeNBfj5JZe3lJ8n7uD
	 x8qQU59kP9NMoXfOSCFfdr9TzBy+9yiqm7bnKH5E=
From: Wei Hu <weh@linux.microsoft.com>
To: linux-hyperv@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	weh@microsoft.com,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Jork Loeser <jloeser@linux.microsoft.com>,
	Stanislav Kinsburskii <skinsburskii@linux.microsoft.com>,
	"Anirudh Rayabharam (Microsoft)" <anirudh@anirudhrb.com>,
	Allen Pais <apais@linux.microsoft.com>,
	Hamza Mahfooz <hamza@kernel.org>,
	Naman Jain <namjain@linux.microsoft.com>,
	Saurabh Sengar <ssengar@linux.microsoft.com>
Subject: [PATCH v9 13/13] mshv: set up own SynIC registers on a nested root partition
Date: Mon, 28 Dec 2026 10:13:35 +0000
Message-ID: <20261228101345.4087506-14-weh@linux.microsoft.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228101345.4087506-1-weh@linux.microsoft.com>
References: <20261026141512.2987985-1-weh@linux.microsoft.com>
 <20261228101345.4087506-1-weh@linux.microsoft.com>
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream mshv_synic_cpu_init()/_exit() skip programming the SynIC
SIMP/SIEFP/SCONTROL registers when VMBus is active (hv_vmbus_exists()),
assuming VMBus's hv_hyp_synic_enable_regs() already provisioned them.

That assumption is wrong for a nested root partition. There, VMBus
programs the nested SynIC MSRs (HV_X64_MSR_NESTED_SIMP, ...) through
hv_set_msr()'s nested remap, while mshv_synic reads and writes the
non-nested SynIC MSRs. As a result MSHV maps the wrong message page and
never receives the async hypercall completion, hanging guest creation.

Gate the "VMBus owns the SynIC registers" optimization on !hv_nested so
a nested root partition programs its own non-nested SynIC registers.
There is no behavior change for a non-nested root.

When running as a root partition or under a paravisor, map hypervisor-
provided SIMP, SIEFP, and root SIRBP pages with the shared GPA boundary
removed and MEMREMAP_DEC, matching drivers/hv/hv.c for confidential
hosts while preserving plain MEMREMAP_WB for system-RAM SynIC pages on
L1VH. The L1VH SIRBP remains locally allocated.

Fixes: f1a9e67c1138 ("mshv: limit SynIC management to MSHV-owned resources")
Signed-off-by: Wei Hu <weh@linux.microsoft.com>
---
 drivers/hv/mshv_synic.c | 49 +++++++++++++++++++++++++----------------
 1 file changed, 30 insertions(+), 19 deletions(-)

diff --git a/drivers/hv/mshv_synic.c b/drivers/hv/mshv_synic.c
index 0827676344ee..67756083edde 100644
--- a/drivers/hv/mshv_synic.c
+++ b/drivers/hv/mshv_synic.c
@@ -458,6 +458,30 @@ void mshv_isr(void)
 	}
 }
 
+static bool mshv_synic_vmbus_owns_registers(void)
+{
+	/*
+	 * Nested VMBus programs nested MSRs, while MSHV uses non-nested MSRs.
+	 */
+	return hv_vmbus_exists() && !hv_nested;
+}
+
+static void *mshv_synic_map_shared_page(u64 pfn)
+{
+	unsigned long flags = MEMREMAP_WB;
+	u64 base;
+
+	if (!pfn)
+		return NULL;
+
+	base = pfn << HV_HYP_PAGE_SHIFT;
+	if (ms_hyperv.paravisor_present || hv_root_partition()) {
+		base &= ~ms_hyperv.shared_gpa_boundary;
+		flags |= MEMREMAP_DEC;
+	}
+	return memremap(base, HV_HYP_PAGE_SIZE, flags);
+}
+
 static int mshv_synic_cpu_init(unsigned int cpu)
 {
 	union hv_synic_simp simp;
@@ -469,11 +493,7 @@ static int mshv_synic_cpu_init(unsigned int cpu)
 	struct hv_synic_event_flags_page *event_flags_page = NULL;
 	struct hv_synic_event_ring_page *event_ring_page = NULL;
 	bool simp_enabled = false, siefp_enabled = false;
-	/*
-	 * VMBus owns SIMP/SIEFP/SCONTROL when it is active.
-	 * See hv_hyp_synic_enable_regs() for that initialization.
-	 */
-	bool vmbus_active = hv_vmbus_exists();
+	bool vmbus_active = mshv_synic_vmbus_owns_registers();
 
 	/*
 	 * Map the SYNIC message page before enabling SIMP so the pointer is
@@ -482,9 +502,7 @@ static int mshv_synic_cpu_init(unsigned int cpu)
 	 * simp_enabled — enable it here.
 	 */
 	simp.as_uint64 = hv_get_non_nested_msr(HV_MSR_SIMP);
-	if (simp.base_simp_gpa)
-		msg_page = memremap(simp.base_simp_gpa << HV_HYP_PAGE_SHIFT,
-				    HV_HYP_PAGE_SIZE, MEMREMAP_WB);
+	msg_page = mshv_synic_map_shared_page(simp.base_simp_gpa);
 	if (!msg_page)
 		goto cleanup_simp;
 	WRITE_ONCE(spages->hyp_synic_message_page, msg_page);
@@ -500,10 +518,7 @@ static int mshv_synic_cpu_init(unsigned int cpu)
 	 * otherwise.
 	 */
 	siefp.as_uint64 = hv_get_non_nested_msr(HV_MSR_SIEFP);
-	if (siefp.base_siefp_gpa)
-		event_flags_page =
-			memremap(siefp.base_siefp_gpa << HV_HYP_PAGE_SHIFT,
-				 HV_HYP_PAGE_SIZE, MEMREMAP_WB);
+	event_flags_page = mshv_synic_map_shared_page(siefp.base_siefp_gpa);
 	if (!event_flags_page)
 		goto cleanup_siefp;
 	WRITE_ONCE(spages->synic_event_flags_page, event_flags_page);
@@ -517,11 +532,8 @@ static int mshv_synic_cpu_init(unsigned int cpu)
 	sirbp.as_uint64 = hv_get_non_nested_msr(HV_MSR_SIRBP);
 
 	if (hv_root_partition()) {
-		if (sirbp.base_sirbp_gpa)
-			event_ring_page =
-				memremap(sirbp.base_sirbp_gpa <<
-					 HV_HYP_PAGE_SHIFT,
-					 HV_HYP_PAGE_SIZE, MEMREMAP_WB);
+		event_ring_page =
+			mshv_synic_map_shared_page(sirbp.base_sirbp_gpa);
 
 		if (!event_ring_page)
 			goto cleanup_siefp;
@@ -606,8 +618,7 @@ static int mshv_synic_cpu_exit(unsigned int cpu)
 	struct hv_message_page *msg_page;
 	struct hv_synic_event_flags_page *event_flags_page;
 	struct hv_synic_event_ring_page *event_ring_page;
-	/* VMBus owns SIMP/SIEFP/SCONTROL when it is active */
-	bool vmbus_active = hv_vmbus_exists();
+	bool vmbus_active = mshv_synic_vmbus_owns_registers();
 
 	msg_page = READ_ONCE(spages->hyp_synic_message_page);
 	event_flags_page = READ_ONCE(spages->synic_event_flags_page);
-- 
2.43.0

