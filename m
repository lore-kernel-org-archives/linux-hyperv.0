Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797079646;
	b=DemONVOMk+zR18BBaLfCUbt47Gu3IB+vg3qJ7o60gYH0dhcwtMRMmNO1n5xKK4i268zG
	 3rV9oI+Cy+fCxIwsgNApBg+Pi6XBHqhAwq1jQ8KgXeUNCxb8romCH09vOgR4u0s2tkqtq
	 krSBPS4bG47QBYMW3/jSxvsjdABcgm8XUNufjvu2l/ladvO4ORl25M8BYq1P2dpB/ri2E
	 xq15VPQC7bT9om+jZ3WylEgcGFJ5aBbU0TLEhJM0+4QC1HvabhpdDcuYhkqgLZMpLgXSE
	 fNsKgcfVxEyuHkoNKNJHpkrXBakjB1sv7dgaJI2rIj9OaxdtAbfI2RMnIL+zPxpWq1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797079646;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=Axv8pZXVAx7RHkud4/Ot86tBW6IxiPDfqVBZCfdQLMI=;
	b=R34XY1dki3jPzAIagjoWmJROGiYp0hBBvrdi8uxad3q+i8HD7UVIkGeg6q7eMbi1sphg
	 S8Y5ADGTcocuPOi4XEhfm1hkyE1kv330fk0cB8+NeKCEMEOrx5qUlpG2ajHupXaMKQ1LR
	 Pa0WG4Dguw2kM3MmsvM0ZKqsXDsGaa0QD7t/UlGTm4Lm40ppONbWfIQOqF2gqBtlwRVnM
	 /Ckz+6flvOMzulBhRW32rr5WzOv3msYy4umeumN6UMC2Cex6VTMSfLMX6hsqY+HqE0PTn
	 xRxNPmDpI/5cyiZT5983nHzLoG655aEcmeYpkmnpzGZpqnFIcS9IHXiYKuoW8JElC7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=OetaukU3;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1D6D860A2613;
	Sat, 12 Dec 2026 12:47:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D6D860A2613
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=OetaukU3
Received: by linux.microsoft.com (Postfix, from userid 1127)
	id 59C4720B716E; Sat, 12 Dec 2026 04:47:21 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 59C4720B716E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797079641;
	bh=Axv8pZXVAx7RHkud4/Ot86tBW6IxiPDfqVBZCfdQLMI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=OetaukU3vKho4AAnYe3wkD2PzNNMcPM4499yMck443jk/HaGuQ9Ebd2rPSp/YoFoY
	 g1evMJwW/oOp+SwQb3JslYVNvABGtql4y3uxkiZ3NPjdKg5EGNQLnuBa36JJB2LYnU
	 BDPT7DwqetwGRlWpcSK0FleTkdUrmei/U+O8saBc=
From: Saurabh Sengar <ssengar@linux.microsoft.com>
To: Thomas Gleixner <tglx@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>
Cc: Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H . Peter Anvin" <hpa@zytor.com>,
	Tony Luck <tony.luck@intel.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	linux-kernel@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-edac@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-hyperv@vger.kernel.org,
	ssengar@microsoft.com,
	srivatsa@csail.mit.edu,
	jloeser@linux.microsoft.com,
	dwmw2@infradead.org,
	epetron@amazon.de,
	will@kernel.org,
	tatashin@kernel.org,
	Saurabh Sengar <ssengar@linux.microsoft.com>
Subject: [RFC PATCH 7/7] Drivers: hv: vmbus: Use cpuhp_setup_state_parallel()
Date: Sat, 12 Dec 2026 04:46:15 -0800
Message-ID: <20261212124607.1623011-16-ssengar@linux.microsoft.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261212124607.1623011-9-ssengar@linux.microsoft.com>
References: <20261212124607.1623011-9-ssengar@linux.microsoft.com>
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3435; h=from:subject; bh=x+8y/HK61vNlGcMTIvk2g7rtprwCJhtfXLaSDnOq60E=; b=owGbwMvMwCEWLbPt5a+0zmWMp9WSGLJlnaQtnvlIXOn+Elh9yMTJx+an2N01Kwpmyz1YG19SdSzu s+j8jlIWBjEOBlkxRZa+lVlnOmr/FwedmuUJM4eVCWQIAxenAEzkbhvD/3hZ/z11mStCtRgLD1Rck3 kgWJw4yXxmX6Zy5laWgLz5KowMPS8mTXXLKpESOs6+8QV/3v0r7Fq7snbo18lPmz4zKKSNCwA=
X-Developer-Key: i=ssengar@linux.microsoft.com; a=openpgp; fpr=3F2932AC0DF7420672238910E09B0C5566708427
Content-Transfer-Encoding: 8bit

