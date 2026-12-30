Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798610216;
	b=JUR1cZFFfmBXnq8NcTO9XQjHH+lxRRvrpabisl/iQsd78MHDEmG9OH3nhbcoGiVfcfJW
	 ONemsXV7Fq064pemIbrRFxRuOCOlSCihOJshJgPgCRQREXliolB14QulpYKRRR4koZ/Au
	 jkzthb7NYWzApL5MPl1qRh1v52vDBBGu2rFnprEGoA4XqyU0vbs05uqz2g5r2VbjXjVKp
	 FB1eZ1p65KnaE3b8B7IMdl/1Tcm8QAhmUPKJlbaKuS7+wF8+bOp8GCV9/Qhm4ib/NqIER
	 AZoRFHZVPaZgo+rWMJyxiBdX9bfE7ultM6E2N3ovGti9Weu2PYdWZZN3tWmi5XWQIPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798610216;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Spam-Status:X-Spam-Checker-Version;
	bh=mt0nPFV8yxZsC/Jr+i9o7gCknrry8mEzme6fp9SO5v4=;
	b=jv5cDyWjyLltDzAPF8y4aeGZxMb5rkMhGrtaHBE2kblkHcpJ2SHOYUjDmvr3xidSAPnf
	 I9j4WXtGfJm1xmUCTTZqSsh9TiZeibjui1/wkrsyKwjzqrZ9dnbfz0puZmW81NpLCAvfB
	 K7KqYJZ3pUibXnRKDV6APapobSCXD/EJItZO7d6DjIDKmPyCNt8B0p29WRHczbJF0ZObB
	 +h68llitUoo2gzJU1kbXog4illpIbCbEINGjhNcEBXS+IX/43mZCwy+uqn3DH22YpLiJe
	 guTL6tQHDjg90NHjekP62Qer2+n8+9KkBZkiic27/Dv1w9z9sMWsa9ZHfRsGOlpt18A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=sWXu9h8g;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C68BC606A31F;
	Wed, 30 Dec 2026 05:56:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C68BC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=sWXu9h8g
Received: from UbuntuVM-22.efytirfs5hsengjwslc1ligxab.xx.internal.cloudapp.net (unknown [20.112.67.58])
	by linux.microsoft.com (Postfix) with ESMTPSA id B3FF120B7167;
	Tue, 29 Dec 2026 21:56:44 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com B3FF120B7167
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1798610204;
	bh=mt0nPFV8yxZsC/Jr+i9o7gCknrry8mEzme6fp9SO5v4=;
	h=From:To:Cc:Subject:Date:From;
	b=sWXu9h8gQbzvIbYLSXGm4kYjJTnHcIF1JcsrxpVXLk5XJRGx1eDgdP+xbv1q8b7NA
	 kHAHO4G5zjll+itP/t3vJMS5juPbHgtDFX6gmBGHPFeXF43XqfeIaGEkFv5OTSAd9o
	 3JY6vg2+pO4AIP9NQ8xTliyNHbeQXlUPjd1hubi0=
From: Hardik Garg <hargar@linux.microsoft.com>
To: Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Hamza Mahfooz <hamza@kernel.org>,
	Allen Pais <apais@linux.microsoft.com>,
	Michael Kelley <mhklinux@outlook.com>
Cc: Naman Jain <namjain@linux.microsoft.com>,
	Saurabh Sengar <ssengar@linux.microsoft.com>,
	Roman Kisel <vdso@mailbox.org>,
	linux-hyperv@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] mshv_vtl: Set up the register page on all CPUs or none
Date: Wed, 30 Dec 2026 05:56:39 +0000
Message-Id: <20261230055639.757132-1-hargar@linux.microsoft.com>
X-Mailer: git-send-email 2.34.1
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

When the hypervisor provides the intercept page, mshv_vtl_alloc_context()
sets up a register page on each CPU as it comes online. If allocating or
enabling the page fails, it only warns, and the CPU comes online without
a register page. The global mshv_has_reg_page is set as soon as setup
succeeds on any CPU, and MSHV_CAP_REGISTER_PAGE returns it to user
space. User space checks the capability once and then maps the register
page of every CPU, so it gets SIGBUS on a CPU without one. Commit
874194a8de75 ("mshv_vtl: Check per-CPU register page before mmap")
turned the NULL pointer dereference on that path into SIGBUS, but the
capability still reports a register page that a CPU does not have.

Decide once whether the register page is used, and then require it on
every CPU:

- Allocate the register pages of all possible CPUs up front with
  vzalloc(), so that a CPU coming online only has to enable its page.
