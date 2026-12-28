Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798452853;
	b=T9/2heSeAoGq2KAfVoO+S3oeUL5DDOyjq2XCmgQ5TYMpGhjpk+2MlbUdeZw+nOqJ2NL1
	 FiEBYizVhzTevks0P7qB/JCAcVjtIlKzSA8eU9Oiu3vERRtGezWUg04tJYvg2qjhumUWI
	 PMI4eOx+CSHZdSkytV/jb0SZZs6C8ygsGgYKLwMoaANUufo7ykR/jmq1/5JRkobSqmu7z
	 A3SqaCMMMJEjvX5m/PRKPhYNH3QfMx2taIVHCh55qi5hxNDb0NS9Gy2yyRioInjdJ/zOL
	 tFZ1P/NKdA9sLSrshScshM9RZMlTarQ/b2qImo6O1SNnDsLxyu41qFWjQuVSAr/GGjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798452853;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=ZZGFtQ3PyiyzuPOGUf/HywpACySuyoPB0ILz9EtKowQ=;
	b=fR/AVA3Os/aj53UjNdIjQZor0x9YwXK3dA1sz74SnfvcLBeBjqvn3QHQ2qq1D1eYxO18
	 HqtAKWEkBBdvrJCoXvNK6DT6XYmvxk9hsUSxvMUTpq/PhSaw2KEKsUzaXPuLwzdt+/WVi
	 q9dbIz+21BdOqAV2RNd+GgtFoARMLiWMa13+/W41/42NAtpPBkZbtX+ca34Jiouz6LPES
	 zKopPrwbkICjIv0u4CQK54FoC0CaPJVo7/8CXNvyGBJeVhzjj+aS2Ct0RBlAZz1MRnSgO
	 v7YCOwCqlfvEWZ2p1HFm/mZTfmY9ACzLeq/riJB9fcustZQ5mR54AX/CN34dPuQfipg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b="SLe/4Z2H";
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 54F47606A683;
	Mon, 28 Dec 2026 10:14:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54F47606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=SLe/4Z2H
Received: from weh-cvm-dev-vm.y50bckvjo0hefgfnzfztsfttff.phxx.internal.cloudapp.net (unknown [20.169.55.37])
	by linux.microsoft.com (Postfix) with ESMTPSA id C9C7720B7178;
	Mon, 28 Dec 2026 02:14:04 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com C9C7720B7178
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1798452845;
	bh=ZZGFtQ3PyiyzuPOGUf/HywpACySuyoPB0ILz9EtKowQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=SLe/4Z2HAhpu9ufnIZMmLMZ0UYS+oecEWT11zkXQr6eahEWTubvR+MeJykKaVLZMU
	 7h+iRC2Vb6FOl/6rrOwL2VRAyAHner0ySx2h9fNmp+BnJrkR19TBwzfztS71S8e7KU
	 cjETXALoH8QpvhfP5E0DFe8ezTpb2wk9Pgb6OutM=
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
Subject: [PATCH v9 09/13] mshv: add ordered SEV-SNP teardown and retired-region reclamation
Date: Mon, 28 Dec 2026 10:13:31 +0000
Message-ID: <20261228101345.4087506-10-weh@linux.microsoft.com>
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

Retire unmapped or partially-failed SEV-SNP pinned regions onto a per-
partition pt_retired_regions list while the partition is initialized
instead of blocking early unmap or attempting MAKE_SHARED before
finalization. Reject overlapping GPAs only against retired regions that
may still be mapped, while continuing to reject duplicate backing PFNs
across both active and retired regions until teardown reclaims them.

Add hv_call_set_partition_property_raw() to return raw hypervisor status
without logging expected state rejections, simplify
mshv_init_async_handler() (partition ioctls and teardown are serialized),
and drop the unused import_completed flag so teardown does not depend on
driver-tracked import state that userspace can bypass via direct
hypercalls.

Run SEV-SNP partition teardown in four ordered phases, following the
teardown sequencing and retired-region reclamation design suggested by
Chris Oo:
1. Best-effort unmap of all active and retired regions.
2. Best-effort isolation cleanup: suspend each VP and clear SEV control,
   clear isolation control, and transition secure partitions to
   INSECURE_DIRTY, treating expected state rejections for never-runnable
   or never-imported partitions as debug diagnostics rather than fatal
   errors.
