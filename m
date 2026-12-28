Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798452859;
	b=QNnWTabcgoNuhjyHtB1d1ScE2Ff12w/lxmnqh+uPvi1+QsmWdSW6XK8xJzVQ22Ijrt8D
	 fJjybB5DNU5qzlXWUw81twj1A/Nc5yAE9GRP6mCOXSGiN1k2lOH8T9YGfW3L2q9tf0EQd
	 yE5eYnJWgkf9wnFXH0pJexN2stKNKUneYDsNJCFzccHNHMjwn/lCHleKkQSE8nxbDKeoZ
	 ex+1+/w+tqQqKNPs7kcVB/ZsRsO4afPVcIlXt6hTPhEU8ZBEgMAmiDariCgdwWOHrVKUc
	 5hO4K8brt2npNx+uYmHVO4L+J6uXNE5poc8/y0Ai4ELgaEu+dOO8MpmGuyDD6RY4kUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798452859;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=nnFSxLHeC5pfIpca7WZFjP6dMGXFPV9wAEoMGmTJmzA=;
	b=xZlCmmcWipQm3/BODtE1kfDeuLg0YFoo39dnkvXc9SymV/BbYGi0YGVZggWm9GFdL75V
	 gMG7VFNr4hISLrqDDbgvXzkHm3t09RH8kU4VtMyg5M7vWZ60C+pNDGyfIstO8w62Itlsr
	 xHkJzwGHhTW9ZwumECG9uMpAvXIGVe2N7GimmeOZGTP7EIany456R5fTqaOv1r8zTEfEE
	 VNkZ30UAyr850zuAnCPVBuX7lQeXm4O47Z48GcoAMmFTuDDjXVVAkDQsmlBdmRAHfejLy
	 WnQWSJyjO8NosNu2MZSGymqK4nbT8PsWI1htPZp3qLyFNCZsXNAMEfncLE6Q9dLhDPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=bQOG8PL1;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 69626606A683;
	Mon, 28 Dec 2026 10:14:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69626606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=bQOG8PL1
Received: from weh-cvm-dev-vm.y50bckvjo0hefgfnzfztsfttff.phxx.internal.cloudapp.net (unknown [20.169.55.37])
	by linux.microsoft.com (Postfix) with ESMTPSA id EF89920B718A;
	Mon, 28 Dec 2026 02:14:09 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com EF89920B718A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1798452850;
	bh=nnFSxLHeC5pfIpca7WZFjP6dMGXFPV9wAEoMGmTJmzA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=bQOG8PL1y5aLAx1bPLaWgeaHbo1QvkQYooBLykOx6Bley4TezJPoKZ61vviGC68+v
	 FTXJccKtXw7uAkZ6mq5vTUto3b9rO5aJQ7OVhtZwirSHp+CvHI9AEUhoLDlsDlYNb0
	 zqp7LA2sq4CS2mz1/NUt3YBoo2gQbyY9jeqCfVM0=
From: Wei Hu <weh@linux.microsoft.com>
To: linux-hyperv@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	weh@microsoft.com,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Allen Pais <apais@linux.microsoft.com>,
	Hamza Mahfooz <hamza@kernel.org>,
	Naman Jain <namjain@linux.microsoft.com>,
	Saurabh Sengar <ssengar@linux.microsoft.com>
Subject: [PATCH v9 10/13] mshv: wire SEV-SNP partition ioctls
Date: Mon, 28 Dec 2026 10:13:32 +0000
Message-ID: <20261228101345.4087506-11-weh@linux.microsoft.com>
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
Content-Transfer-Encoding: 8bit

From: Wei Liu <wei.liu@kernel.org>

Wire the SEV-SNP partition ioctls (MODIFY_GPA_HOST_ACCESS,
IMPORT_ISOLATED_PAGES, COMPLETE_ISOLATED_IMPORT, ISSUE_PSP_GUEST_REQUEST,
and SEV_SNP_AP_CREATE) and enable MSHV_PT_ISOLATION_SNP partition creation.

Validate pt_isolation explicitly so non-SNP builds return -EOPNOTSUPP for
MSHV_PT_ISOLATION_SNP while unknown isolation types return -EINVAL. Use
mshv_vp_interrupt_pending() in trace_mshv_hvcall_dispatch_vp() so enabling
the tracepoint on an SNP VP (which has no vp_register_page) does not
dereference NULL.

Bound MODIFY_GPA_HOST_ACCESS to 65536 4K-page array entries (including 512
entries per requested 2M page), rejecting larger requests before variable
allocation or side effects with completed initialized to zero. Reject
duplicate request GPAs and duplicate backing PFNs using rescheduling sorts,
validate 2M GPA grouping, alignment, and physical contiguity across region
boundaries, update per-page host access only for the trusted completed
prefix, and quarantine on uncertain completion or failed copy-out after
side effects.

Allow a fatal signal to stop isolated-page import between completed
batches, returning -EINTR with the exact completed prefix so userspace can
resume without abandoning an in-flight asynchronous hypercall. Release
host access on PSP request/response pages before issuing the PSP guest
request and restore original host permissions on failure, quarantining if
restoration fails. Add HV_REGISTER_INTERNAL_ACTIVITY_STATE for
MSHV_SEV_SNP_AP_CREATE.