- Some hypervisors reject HV_X64_REGISTER_REG_PAGE even though they
  provide the intercept page, and user space can do without it. Support
  does not depend on the CPU, so try to enable the page on the CPU
  running the driver init. If that fails, free the pages and run without
  them.
- Otherwise, fail the online of any CPU whose register page cannot be
  enabled, which fails the driver init for the CPUs online at that time.
  Log the error with pr_err() instead of WARN(), as it comes from the
  hypervisor, not from a kernel bug.

Replace mshv_has_reg_page with a check of the page allocation, which is
made before the hotplug state is set up and does not change after that.
As before, the register pages are not freed when the driver is removed,
as nothing disables their overlays.

Fixes: 7bfe3b8ea6e3 ("Drivers: hv: Introduce mshv_vtl driver")
Reported-by: Michael Kelley <mhklinux@outlook.com>
Closes: https://lore.kernel.org/all/SN6PR02MB4157E82658A24F00691EEC8BD4832@SN6PR02MB4157.namprd02.prod.outlook.com/
Link: https://lore.kernel.org/linux-hyperv/SN6PR02MB4157CF364DA2C0CC657A6DCBD450A@SN6PR02MB4157.namprd02.prod.outlook.com/
Suggested-by: Michael Kelley <mhklinux@outlook.com>
Signed-off-by: Hardik Garg <hargar@linux.microsoft.com>
---
Changes in v2:
- Allocate the register pages of all possible CPUs up front with
  vzalloc() and enable them from the existing hotplug state, instead of
  allocating them per CPU from a separate hotplug state (Michael).
- Probe the register page once during driver init and run without it
  if the hypervisor rejects it. After that, fail the CPU online instead
  of falling back. This removes the per-CPU state tracking, the teardown
  callback and the RCU and acquire/release ordering (Michael).
- Keep the comment that CPU hotplug is not supported in VTL2 (Michael).
- Change the subject to match the new approach.
- Drop Naman's Acked-by, as the patch was reworked.
- Rebase on hyperv-next.

v1: https://lore.kernel.org/all/20261214213358.547122-1-hargar@linux.microsoft.com/

 drivers/hv/mshv_vtl_main.c | 82 +++++++++++++++++++++++++++-----------
 1 file changed, 59 insertions(+), 23 deletions(-)

diff --git a/drivers/hv/mshv_vtl_main.c b/drivers/hv/mshv_vtl_main.c
index b71e441308f0..c4651d7cb235 100644
--- a/drivers/hv/mshv_vtl_main.c
+++ b/drivers/hv/mshv_vtl_main.c
@@ -55,7 +55,12 @@ static wait_queue_head_t fd_wait_queue;
 static bool has_message;
 static struct eventfd_ctx *flag_eventfds[HV_EVENT_FLAGS_COUNT];
 static DEFINE_MUTEX(flag_lock);
-static bool __read_mostly mshv_has_reg_page;
+
+/*
+ * Register pages of all possible CPUs, or NULL if the register page is not
+ * used. Never freed, as nothing disables the hypervisor overlays on them.
+ */
+static void *mshv_vtl_reg_pages __read_mostly;
 
 /* hvcall code is of type u16, allocate a bitmap of size (1 << 16) to accommodate it */
 #define MAX_BITMAP_SIZE ((U16_MAX + 1) / 8)
