Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797284067;
	b=uYtXjxQKbiZiBGA5F8zZ86Zha4NLkX3M6U81sBI19IssSGee+mcEyX4lqS4AmLB/X914
	 Ni38WOzToE17LRnbQIt01qbE3GX6OGY48320Voe06KbE451GD/ISmuZnO0/TZ/cK6+euq
	 GyD45wMQXqLLdIv0d5iDef7sNIoDpxWEdsB9I78CHsVBh475SRrVxwoTMdEt8o/8fNVMr
	 CXwYcdGGpbk0S0hIAMiwQCdR22OXqITBqCk0Zl1x7jR5dVAnNn+Rxoi0wbz75Up9iEnZn
	 WWJu8Zj7LX/s/d6dBK4LUEK6r6mXvHZbx5CTCXVB8nEzOP1tvgxAhLCDNlCsvpDf6MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284067;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Spam-Status:X-Spam-Checker-Version;
	bh=LJixHmc9pXcXUblKjdqLu4nLAGw5YIpnnuzjuWv7o5w=;
	b=vTYcvYy1MjwUMLWllEDSkdeC62s2ndk0aBqE+5EuoiufOUgKze90dBvaeQIKC/pRNYd8
	 b9nI0QPB+xYaWZX3H7hIfpW62e8lZeOxNYPttGEc0r53gy9XBVoqWHWzN1cxj2TI5CPGi
	 EH3aQwUPsVfsw9fPDhvYSMQ7jOfRZX9Yylj4dPrLFFpJx6AhJ3/77a+HPzC+/bFIxWMFD
	 AJMx7O3z/O6CtfUOcY7oC8Mv1mmPI7U3lPz4/yEUAN0ajwzWJNvkiyfzcP7qw3CyA6fp9
	 JTRwgNgXT1DgKawbkR85WbTz5glad3+MX9BWNGHq4sJPFhmC1F7N3KEcyHXesi8vYpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=bOG58CZB;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4951A606A6A0;
	Mon, 14 Dec 2026 21:34:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4951A606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=bOG58CZB
Received: from UbuntuVM-22.efytirfs5hsengjwslc1ligxab.xx.internal.cloudapp.net (unknown [20.112.67.58])
	by linux.microsoft.com (Postfix) with ESMTPSA id 5248920B7168;
	Mon, 14 Dec 2026 13:34:09 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 5248920B7168
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797284049;
	bh=LJixHmc9pXcXUblKjdqLu4nLAGw5YIpnnuzjuWv7o5w=;
	h=From:To:Cc:Subject:Date:From;
	b=bOG58CZBiylstVu876ExIEvm1iAKB0IG3cOfWTsOEDzeKKFmaWb8cEebxuuT1Hb9x
	 nFeMRZQmTqEeXofiaJuo5A5+N2ANJMeXv+vCfPIk4yGL+6pKAESgXKP9/x1Z+FL08t
	 HRYIAWPJB9dE4UpVyxjvm23Ic1iawifFidN/CIo8=
From: Hardik Garg <hargar@linux.microsoft.com>
To: Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Michael Kelley <mhklinux@outlook.com>
Cc: Naman Jain <namjain@linux.microsoft.com>,
	Saurabh Sengar <ssengar@linux.microsoft.com>,
	Roman Kisel <romank@linux.microsoft.com>,
	linux-hyperv@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] mshv_vtl: Manage per-CPU register page with its own hotplug state
Date: Mon, 14 Dec 2026 21:33:58 +0000
Message-Id: <20261214213358.547122-1-hargar@linux.microsoft.com>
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