Signed-off-by: Wei Liu <wei.liu@kernel.org>
Signed-off-by: Wei Hu <weh@linux.microsoft.com>
---
 drivers/hv/mshv_root_main.c | 767 ++++++++++++++++++++++++++++++++++--
 include/hyperv/hvgdk_mini.h |  12 +
 include/uapi/linux/mshv.h   |   6 +
 3 files changed, 761 insertions(+), 24 deletions(-)

diff --git a/drivers/hv/mshv_root_main.c b/drivers/hv/mshv_root_main.c
index 472ce1caeac1..fbd71b82132e 100644
--- a/drivers/hv/mshv_root_main.c
+++ b/drivers/hv/mshv_root_main.c
@@ -20,6 +20,8 @@
 #include <linux/io.h>
 #include <linux/cpuhotplug.h>
 #include <linux/random.h>
+#include <linux/sched/signal.h>
+#include <linux/sort.h>
 #include <asm/mshyperv.h>
 #include <linux/hyperv.h>
 #include <linux/notifier.h>
@@ -406,6 +408,20 @@ static long mshv_run_vp_with_hyp_scheduler(struct mshv_vp *vp)
 	return 0;
 }
 
+#if IS_ENABLED(CONFIG_X86_64)
+static u64 mshv_vp_interrupt_pending(struct mshv_vp *vp)
+{
+	if (!vp->vp_register_page)
+		return 0;
+	return vp->vp_register_page->interrupt_vectors.as_uint64;
+}
+#else
+static u64 mshv_vp_interrupt_pending(struct mshv_vp *vp)
+{
+	return 0;
+}
+#endif
+
 static int
 mshv_vp_dispatch(struct mshv_vp *vp, u32 flags,
 		 struct hv_output_dispatch_vp *res)
@@ -435,11 +451,7 @@ mshv_vp_dispatch(struct mshv_vp *vp, u32 flags,
 				      vp->vp_index, flags,
 				      output->dispatch_state,
 				      output->dispatch_event,
-#if defined(CONFIG_X86_64)
-				      vp->vp_register_page->interrupt_vectors.as_uint64,
-#else
-				      0,
-#endif
+				      mshv_vp_interrupt_pending(vp),
 				      status);
 
 	*res = *output;
@@ -473,20 +485,6 @@ mshv_vp_clear_explicit_suspend(struct mshv_vp *vp)
 	return ret;
 }
 
-#if IS_ENABLED(CONFIG_X86_64)
-static u64 mshv_vp_interrupt_pending(struct mshv_vp *vp)
-{
-	if (!vp->vp_register_page)
-		return 0;
-	return vp->vp_register_page->interrupt_vectors.as_uint64;
-}
-#else
-static u64 mshv_vp_interrupt_pending(struct mshv_vp *vp)
-{
-	return 0;
-}
-#endif
-
 static bool mshv_vp_dispatch_thread_blocked(struct mshv_vp *vp)
 {
 	struct hv_stats_page **stats = vp->vp_stats_pages;
@@ -643,6 +641,74 @@ mshv_partition_region_by_gfn_get(struct mshv_partition *p, u64 gfn)
 	return region;
 }
 