@@ -86,7 +91,6 @@ struct mshv_vtl {
 
 struct mshv_vtl_per_cpu {
 	struct mshv_vtl_run *run;
-	struct page *reg_page;
 };
 
 /* SYNIC_OVERLAY_PAGE_MSR - internal, identical to hv_synic_simp */
@@ -164,7 +168,7 @@ mshv_ioctl_check_extension(void __user *user_arg)
 	case MSHV_CAP_CORE_API_STABLE:
 		return 0;
 	case MSHV_CAP_REGISTER_PAGE:
-		return mshv_has_reg_page;
+		return !!mshv_vtl_reg_pages;
 	case MSHV_CAP_VTL_RETURN_ACTION:
 		return mshv_vsm_capabilities.return_action_available;
 	case MSHV_CAP_DR6_SHARED:
@@ -216,35 +220,53 @@ static struct mshv_vtl_run *mshv_vtl_cpu_run(int cpu)
 
 static struct page *mshv_vtl_cpu_reg_page(int cpu)
 {
-	return *per_cpu_ptr(&mshv_vtl_per_cpu.reg_page, cpu);
+	return vmalloc_to_page(mshv_vtl_reg_pages + cpu * PAGE_SIZE);
 }
 
-static void mshv_vtl_configure_reg_page(struct mshv_vtl_per_cpu *per_cpu)
+/* Enable @reg_page as the register page of the current CPU. */
+static int mshv_vtl_configure_reg_page(struct page *reg_page)
 {
 	struct hv_register_assoc reg_assoc = {};
 	union hv_synic_overlay_page_msr overlay = {};
-	struct page *reg_page;
-
-	reg_page = alloc_page(GFP_KERNEL | __GFP_ZERO | __GFP_RETRY_MAYFAIL);
-	if (!reg_page) {
-		WARN(1, "failed to allocate register page\n");
-		return;
-	}
 
 	overlay.enabled = 1;
 	overlay.pfn = page_to_hvpfn(reg_page);
 	reg_assoc.name = HV_X64_REGISTER_REG_PAGE;
 	reg_assoc.value.reg64 = overlay.as_uint64;
 
-	if (hv_call_set_vp_registers(HV_VP_INDEX_SELF, HV_PARTITION_ID_SELF,
-				     1, input_vtl_zero, &reg_assoc)) {
-		WARN(1, "failed to setup register page\n");
-		__free_page(reg_page);
-		return;
+	return hv_call_set_vp_registers(HV_VP_INDEX_SELF, HV_PARTITION_ID_SELF,
+					1, input_vtl_zero, &reg_assoc);
+}
+
+static int mshv_vtl_setup_reg_pages(void)
+{
+	void *reg_pages;
+	int cpu, ret;
+
+	/* Each page is mapped to user space on its own, so use PAGE_SIZE. */
+	reg_pages = vzalloc(array_size(nr_cpu_ids, PAGE_SIZE));
+	if (!reg_pages)
+		return -ENOMEM;
+
+	/*
+	 * Some hypervisors reject the register page even though they provide
+	 * the intercept page, and user space can do without it. Support does
+	 * not depend on the CPU, so try it on this one and use the register
+	 * page on all CPUs or none.
+	 */
+	cpu = get_cpu();
+	ret = mshv_vtl_configure_reg_page(vmalloc_to_page(reg_pages +
+							  cpu * PAGE_SIZE));
+	put_cpu();
+	if (ret) {
+		pr_info("%s: register page not available: %d\n", __func__, ret);
+		vfree(reg_pages);
+		return 0;
 	}
 
-	per_cpu->reg_page = reg_page;
-	mshv_has_reg_page = true;
+	mshv_vtl_reg_pages = reg_pages;
+
+	return 0;
 }
 
 static void mshv_vtl_synic_enable_regs(unsigned int cpu)
@@ -342,14 +364,22 @@ static void mshv_vtl_vmbus_isr(void)
 static int mshv_vtl_alloc_context(unsigned int cpu)
 {
 	struct mshv_vtl_per_cpu *per_cpu = this_cpu_ptr(&mshv_vtl_per_cpu);
+	int ret;
+
+	/* Once the register page is in use, no CPU may come online without it. */
+	if (mshv_vtl_reg_pages) {
+		ret = mshv_vtl_configure_reg_page(mshv_vtl_cpu_reg_page(cpu));
+		if (ret) {
+			pr_err("%s: CPU %u: failed to set up register page: %d\n",
+			       __func__, cpu, ret);
+			return ret;
+		}
+	}
 
 	per_cpu->run = (struct mshv_vtl_run *)__get_free_page(GFP_KERNEL | __GFP_ZERO);
 	if (!per_cpu->run)
 		return -ENOMEM;
 
-	if (mshv_vsm_capabilities.intercept_page_available)
-		mshv_vtl_configure_reg_page(per_cpu);
-
 	mshv_vtl_synic_enable_regs(cpu);
 
 	return 0;
@@ -361,6 +391,12 @@ static int hv_vtl_setup_synic(void)
 {
 	int ret;
 
+	if (mshv_vsm_capabilities.intercept_page_available) {
+		ret = mshv_vtl_setup_reg_pages();
+		if (ret)
+			return ret;
+	}
+
 	/* Use our isr to first filter out packets destined for userspace */
 	hv_setup_vmbus_handler(mshv_vtl_vmbus_isr);
 
@@ -926,7 +962,7 @@ static vm_fault_t mshv_vtl_fault(struct vm_fault *vmf)
 	if (real_off == MSHV_RUN_PAGE_OFFSET) {
 		page = virt_to_page(mshv_vtl_cpu_run(cpu));
 	} else if (real_off == MSHV_REG_PAGE_OFFSET) {
-		if (!mshv_has_reg_page)
+		if (!mshv_vtl_reg_pages)
 			return VM_FAULT_SIGBUS;
 		page = mshv_vtl_cpu_reg_page(cpu);
 	} else {

base-commit: 155cc39c019b5f0a2dbc85601064e09a920129c2
-- 
2.34.1