When the hypervisor provides an intercept page, mshv_vtl_alloc_context()
sets up a register page on each CPU as it comes online. If allocating or
enabling the page fails, it only warns, and the CPU comes online without
a register page. The global mshv_has_reg_page is set as soon as setup
succeeds on any CPU, and MSHV_CAP_REGISTER_PAGE returns it to user
space. One flag cannot describe an operation that can succeed on some
CPUs and fail on others. User space checks the capability once and then
maps the register page of every CPU, so it gets SIGBUS on a CPU without
one. Commit 874194a8de75 ("mshv_vtl: Check per-CPU register page before
mmap") turned the NULL pointer dereference on that path into SIGBUS, but
the capability still reports a register page that a CPU does not have.

Move register-page setup to its own CPUHP_AP_ONLINE_DYN hotplug state
with startup and teardown callbacks, and track each CPU's overlay state
(disabled, enabled, or pinned):

- While the driver loads, a hypervisor that provides the intercept page
  may still reject HV_X64_REGISTER_REG_PAGE, and user space can fall
  back to hypercalls. If setup fails on any online CPU, the hotplug core
  rolls back earlier CPUs via teardown, which disables their overlays.
  Pages whose overlays were disabled are freed while any page whose
  disable hypercall failed stays pinned, the state is removed, and
  mshv_has_reg_page stays false. Drop the WARN() calls on setup failure
  so unsupported hypervisors do not trigger panic_on_warn, and log a
  single message on fallback.
- Only when every online CPU succeeds is mshv_has_reg_page published.
  After that, the state stays installed, so a CPU brought online later
  fails to come online if its register page cannot be set up. Reuse
  per_cpu->run in mshv_vtl_alloc_context() so retrying a failed online
  does not leak the previously allocated run page.
- On CPU offline after enablement, teardown marks the page no longer
  ready for new faults before disabling the overlay, and retains
  per_cpu->reg_page so existing user mappings keep their backing page
  and a CPU coming back online can reuse the same page. When the driver
  is removed or fails later in init (hv_vtl_remove_synic()), wait for
  in-flight faults via synchronize_rcu() before freeing disabled pages
  across all possible CPUs.

In mshv_vtl_fault(), check both mshv_has_reg_page and the per-CPU
enabled state (using acquire/release ordering) under an RCU read lock
before taking the page reference, and keep the NULL check for the
hotplug window.

Fixes: 7bfe3b8ea6e3 ("Drivers: hv: Introduce mshv_vtl driver")
Reported-by: Michael Kelley <mhklinux@outlook.com>
Closes: https://lore.kernel.org/all/SN6PR02MB4157E82658A24F00691EEC8BD4832@SN6PR02MB4157.namprd02.prod.outlook.com/
Link: https://lore.kernel.org/linux-hyperv/SN6PR02MB4157CF364DA2C0CC657A6DCBD450A@SN6PR02MB4157.namprd02.prod.outlook.com/
Signed-off-by: Hardik Garg <hargar@linux.microsoft.com>
---
 drivers/hv/mshv_vtl_main.c | 150 +++++++++++++++++++++++++++++++------
 1 file changed, 127 insertions(+), 23 deletions(-)

diff --git a/drivers/hv/mshv_vtl_main.c b/drivers/hv/mshv_vtl_main.c
index 6c1ae645b402..79c8313567a6 100644
--- a/drivers/hv/mshv_vtl_main.c
+++ b/drivers/hv/mshv_vtl_main.c
@@ -84,9 +84,16 @@ struct mshv_vtl {
 	u64 id;
 };
 
+enum mshv_vtl_reg_page_state {
+	MSHV_VTL_REG_PAGE_DISABLED = 0,
+	MSHV_VTL_REG_PAGE_ENABLED,
+	MSHV_VTL_REG_PAGE_PINNED,
+};
+
 struct mshv_vtl_per_cpu {
 	struct mshv_vtl_run *run;
 	struct page *reg_page;
+	enum mshv_vtl_reg_page_state reg_page_state;
 };
 
 /* SYNIC_OVERLAY_PAGE_MSR - internal, identical to hv_synic_simp */
@@ -164,7 +171,7 @@ mshv_ioctl_check_extension(void __user *user_arg)
 	case MSHV_CAP_CORE_API_STABLE:
 		return 0;
 	case MSHV_CAP_REGISTER_PAGE:
-		return mshv_has_reg_page;
+		return READ_ONCE(mshv_has_reg_page);
 	case MSHV_CAP_VTL_RETURN_ACTION:
 		return mshv_vsm_capabilities.return_action_available;
 	case MSHV_CAP_DR6_SHARED:
@@ -214,21 +221,38 @@ static struct mshv_vtl_run *mshv_vtl_cpu_run(int cpu)
 	return *per_cpu_ptr(&mshv_vtl_per_cpu.run, cpu);
 }
 
+/*
+ * Return the register page only while its hypervisor overlay is enabled.
+ * Existing mappings keep their backing page across CPU offline/re-online,
+ * though user space must not rely on register contents while a CPU is
+ * offline.
+ */
 static struct page *mshv_vtl_cpu_reg_page(int cpu)
 {
-	return *per_cpu_ptr(&mshv_vtl_per_cpu.reg_page, cpu);
+	struct mshv_vtl_per_cpu *per_cpu = per_cpu_ptr(&mshv_vtl_per_cpu, cpu);
+
+	/* Pairs with smp_store_release() in mshv_vtl_reg_page_online(). */
+	if (smp_load_acquire(&per_cpu->reg_page_state) !=
+	    MSHV_VTL_REG_PAGE_ENABLED)
+		return NULL;
+
+	return READ_ONCE(per_cpu->reg_page);
 }
 