3. Hard-gated finalization: drain root-scheduler VP signals, unmap VP
   state/stats pages, finalize the partition, and confirm no active or
   retired region may still be mapped.
4. Hard-gated host-access restoration and unpinning across all active and
   retired SNP regions; retain and quarantine the partition if finalization
   or host-access restoration fails.

Suggested-by: Chris Oo <cho@microsoft.com>
Signed-off-by: Wei Liu <wei.liu@kernel.org>
Signed-off-by: Wei Hu <weh@linux.microsoft.com>
---
 drivers/hv/mshv_regions.c      |   3 +
 drivers/hv/mshv_root.h         |   6 +-
 drivers/hv/mshv_root_hv_call.c |  32 +++
 drivers/hv/mshv_root_main.c    | 431 ++++++++++++++++++++++++++++-----
 4 files changed, 413 insertions(+), 59 deletions(-)

diff --git a/drivers/hv/mshv_regions.c b/drivers/hv/mshv_regions.c
index 021c342284cf..0882acf85525 100644
--- a/drivers/hv/mshv_regions.c
+++ b/drivers/hv/mshv_regions.c
@@ -304,6 +304,9 @@ int mshv_region_check_duplicate_pfns(struct mshv_mem_region *region)
 	}
 
 	ret = mshv_check_dup_pfns_list(&partition->pt_mem_regions, &pfns);
+	if (!ret)
+		ret = mshv_check_dup_pfns_list(&partition->pt_retired_regions,
+					       &pfns);
 
 out:
 	xa_destroy(&pfns);
