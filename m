Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798452834;
	b=XUjWLuhwt0jKhCj64NIpfqJ2rHBgPr22BqMj5iQx+BjYLs6kAum/p4lZxyZqy+EaoGuD
	 KcnqJfxmPXgW4pU+yvaXLWzRyo6MWrfW+OY+Fayx6YUQBIE8tQ3j0P4XTMvAuenb1odRU
	 uyGibK9IwpsDNjmhGEAPL8P+o2gxujxa6zKWstFMd87WC7ypWF1pQ2tgQ+JJuGf57XbIr
	 niu9kvNiZacUlu0ugozJiLa1EaaLcECS25dL4MiCuMZSVbvYML42cFOjVEmgESwm+MYOg
	 AaR/fglz9BBDIhO4JN8nhlCObCeWWn/pvtAL67Y0WlsVZQxTV5Xvatww+BEhmApG/fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798452834;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=YpGLWCEmBf5+BL4iWIjFw+wzlsAM6wdgvb1epkRtTko=;
	b=JgD27DYVHP1hiy2uUsX/f8d8RAoMAzfU+jhkAdB55G9TkhiNhx+eOEwd1wdqRg4HXKZf
	 +Msa1xfdygZqjeOicM8xZTzHiobkoEwdHyxYW9EYEbuqF5+A662yFbmsQr8gW2YvZQHCi
	 F3UTGcSguNfjW3/NIuJ5Crahqoj0pStQy9E+xIeBzcg1PEX1XIFXfzDtFuvf3rCH6Wr04
	 mGZES8c539Y9ImrkcFYOcOlGjQerLWP7A90FknoRVxbpKG/OTkmk8bcSrtNiQ0SLDVdEn
	 uKLWvcPre7NjP1vg0J8/FiMqGnXz7w2XYLihR87R/k29xSPwf+PAOU6fSSiPwKn0z6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=hoRudQm7;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DC885606A68A;
	Mon, 28 Dec 2026 10:13:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC885606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=hoRudQm7
Received: from weh-cvm-dev-vm.y50bckvjo0hefgfnzfztsfttff.phxx.internal.cloudapp.net (unknown [20.169.55.37])
	by linux.microsoft.com (Postfix) with ESMTPSA id AC5D320B7171;
	Mon, 28 Dec 2026 02:13:48 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com AC5D320B7171
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1798452829;
	bh=YpGLWCEmBf5+BL4iWIjFw+wzlsAM6wdgvb1epkRtTko=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=hoRudQm7Be7/Q2oZbSJa/Ev1fvBtKBaunCCH0dulMf7OGjE7c5e5L8bX09sdmjuEq
	 +ZOf29W1Dss1W9ka9BvkiHZGT/EkIp4ZR8LkSyilvDdBDYwXJEzHMejlKrVSvLMBEr
	 Pz+pEYmSYD1Zrd5j1kMQjYnwHxm9zgJDgcXN4Pds=
From: Wei Hu <weh@linux.microsoft.com>
To: linux-hyperv@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	weh@microsoft.com,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Anirudh Rayabharam <anrayabh@linux.microsoft.com>,
	Jinank Jain <jinankjain@microsoft.com>,
	Praveen K Paladugu <prapal@linux.microsoft.com>,
	Muminul Islam <muislam@microsoft.com>,
	Michael Kelley <mhklinux@outlook.com>,
	"Anirudh Rayabharam (Microsoft)" <anirudh@anirudhrb.com>,
	Jork Loeser <jloeser@linux.microsoft.com>,
	Stanislav Kinsburskii <skinsburskii@linux.microsoft.com>,
	Allen Pais <apais@linux.microsoft.com>,
	Hamza Mahfooz <hamza@kernel.org>,
	Naman Jain <namjain@linux.microsoft.com>,
	Saurabh Sengar <ssengar@linux.microsoft.com>
Subject: [PATCH v9 03/13] mshv: clear SynIC mappings before freeing them
Date: Mon, 28 Dec 2026 10:13:25 +0000
Message-ID: <20261228101345.4087506-4-weh@linux.microsoft.com>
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