+#ifdef HV_SUPPORTS_SEV_SNP_GUESTS
+static int
+mshv_gpfns_to_host_pages(struct mshv_partition *partition, const u64 *gpfns,
+			 u64 page_count,
+			 struct mshv_host_access_page *host_pages)
+{
+	struct mshv_mem_region *region;
+	u64 i;
+	int ret = 0;
+
+	for (i = 0; i < page_count; i++) {
+		u64 offset;
+
+		region = mshv_partition_region_by_gfn_get(partition, gpfns[i]);
+		if (!region) {
+			pt_err_ratelimited(partition,
+					   "Failed to find region for GFN %#llx\n",
+					   gpfns[i]);
+			ret = -ERANGE;
+			goto put_pages;
+		}
+
+		offset = gpfns[i] - region->start_gfn;
+		mutex_lock(&region->mreg_mutex);
+		if (region->mreg_type != MSHV_REGION_TYPE_MEM_PINNED ||
+		    !region->host_access_read || offset >= region->nr_pages ||
+		    !region->mreg_pages[offset]) {
+			ret = -EFAULT;
+			mutex_unlock(&region->mreg_mutex);
+			mshv_region_put(region);
+			goto put_pages;
+		}
+
+		host_pages[i].page = region->mreg_pages[offset];
+		host_pages[i].region = region;
+		host_pages[i].index = offset;
+		mutex_unlock(&region->mreg_mutex);
+		mshv_user_loop_cond_resched(i + 1);
+	}
+	return 0;
+
+put_pages:
+	while (i) {
+		i--;
+		mshv_region_put(host_pages[i].region);
+		mshv_user_loop_cond_resched(page_count - i);
+	}
+	return ret;
+}
+
+static void mshv_host_pages_put(struct mshv_host_access_page *host_pages,
+				u64 page_count)
+{
+	u64 i;
+
+	for (i = 0; i < page_count; i++) {
+		mshv_region_put(host_pages[i].region);
+		mshv_user_loop_cond_resched(i + 1);
+	}
+}
+
+static u8 mshv_host_page_state(const struct mshv_host_access_page *host_page)
+{
+	return mshv_region_host_access_get(host_page->region, host_page->index);
+}
+
+#endif
+
 /**
  * mshv_handle_gpa_intercept - Handle GPA (Guest Physical Address) intercepts.
  * @vp: Pointer to the virtual processor structure.
@@ -1902,6 +1968,623 @@ static int set_sev_control_register(struct mshv_vp *vp,
 	return mshv_set_vp_registers(vp->vp_index, vp->vp_partition->pt_id,
 				     1, &sev_control);
 }
+
+static long
+mshv_partition_ioctl_sev_snp_ap_create(struct mshv_partition *partition,
+				       void __user *user_args)
+{
+	struct hv_register_assoc internal_activity = {
+		.name = HV_REGISTER_INTERNAL_ACTIVITY_STATE,
+		.value.internal_activity.as_uint64 = 0,
+	};
+	struct mshv_sev_snp_ap_create req;
+	struct mshv_vp *vp;
+	long ret;
+
+	if (copy_from_user(&req, user_args, sizeof(req)))
+		return -EFAULT;
+
+	if (req.vp_id >= MSHV_MAX_VPS ||
+	    !IS_ALIGNED(req.vmsa_gpa, MSHV_HV_PAGE_SIZE))
+		return -EINVAL;
+
+	lockdep_assert_held(&partition->pt_mutex);
+
+	vp = partition->pt_vp_array[req.vp_id];
+	if (!vp)
+		return -EINVAL;
+
+	/*
+	 * Do not lock vp->vp_mutex: the target AP may already be blocked in
+	 * MSHV_RUN_VP holding vp->vp_mutex while waiting for AP_CREATE to
+	 * wake it up. partition->pt_mutex stabilizes pt_vp_array and
+	 * serializes AP_CREATE calls.
+	 */
+	ret = set_sev_control_register(vp, 1, HVPFN_DOWN(req.vmsa_gpa));
+	if (ret) {
+		vp_err(vp, "Failed to set SEV control register\n");
+		return ret;
+	}
+
+	ret = mshv_set_vp_registers(vp->vp_index, vp->vp_partition->pt_id, 1,
+				    &internal_activity);
+	if (ret) {
+		int rollback_ret;
+
+		vp_err(vp, "Failed to set internal activity\n");
+		rollback_ret = set_sev_control_register(vp, 0, 0);
+		if (rollback_ret)
+			vp_err(vp, "Failed to roll back SEV control: %d\n",
+			       rollback_ret);
+	}
+
+	return ret;
+}
+
+static int mshv_u64_cmp(const void *lhs, const void *rhs)
+{
+	u64 a = *(const u64 *)lhs;
+	u64 b = *(const u64 *)rhs;
+
+	return (a > b) - (a < b);
+}
+
+static bool
+mshv_host_pages_are_valid_2m(const u64 *gpfns,
+			     const struct mshv_host_access_page *host_pages,
+			     u64 page_count)
+{
+	const u64 pages_per_large_page =
+		1ULL << (HV_HYP_LARGE_PAGE_SHIFT - HV_HYP_PAGE_SHIFT);
+	u64 i, j;
+
+	if (!IS_ALIGNED(page_count, pages_per_large_page))
+		return false;
+
+	for (i = 0; i < page_count; i += pages_per_large_page) {
+		u64 base_pfn = page_to_pfn(host_pages[i].page);
+
+		if (!IS_ALIGNED(gpfns[i], pages_per_large_page) ||
+		    !IS_ALIGNED(base_pfn, pages_per_large_page))
+			return false;
+		for (j = 1; j < pages_per_large_page; j++) {
+			if (gpfns[i + j] != gpfns[i] + j ||
+			    page_to_pfn(host_pages[i + j].page) != base_pfn + j)
+				return false;
+			mshv_user_loop_cond_resched(i + j + 1);
+		}
+	}
+	return true;
+}
+
+#define MSHV_USER_PAGE_BATCH_SIZE	4096
+
+static int mshv_validate_modify_gpa_page_count(u64 page_count)
+{
+	if (!page_count)
+		return -EINVAL;
+	if (page_count > MSHV_MODIFY_GPA_HOST_ACCESS_MAX_PAGES)
+		return -E2BIG;
+	return 0;
+}
+
+static bool mshv_u64_array_has_duplicates(u64 *values, u64 count)
+{
+	u64 i;
+
+	sort_nonatomic(values, count, sizeof(*values), mshv_u64_cmp, NULL);
+	for (i = 1; i < count; i++) {
+		if (values[i - 1] == values[i])
+			return true;
+		mshv_user_loop_cond_resched(i + 1);
+	}
+	return false;
+}
+
+static long
+mshv_partition_ioctl_modify_gpa_host_access(struct mshv_partition *partition,
+					    void __user *user_args)
+{
+	struct mshv_modify_gpa_host_access args;
+	struct mshv_host_access_page *host_pages = NULL;
+	struct page **pages = NULL;
+	u64 __user *guest_gpas;
+	u64 *duplicates = NULL;
+	u64 *gpfns = NULL;
+	u64 input_completed;
+	u64 offset = 0;
+	u32 host_access = 0;
+	u32 flags = 0;
+	bool acquire;
+	long ret = 0;
+	u64 i;
+
+	if (copy_from_user(&args, user_args, sizeof(args)))
+		return -EFAULT;
+
+	input_completed = args.completed;
+	args.completed = 0;
+	ret = mshv_validate_modify_gpa_page_count(args.page_count);
+	if (ret)
+		goto out;
+	if ((args.flags & ~MSHV_GPA_HOST_ACCESS_FLAGS_MASK) ||
+	    mshv_field_nonzero(args, rsvd) || input_completed ||
+	    !args.guest_gpas) {
+		ret = -EINVAL;
+		goto out;
+	}
+
+	if (args.flags & BIT(MSHV_GPA_HOST_ACCESS_BIT_READABLE))
+		host_access |= HV_MAP_GPA_READABLE;
+	if (args.flags & BIT(MSHV_GPA_HOST_ACCESS_BIT_WRITABLE))
+		host_access |= HV_MAP_GPA_WRITABLE;
+	acquire = args.flags & BIT(MSHV_GPA_HOST_ACCESS_BIT_ACQUIRE);
+	if (((host_access & HV_MAP_GPA_WRITABLE) &&
+	     !(host_access & HV_MAP_GPA_READABLE)) ||
+	    (acquire && !host_access) ||
+	    (!acquire &&
+	     host_access == (HV_MAP_GPA_READABLE | HV_MAP_GPA_WRITABLE))) {
+		ret = -EINVAL;
+		goto out;
+	}
+
+	guest_gpas = u64_to_user_ptr(args.guest_gpas);
+	gpfns = vmemdup_array_user(guest_gpas, args.page_count,
+				   sizeof(*gpfns));
+	if (IS_ERR(gpfns)) {
+		ret = PTR_ERR(gpfns);
+		gpfns = NULL;
+		goto out;
+	}
+	host_pages = kvmalloc_array(args.page_count, sizeof(*host_pages),
+				    GFP_KERNEL);
+	duplicates = kvmalloc_array(args.page_count, sizeof(*duplicates),
+				    GFP_KERNEL);
+	pages = kvmalloc_array(MSHV_USER_PAGE_BATCH_SIZE, sizeof(*pages),
+			       GFP_KERNEL);
+	if (!host_pages || !duplicates || !pages) {
+		ret = -ENOMEM;
+		goto out;
+	}
+
+	for (i = 0; i < args.page_count; i++) {
+		if (!IS_ALIGNED(gpfns[i], MSHV_HV_PAGE_SIZE)) {
+			ret = -EINVAL;
+			goto out;
+		}
+		gpfns[i] = HVPFN_DOWN(gpfns[i]);
+		duplicates[i] = gpfns[i];
+		mshv_user_loop_cond_resched(i + 1);
+	}
+	if (mshv_u64_array_has_duplicates(duplicates, args.page_count)) {
+		ret = -EINVAL;
+		goto out;
+	}
+
+	ret = mshv_gpfns_to_host_pages(partition, gpfns, args.page_count,
+				       host_pages);
+	if (ret)
+		goto out;
+
+	for (i = 0; i < args.page_count; i++) {
+		duplicates[i] = page_to_pfn(host_pages[i].page);
+		mshv_user_loop_cond_resched(i + 1);
+	}
+	if (mshv_u64_array_has_duplicates(duplicates, args.page_count)) {
+		ret = -EINVAL;
+		goto out_put_pages;
+	}
+
+	if (args.flags & BIT(MSHV_GPA_HOST_ACCESS_BIT_LARGE_PAGE)) {
+		if (!mshv_host_pages_are_valid_2m(gpfns, host_pages,
+						  args.page_count)) {
+			ret = -EINVAL;
+			goto out_put_pages;
+		}
+		flags |= HV_MODIFY_SPA_PAGE_HOST_ACCESS_LARGE_PAGE;
+	}
+
+	while (offset < args.page_count) {
+		struct mshv_host_access_result result = {};
+		u64 count = min_t(u64, args.page_count - offset,
+				  MSHV_USER_PAGE_BATCH_SIZE);
+
+		for (i = 0; i < count; i++)
+			pages[i] = host_pages[offset + i].page;
+
+		mshv_modify_host_access(partition->pt_id, pages, count,
+					host_access, flags, acquire, &result);
+		ret = mshv_apply_host_access(host_pages + offset, count,
+					     host_access, flags, &result);
+		if (result.uncertain)
+			mshv_quarantine_partition(partition);
+		offset += result.completed;
+		if (ret)
+			break;
+		cond_resched();
+	}
+
+out_put_pages:
+	mshv_host_pages_put(host_pages, args.page_count);
+out:
+	args.completed = offset;
+	if (copy_to_user(user_args, &args, sizeof(args))) {
+		if (offset)
+			mshv_quarantine_partition(partition);
+		ret = -EFAULT;
+	}
+	kvfree(pages);
+	kvfree(duplicates);
+	kvfree(host_pages);
+	kvfree(gpfns);
+	return ret;
+}
+
+static long
+mshv_partition_ioctl_import_isolated_pages(struct mshv_partition *partition,
+					   void __user *user_args)
+{
+	struct mshv_import_isolated_pages args;
+	u64 __user *guest_pfns;
+	u64 *pages = NULL;
+	u64 input_completed;
+	u64 offset = 0;
+	long ret = 0;
+
+	if (copy_from_user(&args, user_args, sizeof(args)))
+		return -EFAULT;
+
+	input_completed = args.completed;
+	args.completed = 0;
+	if (args.page_type >= MSHV_ISOLATED_PAGE_COUNT ||
+	    args.page_size >= MSHV_ISOLATED_PAGE_SIZE_COUNT ||
+	    mshv_field_nonzero(args, rsvd) || input_completed ||
+	    !args.page_count || !args.guest_pfns) {
+		ret = -EINVAL;
+		goto out;
+	}
+
+	guest_pfns = u64_to_user_ptr(args.guest_pfns);
+	pages = kvmalloc_array(MSHV_USER_PAGE_BATCH_SIZE, sizeof(*pages),
+			       GFP_KERNEL);
+	if (!pages) {
+		ret = -ENOMEM;
+		goto out;
+	}
+
+	while (offset < args.page_count) {
+		u64 count = min_t(u64, args.page_count - offset,
+				  MSHV_USER_PAGE_BATCH_SIZE);
+		u64 completed = 0;
+
+		if (fatal_signal_pending(current)) {
+			ret = -EINTR;
+			break;
+		}
+
+		if (copy_from_user(pages, guest_pfns + offset,
+				   array_size(count, sizeof(*pages)))) {
+			ret = -EFAULT;
+			break;
+		}
+		if (args.page_size == MSHV_ISOLATED_PAGE_SIZE_2MB) {
+			u64 i;
+
+			for (i = 0; i < count; i++) {
+				if (!IS_ALIGNED(pages[i],
+						1ULL <<
+						(HV_HYP_LARGE_PAGE_SHIFT -
+						 HV_HYP_PAGE_SHIFT))) {
+					ret = -EINVAL;
+					goto out;
+				}
+				mshv_user_loop_cond_resched(i + 1);
+			}
+		}
+
+		ret = mshv_init_async_handler(partition);
+		if (ret)
+			break;
+
+		ret = hv_call_import_isolated_pages(partition->pt_id, pages,
+						    count, &completed,
+						    args.page_type,
+						    args.page_size,
+						    mshv_async_hvcall_handler,
+						    partition);
+		if (completed > count || (ret && completed >= count)) {
+			ret = -EPROTO;
+			completed = 0;
+		}
+		offset += completed;
+		if (ret) {
+			if (ret == -EPROTO)
+				mshv_quarantine_partition(partition);
+			break;
+		}
+		if (completed != count) {
+			ret = -EPROTO;
+			mshv_quarantine_partition(partition);
+			break;
+		}
+		cond_resched();
+	}
+
+out:
+	args.completed = offset;
+	if (copy_to_user(user_args, &args, sizeof(args))) {
+		if (offset)
+			mshv_quarantine_partition(partition);
+		ret = -EFAULT;
+	}
+	kvfree(pages);
+	return ret;
+}
+
+static void
+mshv_copy_snp_id_auth_info(struct hv_snp_id_auth_info *dst,
+			   const struct mshv_snp_id_auth_info *src)
+{
+	dst->id_key_algorithm = src->id_key_algorithm;
+	dst->auth_key_algorithm = src->auth_key_algorithm;
+	memcpy(dst->reserved0, src->reserved0, sizeof(dst->reserved0));
+	memcpy(dst->id_block_signature, src->id_block_signature,
+	       sizeof(dst->id_block_signature));
+	memcpy(dst->id_key, src->id_key, sizeof(dst->id_key));
+	memcpy(dst->reserved1, src->reserved1, sizeof(dst->reserved1));
+	memcpy(dst->id_key_signature, src->id_key_signature,
+	       sizeof(dst->id_key_signature));
+	memcpy(dst->author_key, src->author_key, sizeof(dst->author_key));
+}
+
+static long
+mshv_partition_ioctl_complete_isolated_import(struct mshv_partition *partition,
+					      void __user *user_args)
+{
+	union hv_partition_complete_isolated_import_data *import_data;
+	struct mshv_psp_launch_finish_data *psp;
+	struct mshv_complete_isolated_import args;
+	long ret;
+
+	if (copy_from_user(&args, user_args, sizeof(args)))
+		return -EFAULT;
+	if (!args.psp_parameters)
+		return -EINVAL;
+
+	psp = memdup_user(u64_to_user_ptr(args.psp_parameters), sizeof(*psp));
+	if (IS_ERR(psp))
+		return PTR_ERR(psp);
+	if (memchr_inv(psp->reserved, 0, sizeof(psp->reserved))) {
+		ret = -EINVAL;
+		goto out;
+	}
+
+	import_data = kvzalloc(sizeof(*import_data), GFP_KERNEL);
+	if (!import_data) {
+		ret = -ENOMEM;
+		goto out;
+	}
+
+	memcpy(import_data->psp_parameters.id_block.launch_digest,
+	       psp->id_block.launch_digest,
+	       sizeof(psp->id_block.launch_digest));
+	memcpy(import_data->psp_parameters.id_block.family_id,
+	       psp->id_block.family_id, sizeof(psp->id_block.family_id));
+	memcpy(import_data->psp_parameters.id_block.image_id,
+	       psp->id_block.image_id, sizeof(psp->id_block.image_id));
+	import_data->psp_parameters.id_block.version = psp->id_block.version;
+	import_data->psp_parameters.id_block.guest_svn =
+		psp->id_block.guest_svn;
+	import_data->psp_parameters.id_block.policy.as_uint64 =
+		psp->id_block.policy;
+	mshv_copy_snp_id_auth_info(&import_data->psp_parameters.id_auth_info,
+				   &psp->id_auth_info);
+	memcpy(import_data->psp_parameters.host_data, psp->host_data,
+	       sizeof(psp->host_data));
+	import_data->psp_parameters.id_block_enabled = psp->id_block_enabled;
+	import_data->psp_parameters.author_key_enabled =
+		psp->author_key_enabled;
+
+	ret = mshv_init_async_handler(partition);
+	if (ret)
+		goto free_import_data;
+
+	ret = hv_call_complete_isolated_import(partition->pt_id, import_data,
+					       mshv_async_hvcall_handler,
+					       partition);
+
+free_import_data:
+	kvfree(import_data);
+out:
+	kfree(psp);
+	return ret;
+}
+
+static u32 mshv_host_access_to_hv(u8 state)
+{
+	u32 access = 0;
+
+	if (state & MSHV_HOST_ACCESS_READ)
+		access |= HV_MAP_GPA_READABLE;
+	if (state & MSHV_HOST_ACCESS_WRITE)
+		access |= HV_MAP_GPA_WRITABLE;
+	return access;
+}
+
+static int
+mshv_restore_psp_pages(struct mshv_partition *partition,
+		       struct mshv_host_access_page *host_pages,
+		       const u8 *original, const u8 *transitioned,
+		       u64 transitioned_count)
+{
+	int first_error = 0;
+	u64 i;
+
+	for (i = 0; i < transitioned_count; i++) {
+		struct mshv_host_access_page *host_page =
+			&host_pages[transitioned[i]];
+		struct mshv_host_access_result result = {};
+		struct page *page = host_page->page;
+		u32 current_access =
+			mshv_host_access_to_hv(mshv_host_page_state(host_page));
+		u32 original_access =
+			mshv_host_access_to_hv(original[transitioned[i]]);
+		bool acquire;
+		int ret;
+
+		if (current_access == original_access)
+			continue;
+		/* Restore permissions without changing the saved ownership. */
+		acquire = !!(original_access & ~current_access);
+
+		mshv_modify_host_access(partition->pt_id, &page, 1,
+					original_access, 0, acquire, &result);
+		ret = mshv_apply_host_access(host_page, 1, original_access, 0,
+					     &result);
+		if (ret && !first_error)
+			first_error = ret;
+	}
+	return first_error;
+}
+
+static long
+mshv_partition_ioctl_issue_psp_guest_request(struct mshv_partition *partition,
+					     void __user *user_args)
+{
+	struct mshv_issue_psp_guest_request req;
+	struct mshv_host_access_page host_pages[2];
+	struct page *transition_pages[2];
+	u8 transitioned[2];
+	u8 original[2];
+	struct mshv_host_access_result result = {};
+	u64 transitioned_count = 0;
+	u64 gpfns[2];
+	long ret;
+	u64 i;
+
+	if (copy_from_user(&req, user_args, sizeof(req)))
+		return -EFAULT;
+	if (!IS_ALIGNED(req.req_gpa, MSHV_HV_PAGE_SIZE) ||
+	    !IS_ALIGNED(req.rsp_gpa, MSHV_HV_PAGE_SIZE) ||
+	    req.req_gpa == req.rsp_gpa) {
+		pt_err_ratelimited(partition,
+				   "Invalid PSP request GPAs %#llx/%#llx\n",
+				   req.req_gpa, req.rsp_gpa);
+		return -EINVAL;
+	}
+
+	gpfns[0] = HVPFN_DOWN(req.req_gpa);
+	gpfns[1] = HVPFN_DOWN(req.rsp_gpa);
+	ret = mshv_gpfns_to_host_pages(partition, gpfns,
+				       ARRAY_SIZE(gpfns), host_pages);
+	if (ret)
+		return ret;
+
+	for (i = 0; i < ARRAY_SIZE(host_pages); i++) {
+		struct mshv_host_access_page *host_page = &host_pages[i];
+
+		original[i] = mshv_host_page_state(host_page);
+		if (original[i] & MSHV_HOST_ACCESS_UNCERTAIN) {
+			ret = -EIO;
+			mshv_quarantine_partition(partition);
+			goto out_put_pages;
+		}
+		if (!(original[i] &
+		      (MSHV_HOST_ACCESS_READ | MSHV_HOST_ACCESS_WRITE)))
+			continue;
+		transitioned[transitioned_count] = i;
+		transition_pages[transitioned_count] = host_pages[i].page;
+		transitioned_count++;
+	}
+
+	if (transitioned_count) {
+		struct mshv_host_access_page transition_host_pages[2];
+
+		for (i = 0; i < transitioned_count; i++)
+			transition_host_pages[i] = host_pages[transitioned[i]];
+
+		mshv_modify_host_access(partition->pt_id, transition_pages,
+					transitioned_count, 0, 0, false,
+					&result);
+		ret = mshv_apply_host_access(transition_host_pages,
+					     transitioned_count, 0, 0, &result);
+		if (result.uncertain)
+			mshv_quarantine_partition(partition);
+		transitioned_count = result.completed;
+		if (ret)
+			goto restore_host_access;
+	}
+
+	ret = mshv_init_async_handler(partition);
+	if (ret)
+		goto restore_host_access;
+
+	ret = hv_call_issue_psp_guest_request(partition->pt_id, gpfns[0],
+					      gpfns[1],
+					      mshv_async_hvcall_handler,
+					      partition);
+	if (!ret) {
+		/*
+		 * The guest consumes the encrypted response while these pages
+		 * stay host-none; explicit access changes or teardown restore
+		 * them later.
+		 */
+		goto out_put_pages;
+	}
+
+restore_host_access:
+	{
+		int restore_ret;
+
+		restore_ret = mshv_restore_psp_pages(partition, host_pages,
+						     original, transitioned,
+						     transitioned_count);
+		if (restore_ret) {
+			pt_err(partition,
+			       "Failed to restore exact PSP page access: %d\n",
+			       restore_ret);
+			mshv_quarantine_partition(partition);
+			if (!ret)
+				ret = restore_ret;
+		}
+	}
+out_put_pages:
+	mshv_host_pages_put(host_pages, ARRAY_SIZE(host_pages));
+	return ret;
+}
+
+static long mshv_partition_snp_ioctl(unsigned int ioctl,
+				     struct mshv_partition *partition,
+				     unsigned long arg)
+{
+	void __user *uarg = (void __user *)arg;
+
+	if (!mshv_partition_encrypted(partition)) {
+		pt_err(partition,
+		       "Ioctl(%u) not supported for non SEV-SNP partition\n",
+		       ioctl);
+		return -EOPNOTSUPP;
+	}
+
+	switch (ioctl) {
+	case MSHV_MODIFY_GPA_HOST_ACCESS:
+		return mshv_partition_ioctl_modify_gpa_host_access(partition,
+								   uarg);
+	case MSHV_IMPORT_ISOLATED_PAGES:
+		return mshv_partition_ioctl_import_isolated_pages(partition,
+								  uarg);
+	case MSHV_COMPLETE_ISOLATED_IMPORT:
+		return mshv_partition_ioctl_complete_isolated_import(partition,
+								     uarg);
+	case MSHV_ISSUE_PSP_GUEST_REQUEST:
+		return mshv_partition_ioctl_issue_psp_guest_request(partition,
+								    uarg);
+	case MSHV_SEV_SNP_AP_CREATE:
+		return mshv_partition_ioctl_sev_snp_ap_create(partition, uarg);
+	default:
+		return -ENOTTY;
+	}
+}
 #endif
 
 static long