vmbus_alloc_synic_and_connect() initializes the SynIC on all online
CPUs by queuing a work item on each CPU and then waiting for all of
them. Commit 87c9741a38c4 ("Drivers: hv: vmbus: Optimize boot time by
concurrent execution of hv_synic_init()") added this because doing it
on one CPU after the other made hv_acpi_init() take about 3 seconds on
a system with 1780 CPUs. The hotplug state for CPUs coming online later
is then registered without invoking the callbacks.

cpuhp_setup_state_parallel() now provides the same thing: it registers
the hotplug state and invokes the startup callback at the same time on
all online CPUs that have reached the state, which are the CPUs
cpuhp_setup_state() would invoke it on. Use it instead of the
open-coded version. hv_synic_init() now runs in the hotplug thread of
each CPU, which is also where it runs when a CPU comes online later.

This doesn't change the boot time. In a VM with 640 vCPUs and the VMBus
driver built in, hv_acpi_init() takes about 13 ms before and about 14 ms
after this change.

The conversion also avoids leaving the SynIC enabled when registering
the hotplug state fails. Previously, hv_synic_init() had already run on
all online CPUs at that point, and hv_synic_free() freed the message and
event pages while the SynIC still pointed at them. On arm64, the per-CPU
VMBus IRQ was also left enabled when vmbus_bus_init() freed it, which
triggers a WARN in free_percpu_irq(). cpuhp_setup_state_parallel()
doesn't invoke the callbacks when it can't register the state.

Signed-off-by: Saurabh Sengar <ssengar@linux.microsoft.com>
---
 drivers/hv/vmbus_drv.c | 39 ++++++---------------------------------
 1 file changed, 6 insertions(+), 33 deletions(-)

diff --git a/drivers/hv/vmbus_drv.c b/drivers/hv/vmbus_drv.c
index c8330fffb138..dceae9af8588 100644
--- a/drivers/hv/vmbus_drv.c
+++ b/drivers/hv/vmbus_drv.c
@@ -1400,48 +1400,21 @@ static irqreturn_t vmbus_percpu_isr(int irq, void *dev_id)
 	return IRQ_HANDLED;
 }
 
-static void vmbus_percpu_work(struct work_struct *work)
-{
-	unsigned int cpu = smp_processor_id();
-
-	hv_synic_init(cpu);
-}
-
 static int vmbus_alloc_synic_and_connect(void)
 {
-	int ret, cpu;
-	struct work_struct __percpu *works;
+	int ret;
 
 	ret = hv_synic_alloc();
 	if (ret < 0)
 		goto err_alloc;
 
-	works = alloc_percpu(struct work_struct);
-	if (!works) {
-		ret = -ENOMEM;
-		goto err_alloc;
-	}
-
 	/*
-	 * Initialize the per-cpu interrupt state and stimer state.
-	 * Then connect to the host.
+	 * Initialize the SynIC on all online CPUs in parallel and register
+	 * the callbacks for CPU online/offline. Then connect to the host.
 	 */
-	cpus_read_lock();
-	for_each_online_cpu(cpu) {
-		struct work_struct *work = per_cpu_ptr(works, cpu);
-
-		INIT_WORK(work, vmbus_percpu_work);
-		schedule_work_on(cpu, work);
-	}
-
-	for_each_online_cpu(cpu)
-		flush_work(per_cpu_ptr(works, cpu));
-
-	/* Register the callbacks for possible CPU online/offline'ing */
-	ret = cpuhp_setup_state_nocalls_cpuslocked(CPUHP_AP_ONLINE_DYN, "hyperv/vmbus:online",
-						   hv_synic_init, hv_synic_cleanup);
-	cpus_read_unlock();
-	free_percpu(works);
+	ret = cpuhp_setup_state_parallel(CPUHP_AP_ONLINE_DYN,
+					 "hyperv/vmbus:online",
+					 hv_synic_init, hv_synic_cleanup, 0);
 	if (ret < 0)
 		goto err_alloc;
 	hyperv_cpuhp_online = ret;
-- 
2.43.0