-static void mshv_vtl_configure_reg_page(struct mshv_vtl_per_cpu *per_cpu)
+static int mshv_vtl_reg_page_online(unsigned int cpu)
 {
+	struct mshv_vtl_per_cpu *per_cpu = this_cpu_ptr(&mshv_vtl_per_cpu);
 	struct hv_register_assoc reg_assoc = {};
 	union hv_synic_overlay_page_msr overlay = {};
-	struct page *reg_page;
+	struct page *reg_page = per_cpu->reg_page;
+	int ret;
 
-	reg_page = alloc_page(GFP_KERNEL | __GFP_ZERO | __GFP_RETRY_MAYFAIL);
+	/* Reuse the page of a CPU coming back online; user space may map it. */
 	if (!reg_page) {
-		WARN(1, "failed to allocate register page\n");
-		return;
+		reg_page = alloc_page(GFP_KERNEL | __GFP_ZERO |
+				      __GFP_RETRY_MAYFAIL);
+		if (!reg_page)
+			return -ENOMEM;
 	}
 
 	overlay.enabled = 1;
@@ -236,15 +260,67 @@ static void mshv_vtl_configure_reg_page(struct mshv_vtl_per_cpu *per_cpu)
 	reg_assoc.name = HV_X64_REGISTER_REG_PAGE;
 	reg_assoc.value.reg64 = overlay.as_uint64;
 
-	if (hv_call_set_vp_registers(HV_VP_INDEX_SELF, HV_PARTITION_ID_SELF,
-				     1, input_vtl_zero, &reg_assoc)) {
-		WARN(1, "failed to setup register page\n");
-		__free_page(reg_page);
-		return;
+	ret = hv_call_set_vp_registers(HV_VP_INDEX_SELF, HV_PARTITION_ID_SELF,
+				       1, input_vtl_zero, &reg_assoc);
+	if (ret) {
+		if (!per_cpu->reg_page)
+			__free_page(reg_page);
+		if (READ_ONCE(mshv_has_reg_page))
+			pr_warn("%s: CPU %u: failed to setup register page: %d\n",
+				__func__, cpu, ret);
+		return ret;
 	}
 
-	per_cpu->reg_page = reg_page;
-	mshv_has_reg_page = true;
+	if (!per_cpu->reg_page)
+		WRITE_ONCE(per_cpu->reg_page, reg_page);
+	/* Publish after the page is zeroed and registered with the hypervisor. */
+	smp_store_release(&per_cpu->reg_page_state, MSHV_VTL_REG_PAGE_ENABLED);
+
+	return 0;
+}
+
+static int mshv_vtl_reg_page_offline(unsigned int cpu)
+{
+	struct mshv_vtl_per_cpu *per_cpu = this_cpu_ptr(&mshv_vtl_per_cpu);
+	struct hv_register_assoc reg_assoc = {
+		.name = HV_X64_REGISTER_REG_PAGE,
+	};
+	int ret;
+
+	if (!per_cpu->reg_page ||
+	    per_cpu->reg_page_state == MSHV_VTL_REG_PAGE_DISABLED)
+		return 0;
+
+	/* Withdraw fault readiness before disabling the hypervisor overlay. */
+	WRITE_ONCE(per_cpu->reg_page_state, MSHV_VTL_REG_PAGE_PINNED);
+
+	ret = hv_call_set_vp_registers(HV_VP_INDEX_SELF, HV_PARTITION_ID_SELF,
+				       1, input_vtl_zero, &reg_assoc);
+	if (ret) {
+		pr_warn("%s: CPU %u: failed to disable the register page: %d\n",
+			__func__, cpu, ret);
+		return 0;
+	}
+
+	WRITE_ONCE(per_cpu->reg_page_state, MSHV_VTL_REG_PAGE_DISABLED);
+
+	return 0;
+}
+
+static void mshv_vtl_free_disabled_reg_pages(void)
+{
+	unsigned int cpu;
+
+	for_each_possible_cpu(cpu) {
+		struct mshv_vtl_per_cpu *per_cpu =
+			per_cpu_ptr(&mshv_vtl_per_cpu, cpu);
+
+		if (per_cpu->reg_page &&
+		    per_cpu->reg_page_state == MSHV_VTL_REG_PAGE_DISABLED) {
+			__free_page(per_cpu->reg_page);
+			per_cpu->reg_page = NULL;
+		}
+	}
 }
 
 static void mshv_vtl_synic_enable_regs(unsigned int cpu)
@@ -343,19 +419,18 @@ static int mshv_vtl_alloc_context(unsigned int cpu)
 {
 	struct mshv_vtl_per_cpu *per_cpu = this_cpu_ptr(&mshv_vtl_per_cpu);
 
-	per_cpu->run = (struct mshv_vtl_run *)__get_free_page(GFP_KERNEL | __GFP_ZERO);
+	if (!per_cpu->run)
+		per_cpu->run = (struct mshv_vtl_run *)__get_free_page(GFP_KERNEL | __GFP_ZERO);
 	if (!per_cpu->run)
 		return -ENOMEM;
 
-	if (mshv_vsm_capabilities.intercept_page_available)
-		mshv_vtl_configure_reg_page(per_cpu);
-
 	mshv_vtl_synic_enable_regs(cpu);
 
 	return 0;
 }
 
 static int mshv_vtl_cpuhp_online;
+static int mshv_vtl_cpuhp_reg_page;
 
 static int hv_vtl_setup_synic(void)
 {
@@ -373,11 +448,42 @@ static int hv_vtl_setup_synic(void)
 
 	mshv_vtl_cpuhp_online = ret;
 
+	if (!mshv_vsm_capabilities.intercept_page_available)
+		return 0;
+
+	/*
+	 * The hypervisor may not support the register page even though it
+	 * provides the intercept page. User space can do without it, so fall
+	 * back to hypercalls if setup fails on any online CPU.
+	 */
+	ret = cpuhp_setup_state(CPUHP_AP_ONLINE_DYN,
+				"hyperv/vtl/reg_page:online",
+				mshv_vtl_reg_page_online,
+				mshv_vtl_reg_page_offline);
+	if (ret < 0) {
+		/* Safe: mshv_has_reg_page was never true, so no mappings exist. */
+		mshv_vtl_free_disabled_reg_pages();
+		pr_info("%s: register page not available: %d\n", __func__, ret);
+		return 0;
+	}
+
+	mshv_vtl_cpuhp_reg_page = ret;
+	/* Publish after all online CPUs have set up per_cpu->reg_page. */
+	smp_store_release(&mshv_has_reg_page, true);
+
 	return 0;
 }
 
 static void hv_vtl_remove_synic(void)
 {
+	if (mshv_vtl_cpuhp_reg_page) {
+		WRITE_ONCE(mshv_has_reg_page, false);
+		cpuhp_remove_state(mshv_vtl_cpuhp_reg_page);
+		mshv_vtl_cpuhp_reg_page = 0;
+		/* Wait for in-flight mshv_vtl_fault() calls to finish get_page(). */
+		synchronize_rcu();
+		mshv_vtl_free_disabled_reg_pages();
+	}
 	cpuhp_remove_state(mshv_vtl_cpuhp_online);
 	hv_setup_vmbus_handler(vmbus_isr);
 }
@@ -918,15 +1024,13 @@ static vm_fault_t mshv_vtl_fault(struct vm_fault *vmf)
 
 	if (cpu >= nr_cpu_ids || !cpu_online(cpu))
 		return VM_FAULT_SIGBUS;
-	/*
-	 * CPU Hotplug is not supported in VTL2 in OpenHCL, where this kernel driver exists.
-	 * CPU is expected to remain online after above cpu_online() check.
-	 */
 
+	guard(rcu)();
 	if (real_off == MSHV_RUN_PAGE_OFFSET) {
 		page = virt_to_page(mshv_vtl_cpu_run(cpu));
 	} else if (real_off == MSHV_REG_PAGE_OFFSET) {
-		if (!mshv_has_reg_page)
+		/* Pairs with smp_store_release() in hv_vtl_setup_synic(). */
+		if (!smp_load_acquire(&mshv_has_reg_page))
 			return VM_FAULT_SIGBUS;
 		page = mshv_vtl_cpu_reg_page(cpu);
 	} else {

base-commit: 5195e9cbd13d14fc0ae29b4ae57399b690caa7fa
-- 
2.34.1