@@ -1948,6 +2631,15 @@ mshv_partition_ioctl(struct file *filp, unsigned int ioctl, unsigned long arg)
 	case MSHV_ROOT_HVCALL:
 		ret = mshv_ioctl_passthru_hvcall(partition, true, uarg);
 		break;
+#ifdef HV_SUPPORTS_SEV_SNP_GUESTS
+	case MSHV_MODIFY_GPA_HOST_ACCESS:
+	case MSHV_IMPORT_ISOLATED_PAGES:
+	case MSHV_COMPLETE_ISOLATED_IMPORT:
+	case MSHV_ISSUE_PSP_GUEST_REQUEST:
+	case MSHV_SEV_SNP_AP_CREATE:
+		ret = mshv_partition_snp_ioctl(ioctl, partition, arg);
+		break;
+#endif
 	default:
 		ret = -ENOTTY;
 	}
@@ -2562,11 +3254,27 @@ add_partition(struct mshv_partition *partition)
 static_assert(MSHV_NUM_CPU_FEATURES_BANKS ==
 	      HV_PARTITION_PROCESSOR_FEATURES_BANKS);
 
+static int mshv_validate_pt_isolation(u64 pt_isolation)
+{
+	switch (pt_isolation) {
+	case MSHV_PT_ISOLATION_NONE:
+		return 0;
+	case MSHV_PT_ISOLATION_SNP:
+#ifdef HV_SUPPORTS_SEV_SNP_GUESTS
+		return 0;
+#else
+		return -EOPNOTSUPP;
+#endif
+	default:
+		return -EINVAL;
+	}
+}
+
 static long mshv_ioctl_process_pt_flags(void __user *user_arg, u64 *pt_flags,
 					struct hv_partition_creation_properties *cr_props,
 					union hv_partition_isolation_properties *isol_props)
 {
-	int i;
+	int i, ret;
 	struct mshv_create_partition_v2 args;
 	union hv_partition_processor_features *disabled_procs;
 	union hv_partition_processor_xsave_features *disabled_xsave;
@@ -2576,9 +3284,11 @@ static long mshv_ioctl_process_pt_flags(void __user *user_arg, u64 *pt_flags,
 			   sizeof(struct mshv_create_partition)))
 		return -EFAULT;
 