Map the per-CPU SynIC SIMP, SIEFP, and SIRBP pages (after validating
non-zero GPAs) and publish their pointers before enabling the
corresponding MSRs. During CPU hotplug teardown and initialization
unwind, withdraw per-CPU SynIC mapping pointers with WRITE_ONCE() and
a compiler barrier before disabling the MSRs and unmapping the pages,
so local interrupt readers cannot dereference stale addresses. Address
the CPUHP callback CPU directly and only disable MSRs that were
actually enabled.

Fixes: 621191d709b1 ("Drivers: hv: Introduce mshv_root module to expose /dev/mshv to VMMs")
Fixes: 5a674ef871fe ("mshv: refactor synic init and cleanup")
Fixes: f1a9e67c1138 ("mshv: limit SynIC management to MSHV-owned resources")
Signed-off-by: Wei Hu <weh@linux.microsoft.com>
---
 drivers/hv/mshv_synic.c | 173 ++++++++++++++++++++++------------------
 1 file changed, 94 insertions(+), 79 deletions(-)

diff --git a/drivers/hv/mshv_synic.c b/drivers/hv/mshv_synic.c
index 7c168e5a740d..7ab295884276 100644
--- a/drivers/hv/mshv_synic.c
+++ b/drivers/hv/mshv_synic.c
@@ -28,33 +28,31 @@ static int mshv_sint_irq = -1; /* Linux IRQ for mshv_sint_vector */
 
 static u32 synic_event_ring_get_queued_port(u32 sint_index)
 {
-	struct hv_synic_event_ring_page **event_ring_page;
+	struct hv_synic_event_ring_page *event_ring_page;
 	volatile struct hv_synic_event_ring *ring;
 	struct hv_synic_pages *spages;
-	u8 **synic_eventring_tail;
+	u8 *eventring_tail;
 	u32 message;
 	u8 tail;
 
 	spages = this_cpu_ptr(synic_pages);
-	event_ring_page = &spages->synic_event_ring_page;
-	synic_eventring_tail = (u8 **)this_cpu_ptr(hv_synic_eventring_tail);
+	event_ring_page = READ_ONCE(spages->synic_event_ring_page);
+	eventring_tail = READ_ONCE(*this_cpu_ptr(hv_synic_eventring_tail));
 
-	if (unlikely(!*synic_eventring_tail)) {
+	if (unlikely(!eventring_tail)) {
 		pr_debug("Missing synic event ring tail!\n");
 		return 0;
 	}
-	tail = (*synic_eventring_tail)[sint_index];
+	tail = eventring_tail[sint_index];
 
-	if (unlikely(!*event_ring_page)) {
+	if (unlikely(!event_ring_page)) {
 		pr_debug("Missing synic event ring page!\n");
 		return 0;
 	}
 
-	ring = &(*event_ring_page)->sint_event_ring[sint_index];
+	ring = &event_ring_page->sint_event_ring[sint_index];
 
-	/*
-	 * Get the message.
-	 */
+	/* Get the message. */
 	message = ring->data[tail];
 
 	if (!message) {
@@ -78,9 +76,6 @@ static u32 synic_event_ring_get_queued_port(u32 sint_index)
 			mb();
 			message = ring->data[tail];
 
-			/*
-			 * Ok, lets bail out.
-			 */
 			if (!message)
 				return 0;
 		}
@@ -88,15 +83,13 @@ static u32 synic_event_ring_get_queued_port(u32 sint_index)
 		ring->signal_masked = 1;
 	}
 
-	/*
-	 * Clear the message in the ring buffer.
-	 */
+	/* Clear the message in the ring buffer. */
 	ring->data[tail] = 0;
 
 	if (++tail == HV_SYNIC_EVENT_RING_MESSAGE_COUNT)
 		tail = 0;
 
-	(*synic_eventring_tail)[sint_index] = tail;
+	eventring_tail[sint_index] = tail;
 
 	return message;
 }
@@ -408,16 +401,17 @@ mshv_intercept_isr(struct hv_message *msg)
 void mshv_isr(void)
 {
 	struct hv_synic_pages *spages = this_cpu_ptr(synic_pages);
-	struct hv_message_page **msg_page = &spages->hyp_synic_message_page;
+	struct hv_message_page *msg_page;
 	struct hv_message *msg;
 	bool handled;
 
-	if (unlikely(!(*msg_page))) {
+	msg_page = READ_ONCE(spages->hyp_synic_message_page);
+	if (unlikely(!msg_page)) {
 		pr_debug("Missing synic page!\n");
 		return;
 	}
 
-	msg = &((*msg_page)->sint_message[HV_SYNIC_INTERCEPTION_SINT_INDEX]);
+	msg = &msg_page->sint_message[HV_SYNIC_INTERCEPTION_SINT_INDEX];
 
 	/*
 	 * If the type isn't set, there isn't really a message;
@@ -462,12 +456,11 @@ static int mshv_synic_cpu_init(unsigned int cpu)
 	union hv_synic_siefp siefp;
 	union hv_synic_sirbp sirbp;
 	union hv_synic_sint sint;
-	struct hv_synic_pages *spages = this_cpu_ptr(synic_pages);
-	struct hv_message_page **msg_page = &spages->hyp_synic_message_page;
-	struct hv_synic_event_flags_page **event_flags_page =
-			&spages->synic_event_flags_page;
-	struct hv_synic_event_ring_page **event_ring_page =
-			&spages->synic_event_ring_page;
+	struct hv_synic_pages *spages = per_cpu_ptr(synic_pages, cpu);
+	struct hv_message_page *msg_page = NULL;
+	struct hv_synic_event_flags_page *event_flags_page = NULL;
+	struct hv_synic_event_ring_page *event_ring_page = NULL;
+	bool simp_enabled = false, siefp_enabled = false;
 	/*
 	 * VMBus owns SIMP/SIEFP/SCONTROL when it is active.
 	 * See hv_hyp_synic_enable_regs() for that initialization.
@@ -475,60 +468,70 @@ static int mshv_synic_cpu_init(unsigned int cpu)
 	bool vmbus_active = hv_vmbus_exists();
 
 	/*
-	 * Map the SYNIC message page. When VMBus is not active the
-	 * hypervisor pre-provisions the SIMP GPA but may not set
+	 * Map the SYNIC message page before enabling SIMP so the pointer is
+	 * valid before the hypervisor starts using it. When VMBus is not
+	 * active the hypervisor pre-provisions the SIMP GPA but may not set
 	 * simp_enabled — enable it here.
 	 */
 	simp.as_uint64 = hv_get_non_nested_msr(HV_MSR_SIMP);
+	if (simp.base_simp_gpa)
+		msg_page = memremap(simp.base_simp_gpa << HV_HYP_PAGE_SHIFT,
+				    HV_HYP_PAGE_SIZE, MEMREMAP_WB);
+	if (!msg_page)
+		goto cleanup_simp;
+	WRITE_ONCE(spages->hyp_synic_message_page, msg_page);
 	if (!vmbus_active) {
 		simp.simp_enabled = true;
 		hv_set_non_nested_msr(HV_MSR_SIMP, simp.as_uint64);
+		simp_enabled = true;
 	}
-	*msg_page = memremap(simp.base_simp_gpa << HV_HYP_PAGE_SHIFT,
-			     HV_HYP_PAGE_SIZE,
-			     MEMREMAP_WB);
-
-	if (!(*msg_page))
-		goto cleanup_simp;
 
 	/*
-	 * Map the event flags page. Same as SIMP: enable when
-	 * VMBus is not active, already enabled by VMBus otherwise.
+	 * Map the event flags page before enabling SIEFP. Same as SIMP:
+	 * enable when VMBus is not active, already enabled by VMBus
+	 * otherwise.
 	 */
 	siefp.as_uint64 = hv_get_non_nested_msr(HV_MSR_SIEFP);
+	if (siefp.base_siefp_gpa)
+		event_flags_page =
+			memremap(siefp.base_siefp_gpa << HV_HYP_PAGE_SHIFT,
+				 HV_HYP_PAGE_SIZE, MEMREMAP_WB);
+	if (!event_flags_page)
+		goto cleanup_siefp;
+	WRITE_ONCE(spages->synic_event_flags_page, event_flags_page);
 	if (!vmbus_active) {
 		siefp.siefp_enabled = true;
 		hv_set_non_nested_msr(HV_MSR_SIEFP, siefp.as_uint64);
+		siefp_enabled = true;
 	}
-	*event_flags_page = memremap(siefp.base_siefp_gpa << HV_HYP_PAGE_SHIFT,
-				     HV_HYP_PAGE_SIZE, MEMREMAP_WB);
-
-	if (!(*event_flags_page))
-		goto cleanup_siefp;
 
 	/* Setup the Synic's event ring page */
 	sirbp.as_uint64 = hv_get_non_nested_msr(HV_MSR_SIRBP);
 
 	if (hv_root_partition()) {
-		*event_ring_page = memremap(sirbp.base_sirbp_gpa << HV_HYP_PAGE_SHIFT,
-					    HV_HYP_PAGE_SIZE, MEMREMAP_WB);
+		if (sirbp.base_sirbp_gpa)
+			event_ring_page =
+				memremap(sirbp.base_sirbp_gpa <<
+					 HV_HYP_PAGE_SHIFT,
+					 HV_HYP_PAGE_SIZE, MEMREMAP_WB);
 
-		if (!(*event_ring_page))
+		if (!event_ring_page)
 			goto cleanup_siefp;
 	} else {
 		/*
 		 * On L1VH the hypervisor does not provide a SIRBP page.
 		 * Allocate one and program its GPA into the MSR.
 		 */
-		*event_ring_page = (struct hv_synic_event_ring_page *)
+		event_ring_page = (struct hv_synic_event_ring_page *)
 			get_zeroed_page(GFP_KERNEL);
 
-		if (!(*event_ring_page))
+		if (!event_ring_page)
 			goto cleanup_siefp;
 
-		sirbp.base_sirbp_gpa = virt_to_phys(*event_ring_page)
+		sirbp.base_sirbp_gpa = virt_to_phys(event_ring_page)
 				>> HV_HYP_PAGE_SHIFT;
 	}
+	WRITE_ONCE(spages->synic_event_ring_page, event_ring_page);
 
 	sirbp.sirbp_enabled = true;
 	hv_set_non_nested_msr(HV_MSR_SIRBP, sirbp.as_uint64);
@@ -565,19 +568,24 @@ static int mshv_synic_cpu_init(unsigned int cpu)
 	return 0;
 
 cleanup_siefp:
-	if (*event_flags_page)
-		memunmap(*event_flags_page);
-	if (!vmbus_active) {
+	WRITE_ONCE(spages->synic_event_ring_page, NULL);
+	WRITE_ONCE(spages->synic_event_flags_page, NULL);
+	barrier();
+	if (siefp_enabled) {
 		siefp.siefp_enabled = false;
 		hv_set_non_nested_msr(HV_MSR_SIEFP, siefp.as_uint64);
 	}
+	if (event_flags_page)
+		memunmap(event_flags_page);
 cleanup_simp:
-	if (*msg_page)
-		memunmap(*msg_page);
-	if (!vmbus_active) {
+	WRITE_ONCE(spages->hyp_synic_message_page, NULL);
+	barrier();
+	if (simp_enabled) {
 		simp.simp_enabled = false;
 		hv_set_non_nested_msr(HV_MSR_SIMP, simp.as_uint64);
 	}
+	if (msg_page)
+		memunmap(msg_page);
 
 	return -EFAULT;
 }
@@ -586,15 +594,17 @@ static int mshv_synic_cpu_exit(unsigned int cpu)
 {
 	union hv_synic_sint sint;
 	union hv_synic_sirbp sirbp;
-	struct hv_synic_pages *spages = this_cpu_ptr(synic_pages);
-	struct hv_message_page **msg_page = &spages->hyp_synic_message_page;
-	struct hv_synic_event_flags_page **event_flags_page =
-		&spages->synic_event_flags_page;
-	struct hv_synic_event_ring_page **event_ring_page =
-		&spages->synic_event_ring_page;
+	struct hv_synic_pages *spages = per_cpu_ptr(synic_pages, cpu);
+	struct hv_message_page *msg_page;
+	struct hv_synic_event_flags_page *event_flags_page;
+	struct hv_synic_event_ring_page *event_ring_page;
 	/* VMBus owns SIMP/SIEFP/SCONTROL when it is active */
 	bool vmbus_active = hv_vmbus_exists();
 
+	msg_page = READ_ONCE(spages->hyp_synic_message_page);
+	event_flags_page = READ_ONCE(spages->synic_event_flags_page);
+	event_ring_page = READ_ONCE(spages->synic_event_ring_page);
+
 	/* Disable the interrupt */
 	sint.as_uint64 = hv_get_non_nested_msr(HV_MSR_SINT0 + HV_SYNIC_INTERCEPTION_SINT_INDEX);
 	sint.masked = true;
@@ -610,28 +620,28 @@ static int mshv_synic_cpu_exit(unsigned int cpu)
 	if (mshv_sint_irq != -1)
 		disable_percpu_irq(mshv_sint_irq);
 
+	/*
+	 * Withdraw per-CPU mapping pointers before disabling SynIC registers
+	 * or unmapping pages so a late interrupt on this CPU cannot
+	 * dereference a stale address.
+	 */
+	WRITE_ONCE(spages->synic_event_ring_page, NULL);
+	WRITE_ONCE(spages->synic_event_flags_page, NULL);
+	WRITE_ONCE(spages->hyp_synic_message_page, NULL);
+	barrier();
+
 	/* Disable SYNIC event ring page owned by MSHV */
 	sirbp.as_uint64 = hv_get_non_nested_msr(HV_MSR_SIRBP);
 	sirbp.sirbp_enabled = false;
 
-	if (hv_root_partition()) {
-		hv_set_non_nested_msr(HV_MSR_SIRBP, sirbp.as_uint64);
-		memunmap(*event_ring_page);
-	} else {
+	if (!hv_root_partition())
 		sirbp.base_sirbp_gpa = 0;
-		hv_set_non_nested_msr(HV_MSR_SIRBP, sirbp.as_uint64);
-		free_page((unsigned long)*event_ring_page);
-	}
+	hv_set_non_nested_msr(HV_MSR_SIRBP, sirbp.as_uint64);
 
-	/*
-	 * Release our mappings of the message and event flags pages.
-	 * When VMBus is not active, we enabled SIMP/SIEFP — disable
-	 * them. Otherwise VMBus owns the MSRs — leave them.
-	 */
-	memunmap(*event_flags_page);
 	if (!vmbus_active) {
 		union hv_synic_simp simp;
 		union hv_synic_siefp siefp;
+		union hv_synic_scontrol sctrl;
 
 		siefp.as_uint64 = hv_get_non_nested_msr(HV_MSR_SIEFP);
 		siefp.siefp_enabled = false;
@@ -640,18 +650,23 @@ static int mshv_synic_cpu_exit(unsigned int cpu)
 		simp.as_uint64 = hv_get_non_nested_msr(HV_MSR_SIMP);
 		simp.simp_enabled = false;
 		hv_set_non_nested_msr(HV_MSR_SIMP, simp.as_uint64);
-	}
-	memunmap(*msg_page);
-
-	/* When VMBus is active it owns SCONTROL — leave it. */
-	if (!vmbus_active) {
-		union hv_synic_scontrol sctrl;
 
 		sctrl.as_uint64 = hv_get_non_nested_msr(HV_MSR_SCONTROL);
 		sctrl.enable = 0;
 		hv_set_non_nested_msr(HV_MSR_SCONTROL, sctrl.as_uint64);
 	}
 
+	if (event_ring_page) {
+		if (hv_root_partition())
+			memunmap(event_ring_page);
+		else
+			free_page((unsigned long)event_ring_page);
+	}
+	if (event_flags_page)
+		memunmap(event_flags_page);
+	if (msg_page)
+		memunmap(msg_page);
+
 	return 0;
 }
 
-- 
2.43.0