diff --git a/drivers/hv/mshv_root.h b/drivers/hv/mshv_root.h
index a42260893835..1f66d114ad56 100644
--- a/drivers/hv/mshv_root.h
+++ b/drivers/hv/mshv_root.h
@@ -156,6 +156,7 @@ struct mshv_partition {
 
 	spinlock_t pt_mem_regions_lock;
 	struct hlist_head pt_mem_regions; // not ordered
+	struct hlist_head pt_retired_regions;
 
 	u32 pt_vp_count;
 	struct mshv_vp *pt_vp_array[MSHV_MAX_VPS];
@@ -183,7 +184,6 @@ struct mshv_partition {
 
 	struct mshv_girq_routing_table __rcu *pt_girq_tbl;
 	u64 isolation_type;
-	bool import_completed;
 	atomic_t teardown_quarantined;
 	bool pt_initialized;
 #if IS_ENABLED(CONFIG_DEBUG_FS)
@@ -456,6 +456,10 @@ void mshv_region_movable_fini(struct mshv_mem_region *region);
 bool mshv_region_movable_init(struct mshv_mem_region *region);
 
 #ifdef HV_SUPPORTS_SEV_SNP_GUESTS
+u64 hv_call_set_partition_property_raw(u64 partition_id, u64 property_code,
+				       u64 property_value,
+				       void (*complete)(void *, u64 *),
+				       void *completion_data);
 int hv_call_import_isolated_pages(u64 partition_id, u64 *pages,
 				  u64 num_pages, u64 *completed_pages,
 				  enum hv_isolated_page_type page_type,
diff --git a/drivers/hv/mshv_root_hv_call.c b/drivers/hv/mshv_root_hv_call.c
index 45a26851654b..ea9bfd6070c4 100644
--- a/drivers/hv/mshv_root_hv_call.c
+++ b/drivers/hv/mshv_root_hv_call.c
@@ -1106,6 +1106,38 @@ int hv_unmap_stats_page(enum hv_stats_object_type type,
 
 #ifdef HV_SUPPORTS_SEV_SNP_GUESTS
 
+/*
+ * Returns the raw hypervisor status without logging failures so callers
+ * can distinguish expected state rejections from genuine errors.
+ */
+u64 hv_call_set_partition_property_raw(u64 partition_id, u64 property_code,
+				       u64 property_value,
+				       void (*complete)(void *, u64 *),
+				       void *completion_data)
+{
+	struct hv_input_set_partition_property *input;
+	unsigned long flags;
+	u64 status;
+
+	if (!complete)
+		return HV_STATUS_INVALID_PARAMETER;
+
+	local_irq_save(flags);
+	input = *this_cpu_ptr(hyperv_pcpu_input_arg);
+
+	memset(input, 0, sizeof(*input));
+	input->partition_id = partition_id;
+	input->property_code = property_code;
+	input->property_value = property_value;
+	status = hv_do_hypercall(HVCALL_SET_PARTITION_PROPERTY, input, NULL);
+	local_irq_restore(flags);
+
+	if (unlikely(hv_result(status) == HV_STATUS_CALL_PENDING))
+		complete(completion_data, &status);
+
+	return status;
+}
+
 int hv_call_import_isolated_pages(u64 partition_id, u64 *pages,
 				  u64 num_pages, u64 *completed_pages,
 				  enum hv_isolated_page_type page_type,
diff --git a/drivers/hv/mshv_root_main.c b/drivers/hv/mshv_root_main.c
index cd9a5a4ada9c..472ce1caeac1 100644
--- a/drivers/hv/mshv_root_main.c
+++ b/drivers/hv/mshv_root_main.c
@@ -1220,12 +1220,7 @@ mshv_partition_ioctl_create_vp(struct mshv_partition *partition,
 
 static int mshv_init_async_handler(struct mshv_partition *partition)
 {
-	if (completion_done(&partition->async_hypercall)) {
-		pt_err(partition,
-		       "Cannot issue async hypercall while another one in progress!\n");
-		return -EPERM;
-	}
-
+	/* Partition ioctls are serialized by pt_mutex. */
 	reinit_completion(&partition->async_hypercall);
 	return 0;
 }
@@ -1252,7 +1247,7 @@ static int mshv_partition_create_region(struct mshv_partition *partition,
 	struct mshv_mem_region *rg;
 	u64 nr_pages = HVPFN_DOWN(mem->size);
 
-	/* Reject overlapping regions */
+	/* Reject overlapping regions, including retired ones still mapped */
 	spin_lock(&partition->pt_mem_regions_lock);
 	hlist_for_each_entry(rg, &partition->pt_mem_regions, hnode) {
 		if (mem->guest_pfn + nr_pages <= rg->start_gfn ||
@@ -1261,6 +1256,14 @@ static int mshv_partition_create_region(struct mshv_partition *partition,
 		spin_unlock(&partition->pt_mem_regions_lock);
 		return -EEXIST;
 	}
+	hlist_for_each_entry(rg, &partition->pt_retired_regions, hnode) {
+		if (!rg->mapping_may_exist ||
+		    mem->guest_pfn + nr_pages <= rg->start_gfn ||
+		    rg->start_gfn + rg->nr_pages <= mem->guest_pfn)
+			continue;
+		spin_unlock(&partition->pt_mem_regions_lock);
+		return -EEXIST;
+	}
 	spin_unlock(&partition->pt_mem_regions_lock);
 
 	rg = mshv_region_create(mem->guest_pfn, nr_pages,
@@ -1389,6 +1392,22 @@ static int mshv_prepare_pinned_region(struct mshv_mem_region *region)
 	return ret;
 }
 
+static bool mshv_defer_snp_region(const struct mshv_mem_region *region)
+{
+	return mshv_partition_encrypted(region->partition) &&
+	       region->mreg_type == MSHV_REGION_TYPE_MEM_PINNED;
+}
+
+static void mshv_retire_region(struct mshv_mem_region *region)
+{
+	struct mshv_partition *partition = region->partition;
+
+	spin_lock(&partition->pt_mem_regions_lock);
+	WRITE_ONCE(region->faults_blocked, true);
+	hlist_add_head(&region->hnode, &partition->pt_retired_regions);
+	spin_unlock(&partition->pt_mem_regions_lock);
+}
+
 /*
  * This maps two things: guest RAM and for pci passthru mmio space.
  *
@@ -1489,6 +1508,18 @@ mshv_map_user_memory(struct mshv_partition *partition,
 		goto put_region;
 	}
 
+	if (mshv_defer_snp_region(region)) {
+		mshv_retire_region(region);
+		if (!region->mapping_may_exist && partition->pt_initialized &&
+		    !mshv_region_host_access_uncertain(region))
+			return ret;
+		pt_err(partition,
+		       "Retaining SNP region with uncertain ownership at GFN %#llx\n",
+		       region->start_gfn);
+		mshv_quarantine_partition(partition);
+		return ret;
+	}
+
 	WRITE_ONCE(region->faults_blocked, true);
 	spin_lock(&partition->pt_mem_regions_lock);
 	hlist_add_head(&region->hnode, &partition->pt_mem_regions);
@@ -1548,6 +1579,34 @@ mshv_unmap_user_memory(struct mshv_partition *partition,
 	if (ret)
 		goto restore_region;
 
+	if (mshv_defer_snp_region(region) &&
+	    !mshv_region_host_access_is_baseline(region)) {
+		if (partition->pt_initialized) {
+			/*
+			 * Keep private SNP backing pinned until partition
+			 * finalization allows host access to be reacquired.
+			 */
+			mshv_retire_region(region);
+			mutex_unlock(&region->mreg_mutex);
+			up_write(&region->mreg_fault_lock);
+			mshv_region_put(region);
+			return 0;
+		}
+
+		ret = mshv_region_reclaim(region);
+		if (ret || !mshv_region_host_access_is_baseline(region)) {
+			pt_err_ratelimited(partition,
+					   "Failed to restore host access at GFN %#llx: %ld\n",
+					   region->start_gfn, ret);
+			mshv_quarantine_partition(partition);
+			mshv_retire_region(region);
+			mutex_unlock(&region->mreg_mutex);
+			up_write(&region->mreg_fault_lock);
+			mshv_region_put(region);
+			return ret ?: -EUCLEAN;
+		}
+	}
+
 	mutex_unlock(&region->mreg_mutex);
 	up_write(&region->mreg_fault_lock);
 
@@ -1772,6 +1831,7 @@ mshv_partition_ioctl_initialize(struct mshv_partition *partition)
 		return ret;
 	}
 	mshv_partition_clear_mapped(&partition->pt_mem_regions);
+	mshv_partition_clear_mapped(&partition->pt_retired_regions);
 withdraw_mem:
 	hv_call_withdraw_memory(U64_MAX, NUMA_NO_NODE, partition->pt_id);
 
@@ -1825,6 +1885,25 @@ static int mshv_partition_ioctl_scrub(struct mshv_partition *partition)
 	return ret;
 }
 
+#ifdef HV_SUPPORTS_SEV_SNP_GUESTS
+static int set_sev_control_register(struct mshv_vp *vp,
+				    u64 enable_encrypted_state,
+				    u64 vmsa_gpa_page_number)
+{
+	struct hv_register_assoc sev_control = {
+		.name = HV_X64_REGISTER_SEV_CONTROL,
+	};
+
+	sev_control.value.sev_control.enable_encrypted_state =
+		enable_encrypted_state;
+	sev_control.value.sev_control.vmsa_gpa_page_number =
+		vmsa_gpa_page_number;
+
+	return mshv_set_vp_registers(vp->vp_index, vp->vp_partition->pt_id,
+				     1, &sev_control);
+}
+#endif
+
 static long
 mshv_partition_ioctl(struct file *filp, unsigned int ioctl, unsigned long arg)
 {
@@ -2008,13 +2087,54 @@ static void
 mshv_partition_quarantine_teardown(struct mshv_partition *partition)
 {
 	mshv_partition_fini_movable_regions(&partition->pt_mem_regions);
+	mshv_partition_fini_movable_regions(&partition->pt_retired_regions);
 	mshv_quarantine_partition(partition);
 }
 
-/*
- * Tear down a partition and remove it from the list.
- * Partition's refcount must be 0
- */
+static int mshv_partition_unmap_region_list(struct mshv_partition *partition,
+					    struct hlist_head *head)
+{
+	struct mshv_mem_region *region;
+	int first_error = 0;
+
+	hlist_for_each_entry(region, head, hnode) {
+		int ret;
+
+		spin_lock(&partition->pt_mem_regions_lock);
+		WRITE_ONCE(region->faults_blocked, true);
+		spin_unlock(&partition->pt_mem_regions_lock);
+
+		down_write(&region->mreg_fault_lock);
+		mutex_lock(&region->mreg_mutex);
+		ret = mshv_region_unmap(region);
+		mutex_unlock(&region->mreg_mutex);
+		up_write(&region->mreg_fault_lock);
+
+		if (ret) {
+			pt_err(partition,
+			       "Failed to unmap region at GFN %#llx: %d\n",
+			       region->start_gfn, ret);
+			if (!first_error)
+				first_error = ret;
+		} else if (region->mreg_type == MSHV_REGION_TYPE_MEM_MOVABLE) {
+			mshv_region_movable_fini(region);
+		}
+	}
+
+	return first_error;
+}
+
+static int mshv_partition_unmap_regions(struct mshv_partition *partition)
+{
+	int ret, err;
+
+	ret = mshv_partition_unmap_region_list(partition,
+					       &partition->pt_mem_regions);
+	err = mshv_partition_unmap_region_list(partition,
+					       &partition->pt_retired_regions);
+	return ret ?: err;
+}
+
 static int mshv_teardown_finalize_partition(u64 partition_id)
 {
 	int ret = hv_call_finalize_partition(partition_id);
@@ -2039,51 +2159,40 @@ static void mshv_teardown_delete_partition(u64 partition_id)
 	     partition_id, ret);
 }
 
-static void destroy_partition(struct mshv_partition *partition)
+static int mshv_partition_check_unmapped(struct mshv_partition *partition,
+					 struct hlist_head *head)
 {
-	struct mshv_vp *vp;
 	struct mshv_mem_region *region;
-	struct hlist_node *n;
-	int i;
 
-	if (refcount_read(&partition->pt_ref_count)) {
-		pt_err(partition,
-		       "Attempt to destroy partition but refcount > 0\n");
-		return;
-	}
-
-	trace_mshv_destroy_partition(partition->pt_id);
-
-	/*
-	 * Best-effort unmap every region before finalization. Keep faults
-	 * blocked even if an unmap fails; finalization revokes remaining GPA
-	 * mappings for initialized partitions.
-	 */
-	hlist_for_each_entry(region, &partition->pt_mem_regions, hnode) {
-		int unmap_ret;
-
-		spin_lock(&partition->pt_mem_regions_lock);
-		WRITE_ONCE(region->faults_blocked, true);
-		spin_unlock(&partition->pt_mem_regions_lock);
+	hlist_for_each_entry(region, head, hnode) {
+		bool mapping_may_exist;
 
-		down_write(&region->mreg_fault_lock);
 		mutex_lock(&region->mreg_mutex);
-		unmap_ret = mshv_region_unmap(region);
+		mapping_may_exist = region->mapping_may_exist;
 		mutex_unlock(&region->mreg_mutex);
-		up_write(&region->mreg_fault_lock);
 
-		if (unmap_ret)
+		if (mapping_may_exist) {
 			pt_err(partition,
-			       "Failed to unmap region at GFN %#llx: %d\n",
-			       region->start_gfn, unmap_ret);
-		else if (region->mreg_type == MSHV_REGION_TYPE_MEM_MOVABLE)
+			       "Region at GFN %#llx still mapped; retaining partition\n",
+			       region->start_gfn);
+			return -EBUSY;
+		}
+
+		if (region->mreg_type == MSHV_REGION_TYPE_MEM_MOVABLE)
 			mshv_region_movable_fini(region);
 	}
 
+	return 0;
+}
+
+static int mshv_partition_finalize_teardown(struct mshv_partition *partition)
+{
+	struct mshv_vp *vp;
+	int i, ret;
+
 	if (partition->pt_initialized) {
 		/*
-		 * Drain signals for the root scheduler before removing the
-		 * partition from the hash table.
+		 * Drain root-scheduler signals while the ISR can find the VPs.
 		 */
 		if (hv_scheduler_type == HV_SCHEDULER_TYPE_ROOT)
 			drain_all_vps(partition);
@@ -2137,32 +2246,233 @@ static void destroy_partition(struct mshv_partition *partition)
 		mshv_debugfs_partition_remove(partition);
 
 		/* Deallocates and unmaps everything including vCPUs and GPAs */
-		if (mshv_teardown_finalize_partition(partition->pt_id)) {
-			mshv_partition_quarantine_teardown(partition);
-			return;
-		}
+		ret = mshv_teardown_finalize_partition(partition->pt_id);
+		if (ret)
+			return ret;
 
 		partition->pt_initialized = false;
 		mshv_partition_clear_mapped(&partition->pt_mem_regions);
+		mshv_partition_clear_mapped(&partition->pt_retired_regions);
 	}
 
-	hlist_for_each_entry(region, &partition->pt_mem_regions, hnode) {
-		bool mapping_may_exist;
+	ret = mshv_partition_check_unmapped(partition,
+					    &partition->pt_mem_regions);
+	if (ret)
+		return ret;
+
+	return mshv_partition_check_unmapped(partition,
+					     &partition->pt_retired_regions);
+}
+
+#ifdef HV_SUPPORTS_SEV_SNP_GUESTS
+static int mshv_snp_set_isol_prop(struct mshv_partition *partition,
+				  u64 code, u64 value, u64 *status)
+{
+	int ret;
+
+	ret = mshv_init_async_handler(partition);
+	if (ret)
+		return ret;
+
+	*status = hv_call_set_partition_property_raw(partition->pt_id, code,
+						     value,
+						     mshv_async_hvcall_handler,
+						     partition);
+	return 0;
+}
+
+static int mshv_snp_stop_vps(struct mshv_partition *partition)
+{
+	struct hv_register_assoc explicit_suspend = {
+		.name = HV_REGISTER_EXPLICIT_SUSPEND,
+		.value.explicit_suspend.suspended = 1,
+	};
+	struct mshv_vp *vp;
+	int i, err, ret = 0;
+
+	for (i = 0; i < MSHV_MAX_VPS; i++) {
+		vp = partition->pt_vp_array[i];
+		if (!vp)
+			continue;
+
+		err = mshv_set_vp_registers(vp->vp_index,
+					    vp->vp_partition->pt_id, 1,
+					    &explicit_suspend);
+		if (err) {
+			vp_err(vp, "Failed to set explicit suspend: %d\n", err);
+			if (!ret)
+				ret = err;
+		}
+
+		err = set_sev_control_register(vp, 0, 0);
+		if (err) {
+			vp_err(vp, "Failed to clear SEV control register: %d\n",
+			       err);
+			if (!ret)
+				ret = err;
+		}
+	}
+
+	return ret;
+}
+
+/*
+ * The VMM can change isolation properties directly via hypercalls, and the
+ * hypervisor does not let the root read them back. Attempt each teardown step
+ * unconditionally and rely on partition finalization to gate backing release.
+ */
+static int destroy_snp_partition_state(struct mshv_partition *partition)
+{
+	union hv_partition_isolation_control isolation_control = {};
+	u64 status;
+	int err, ret = 0;
+
+	err = mshv_snp_stop_vps(partition);
+	if (err && !ret)
+		ret = err;
+
+	/*
+	 * Clearing the runnable bit fails if the partition never became
+	 * runnable. If it fails for a runnable partition, INSECURE_DIRTY below
+	 * fails with HV_STATUS_OPERATION_DENIED and logs the error.
+	 */
+	err = mshv_snp_set_isol_prop(partition,
+				     HV_PARTITION_PROPERTY_ISOLATION_CONTROL,
+				     isolation_control.as_uint64, &status);
+	if (err && !ret)
+		ret = err;
+	if (!err && !hv_result_success(status))
+		pt_dbg(partition, "Isolation control not cleared: %s\n",
+		       hv_result_to_string(status));
+
+	/*
+	 * INSECURE_DIRTY is only valid from a secure state; partitions that
+	 * never completed import return HV_STATUS_INVALID_PARTITION_STATE and
+	 * can still be finalized.
+	 */
+	err = mshv_snp_set_isol_prop(partition,
+				     HV_PARTITION_PROPERTY_ISOLATION_STATE,
+				     HV_PARTITION_ISOLATION_INSECURE_DIRTY,
+				     &status);
+	if (!err && hv_result(status) == HV_STATUS_INVALID_PARTITION_STATE) {
+		pt_dbg(partition, "Partition is not secure\n");
+	} else if (!err && !hv_result_success(status)) {
+		pt_err(partition,
+		       "Failed to set isolation state to INSECURE_DIRTY: %s\n",
+		       hv_result_to_string(status));
+		err = hv_result_to_errno(status);
+	}
+	if (err && !ret)
+		ret = err;
+
+	return ret;
+}
+
+static int mshv_partition_destroy_isolation(struct mshv_partition *partition)
+{
+	int ret;
+
+	if (!partition->pt_initialized)
+		return 0;
+
+	ret = destroy_snp_partition_state(partition);
+	if (ret)
+		pt_err(partition,
+		       "Failed to destroy SNP state, continuing teardown: %d\n",
+		       ret);
+	return ret;
+}
+
+static int mshv_reclaim_region_list(struct mshv_partition *partition,
+				    struct hlist_head *head)
+{
+	struct mshv_mem_region *region;
+	int first_error = 0;
+
+	hlist_for_each_entry(region, head, hnode) {
+		int ret;
+
+		if (!mshv_defer_snp_region(region))
+			continue;
 
 		mutex_lock(&region->mreg_mutex);
-		mapping_may_exist = region->mapping_may_exist;
+		ret = mshv_region_reclaim(region);
 		mutex_unlock(&region->mreg_mutex);
-
-		if (mapping_may_exist) {
+		if (ret) {
 			pt_err(partition,
-			       "Region at GFN %#llx still mapped; retaining partition\n",
-			       region->start_gfn);
+			       "Failed to reclaim SNP region at GFN %#llx: %d\n",
+			       region->start_gfn, ret);
+			if (!first_error)
+				first_error = ret;
+		}
+	}
+
+	return first_error;
+}
+
+static int mshv_partition_restore_host_access(struct mshv_partition *partition)
+{
+	int ret, err;
+
+	ret = mshv_reclaim_region_list(partition, &partition->pt_mem_regions);
+	err = mshv_reclaim_region_list(partition,
+				       &partition->pt_retired_regions);
+	return ret ?: err;
+}
+
+static int mshv_teardown_snp_partition(struct mshv_partition *partition)
+{
+	int ret;
+
+	/*
+	 * Unmap and isolation cleanup are best-effort; finalization below
+	 * revokes remaining mappings and VPs and gates backing release.
+	 */
+	(void)mshv_partition_unmap_regions(partition);
+	(void)mshv_partition_destroy_isolation(partition);
+
+	ret = mshv_partition_finalize_teardown(partition);
+	if (ret)
+		return ret;
+
+	return mshv_partition_restore_host_access(partition);
+}
+#endif
+
+/*
+ * Tear down a partition and remove it from the list.
+ * Partition's refcount must be 0
+ */
+static void destroy_partition(struct mshv_partition *partition)
+{
+	struct mshv_mem_region *region;
+	struct hlist_node *n;
+	bool torn_down = false;
+	int i;
+
+	if (refcount_read(&partition->pt_ref_count)) {
+		pt_err(partition,
+		       "Attempt to destroy partition but refcount > 0\n");
+		return;
+	}
+
+	trace_mshv_destroy_partition(partition->pt_id);
+
+#ifdef HV_SUPPORTS_SEV_SNP_GUESTS
+	if (mshv_partition_encrypted(partition)) {
+		if (mshv_teardown_snp_partition(partition)) {
+			mshv_partition_quarantine_teardown(partition);
+			return;
+		}
+		torn_down = true;
+	}
+#endif
+	if (!torn_down) {
+		(void)mshv_partition_unmap_regions(partition);
+		if (mshv_partition_finalize_teardown(partition)) {
 			mshv_partition_quarantine_teardown(partition);
 			return;
 		}
-
-		if (region->mreg_type == MSHV_REGION_TYPE_MEM_MOVABLE)
-			mshv_region_movable_fini(region);
 	}
 
 	remove_partition(partition);
@@ -2177,6 +2487,11 @@ static void destroy_partition(struct mshv_partition *partition)
 		hlist_del_init(&region->hnode);
 		mshv_region_put(region);
 	}
+	hlist_for_each_entry_safe(region, n, &partition->pt_retired_regions,
+				  hnode) {
+		hlist_del_init(&region->hnode);
+		mshv_region_put(region);
+	}
 
 	mshv_teardown_delete_partition(partition->pt_id);
 
@@ -2374,13 +2689,13 @@ mshv_ioctl_create_partition(void __user *user_arg, struct device *module_dev)
 	mutex_init(&partition->pt_irq_lock);
 
 	init_completion(&partition->async_hypercall);
-
 	INIT_HLIST_HEAD(&partition->irq_ack_notifier_list);
 
 	INIT_HLIST_HEAD(&partition->pt_devices);
 
 	spin_lock_init(&partition->pt_mem_regions_lock);
 	INIT_HLIST_HEAD(&partition->pt_mem_regions);
+	INIT_HLIST_HEAD(&partition->pt_retired_regions);
 
 	mshv_eventfd_init(partition);
 
-- 
2.43.0