-	if ((args.pt_flags & ~MSHV_PT_FLAGS_MASK) ||
-	    args.pt_isolation != MSHV_PT_ISOLATION_NONE)
+	if (args.pt_flags & ~MSHV_PT_FLAGS_MASK)
 		return -EINVAL;
+	ret = mshv_validate_pt_isolation(args.pt_isolation);
+	if (ret)
+		return ret;
 
 	disabled_procs = &cr_props->disabled_processor_features;
 	disabled_xsave = &cr_props->disabled_processor_xsave_features;
@@ -2589,9 +3299,11 @@ static long mshv_ioctl_process_pt_flags(void __user *user_arg, u64 *pt_flags,
 			return -EFAULT;
 
 		/* Re-validate v1 fields after second copy_from_user() */
-		if ((args.pt_flags & ~MSHV_PT_FLAGS_MASK) ||
-		    args.pt_isolation != MSHV_PT_ISOLATION_NONE)
+		if (args.pt_flags & ~MSHV_PT_FLAGS_MASK)
 			return -EINVAL;
+		ret = mshv_validate_pt_isolation(args.pt_isolation);
+		if (ret)
+			return ret;
 
 		if (args.pt_num_cpu_fbanks != MSHV_NUM_CPU_FEATURES_BANKS ||
 		    mshv_field_nonzero(args, pt_rsvd) ||
@@ -2654,6 +3366,13 @@ static long mshv_ioctl_process_pt_flags(void __user *user_arg, u64 *pt_flags,
 	case MSHV_PT_ISOLATION_NONE:
 		isol_props->isolation_type = HV_PARTITION_ISOLATION_TYPE_NONE;
 		break;
+#ifdef HV_SUPPORTS_SEV_SNP_GUESTS
+	case MSHV_PT_ISOLATION_SNP:
+		isol_props->isolation_type = HV_PARTITION_ISOLATION_TYPE_SNP;
+		break;
+#endif
+	default:
+		return -EINVAL;
 	}
 
 	return 0;
diff --git a/include/hyperv/hvgdk_mini.h b/include/hyperv/hvgdk_mini.h
index 938ee0572310..951106d12d28 100644
--- a/include/hyperv/hvgdk_mini.h
+++ b/include/hyperv/hvgdk_mini.h
@@ -986,6 +986,7 @@ enum hv_register_name {
 	HV_REGISTER_EXPLICIT_SUSPEND				= 0x00000000,
 	HV_REGISTER_INTERCEPT_SUSPEND				= 0x00000001,
 	HV_REGISTER_DISPATCH_SUSPEND				= 0x00000003,
+	HV_REGISTER_INTERNAL_ACTIVITY_STATE			= 0x00000004,
 
 	/* Version - 128-bit result same as CPUID 0x40000002 */
 	HV_REGISTER_HYPERVISOR_VERSION				= 0x00000100,
@@ -1261,6 +1262,16 @@ union hv_arm64_pending_synthetic_exception_event {
 	} __packed;
 };
 
+union hv_internal_activity_register {
+	u64 as_uint64;
+	struct {
+		u64 startup_suspend : 1;
+		u64 halt_suspend : 1;
+		u64 idle_suspend : 1;
+		u64 rsvd_z : 61;
+	} __packed;
+};
+
 union hv_x64_interrupt_state_register {
 	u64 as_uint64;
 	struct {
@@ -1308,6 +1319,7 @@ union hv_register_value {
 	union hv_explicit_suspend_register explicit_suspend;
 	union hv_intercept_suspend_register intercept_suspend;
 	union hv_dispatch_suspend_register dispatch_suspend;
+	union hv_internal_activity_register internal_activity;
 #ifdef CONFIG_ARM64
 	union hv_arm64_interrupt_state_register interrupt_state;
 	union hv_arm64_pending_interruption_register pending_interruption;
diff --git a/include/uapi/linux/mshv.h b/include/uapi/linux/mshv.h
index e5dec3cc9fdb..6fc22799164a 100644
--- a/include/uapi/linux/mshv.h
+++ b/include/uapi/linux/mshv.h
@@ -253,6 +253,12 @@ enum {
 #define MSHV_GPA_HOST_ACCESS_FLAGS_MASK \
 	((1 << MSHV_GPA_HOST_ACCESS_BIT_COUNT) - 1)
 
+/*
+ * Maximum guest_gpas array entries. page_count is always a count of 4K
+ * pages, including LARGE_PAGE requests where each 2M group uses 512 entries.
+ */
+#define MSHV_MODIFY_GPA_HOST_ACCESS_MAX_PAGES	65536
+
 struct mshv_modify_gpa_host_access {
 	__u8 flags;
 	__u8 rsvd[7];
-- 
2.43.0

