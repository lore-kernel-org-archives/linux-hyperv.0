Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798452833;
	b=XURIsnd//FOdeDglOz8otV0fwl4AEJKnSbyqCez4r/qIS+SORkD+bRHADpqrh7Vf1Ynq
	 BU0JiPnA4JpJSmdLjNzkSixT+pDs0cEF8TRQ2/PjjTc6Km6Kb4lASJnbB6ElFcYuHZDV0
	 7iQTIChpyE7arjLJxsE/3+us6CAr1tWLHnb8IUnaLCted/oT6E6RP+VNRNA38sCk1UMaC
	 f1CZpCTEs0unRTmwgzQToCNSJ2T63ozOKeRDwRPw50CMg4Mnhc5BIVKNyOn3jMXCghz/t
	 tvsDGv6j6bqpdz6A8RVQTcno8xQn6YgGFBP0+epzxhgEMr7p9eVlqa2gpWfx7y4dkGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798452833;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=UDyhxH+C5dz9Qwd8ZKepAuzQ4eZu7iMLBqOZLVpWieQ=;
	b=i6/QrRT5t6vd3vrylFY8pW6jMZ8Nd2T+ZbYp0pP+MSJI6B8dFhC4Pq6HDmKFr13XQ9k2
	 Iidn0NWPPn9gZVc0I6RTekZST75cBv7pwROGAPzEwa7JDcgQjjzWfIYnLNWkkpj0VBJWi
	 cVMpRIiJtZBosV7zupigACuhio6ROcgPu9oA2GVoK77JWTXMJqTwAvKwQxS4tEOtaua2U
	 V0abQ573ufAB08rdMux6Y/yq3uEJVDycGbsFgra8jNFWBOAgbRL1HklQ9eJJqknLQuGKN
	 YsklAkmPaT0qD8bf7J4EDruh/XU15xcy+GXPkd/DUX6AgptLf9jdSPBd5afxbY9vo4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b="qfrORG/l";
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2AB70606A6A9;
	Mon, 28 Dec 2026 10:13:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AB70606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=qfrORG/l
Received: from weh-cvm-dev-vm.y50bckvjo0hefgfnzfztsfttff.phxx.internal.cloudapp.net (unknown [20.169.55.37])
	by linux.microsoft.com (Postfix) with ESMTPSA id B0E6D20B716C;
	Mon, 28 Dec 2026 02:13:45 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com B0E6D20B716C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1798452826;
	bh=UDyhxH+C5dz9Qwd8ZKepAuzQ4eZu7iMLBqOZLVpWieQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=qfrORG/lgGOQv9W/iHcQ37P+GVY9iu1VPsm7H/5LiSSajhAKY+5AOyvUlJvwhCNo7
	 iqdstmr3yHhR3NUv+NuKVPLEHSsqF9P53ixVhAuthRDsN2z93Jjt1liMOxzc8sCSnU
	 bK8RcYxUuIEitFq1fmojOsQOqRcWc4MEo65KjAXU=
From: Wei Hu <weh@linux.microsoft.com>
To: linux-hyperv@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	weh@microsoft.com,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Praveen K Paladugu <prapal@linux.microsoft.com>,
	Nuno Das Neves <nunodasneves@linux.microsoft.com>,
	Mukesh Rathor <mrathor@linux.microsoft.com>,
	Muminul Islam <muislam@microsoft.com>,
	Stanislav Kinsburskii <skinsburskii@linux.microsoft.com>,
	Allen Pais <apais@linux.microsoft.com>,
	Hamza Mahfooz <hamza@kernel.org>,
	Naman Jain <namjain@linux.microsoft.com>,
	Saurabh Sengar <ssengar@linux.microsoft.com>
Subject: [PATCH v9 02/13] mshv: retain memory regions until unmap succeeds
Date: Mon, 28 Dec 2026 10:13:24 +0000
Message-ID: <20261228101345.4087506-3-weh@linux.microsoft.com>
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

Do not remove a region from the partition list or unpin its pages until
a checked UnmapGpaPages hypercall has completed. Validate repetition
progress so malformed zero or oversized completion counts cannot spin or
conceal partial state, and yield between unmap batches. Also reject
guest PFN and userspace address wraparound in MSHV_SET_GUEST_MEMORY.

Unmap every region using 2 MiB-aligned large-page chunks where possible
(head, aligned middle with HV_UNMAP_GPA_LARGE_PAGE, and tail) regardless
of mreg_pages[], so movable regions with 2 MiB mappings or no-access
holes and MMIO regions are all unmapped uniformly.

Each failed pinned-map chunk first rolls back that chunk. If earlier
chunks may still be mapped, attempt a checked full-region unmap before
restoring encrypted host access and invalidating the unpublished region.
Preserve the original map error. If cleanup fails or remains uncertain,
block faults on the region and retain the region, partition, and module
rather than allowing the child partition to access freed pages. Reject
both partition and VP ioctls on quarantined partitions, serialize
quarantine transitions atomically, and keep fallible hypervisor cleanup
out of the kref release callback.

For movable regions, avoid acquiring fs_reclaim under mreg_mutex or
mreg_fault_lock:
- Issue the initial NO_ACCESS map outside mreg_mutex and record
  mapping_may_exist under mreg_mutex afterward.
- On GPA faults, use hv_call_map_gpa_pages_nodeposit() under mreg_mutex
  and drop mreg_fault_lock before mmput() and before depositing memory
  and retrying.
- In the MMU interval notifier, immediately reject non-blockable ranges
  and revoke guest access without allocating or depositing memory: try
  hv_call_map_gpa_pages_nodeposit() first, widen to the enclosing
  2 MiB-aligned block if splitting needs a deposit, and fall back to
  UnmapGpaPages. Always clear mreg_pages[], quarantine and block faults
  on unrecoverable failure, and return true for blockable ranges.

Explicit unmap blocks and drains faults with mreg_fault_lock, then takes
mreg_mutex around the checked hypervisor unmap. On failure, restore list
visibility and the prior faults_blocked state so a failed unmap cannot
re-enable faults on a failed retained region. Remove the interval
notifier only after dropping both locks.

During partition initialization unwind and partition teardown, check
hv_call_finalize_partition(), hv_call_withdraw_memory(), and
hv_call_delete_partition(), best-effort unmap every region without
aborting on an error, harden VP signal draining with an uninterruptible
signed-delta wait, keep VP structures intact until after
remove_partition() completes synchronize_rcu(), and unregister movable
interval notifiers before quarantining a partition whose finalization
fails or that still has mapped regions.

Fixes: 621191d709b1 ("Drivers: hv: Introduce mshv_root module to expose /dev/mshv to VMMs")
Fixes: b9a66cd5ccbb ("mshv: Add support for movable memory regions")
Signed-off-by: Wei Hu <weh@linux.microsoft.com>
---
 drivers/hv/mshv_regions.c      | 427 ++++++++++++++++++++++++---------
 drivers/hv/mshv_root.h         |  20 +-
 drivers/hv/mshv_root_hv_call.c | 111 +++++++--
 drivers/hv/mshv_root_main.c    | 371 ++++++++++++++++++++++------
 4 files changed, 721 insertions(+), 208 deletions(-)

diff --git a/drivers/hv/mshv_regions.c b/drivers/hv/mshv_regions.c
index d5f3c75abd89..ad3eec03767d 100644
--- a/drivers/hv/mshv_regions.c
+++ b/drivers/hv/mshv_regions.c
@@ -17,6 +17,7 @@
 
 #include "mshv_root.h"
 
+#define HV_PAGES_PER_LARGE_PAGE			(SZ_2M / HV_HYP_PAGE_SIZE)
 #define MSHV_MAP_FAULT_IN_PAGES				PTRS_PER_PMD
 
 /**
@@ -75,6 +76,36 @@ static unsigned int mshv_chunk_stride(struct page **pages, u64 gfn,
 	return 1 << PMD_ORDER;
 }
 
+static long mshv_region_chunk_count(struct mshv_mem_region *region,
+				    u64 page_offset, u64 page_count,
+				    bool *huge_page)
+{
+	struct page **pages = &region->mreg_pages[page_offset];
+	u64 gfn = region->start_gfn + page_offset;
+	u64 count;
+	unsigned int stride;
+
+	if (!page_count || !pages[0])
+		return -EINVAL;
+
+	stride = mshv_chunk_stride(pages, gfn, page_count);
+
+	/* Start at stride since the first stride is validated */
+	for (count = stride; count < page_count; count += stride) {
+		/* Break if current page is not present */
+		if (!pages[count])
+			break;
+
+		/* Break if stride size changes */
+		if (stride != mshv_chunk_stride(&pages[count], gfn + count,
+						page_count - count))
+			break;
+	}
+
+	*huge_page = stride > 1;
+	return count;
+}
+
 /**
  * mshv_region_process_chunk - Processes a contiguous chunk of memory pages
  *                             in a region.
@@ -104,30 +135,16 @@ static long mshv_region_process_chunk(struct mshv_mem_region *region,
 						     u64 page_count,
 						     bool huge_page))
 {
-	struct page **pages = &region->mreg_pages[page_offset];
-	u64 gfn = region->start_gfn + page_offset;
-	u64 count;
-	unsigned int stride;
+	bool huge_page;
+	long count;
 	int ret;
 
-	if (!page_count || !pages[0])
-		return -EINVAL;
+	count = mshv_region_chunk_count(region, page_offset, page_count,
+					&huge_page);
+	if (count < 0)
+		return count;
 
-	stride = mshv_chunk_stride(pages, gfn, page_count);
-
-	/* Start at stride since the first stride is validated */
-	for (count = stride; count < page_count; count += stride) {
-		/* Break if current page is not present */
-		if (!pages[count])
-			break;
-
-		/* Break if stride size changes */
-		if (stride != mshv_chunk_stride(&pages[count], gfn + count,
-						page_count - count))
-			break;
-	}
-
-	ret = handler(region, flags, page_offset, count, stride > 1);
+	ret = handler(region, flags, page_offset, count, huge_page);
 	if (ret)
 		return ret;
 
@@ -208,6 +225,8 @@ struct mshv_mem_region *mshv_region_create(u64 guest_pfn, u64 nr_pages,
 		region->hv_map_flags |= HV_MAP_GPA_EXECUTABLE;
 
 	kref_init(&region->mreg_refcount);
+	mutex_init(&region->mreg_mutex);
+	init_rwsem(&region->mreg_fault_lock);
 
 	return region;
 }
@@ -265,13 +284,21 @@ static int mshv_region_chunk_remap(struct mshv_mem_region *region,
 				   u64 page_offset, u64 page_count,
 				   bool huge_page)
 {
+	bool chunk_mapping_may_exist;
+	int ret;
+
 	if (huge_page)
 		flags |= HV_MAP_GPA_LARGE_PAGE;
 
-	return hv_call_map_gpa_pages(region->partition->pt_id,
-				     region->start_gfn + page_offset,
-				     page_count, flags,
-				     region->mreg_pages + page_offset);
+	ret = hv_call_map_gpa_pages(region->partition->pt_id,
+				    region->start_gfn + page_offset,
+				    page_count, flags,
+				    region->mreg_pages + page_offset,
+				    &chunk_mapping_may_exist);
+	if (chunk_mapping_may_exist)
+		region->mapping_may_exist = true;
+
+	return ret;
 }
 
 static int mshv_region_remap_pages(struct mshv_mem_region *region,
@@ -283,6 +310,55 @@ static int mshv_region_remap_pages(struct mshv_mem_region *region,
 					 mshv_region_chunk_remap);
 }
 
+static int mshv_region_remap_pages_nodeposit(struct mshv_mem_region *region,
+					     u32 map_flags, u64 page_offset,
+					     u64 page_count,
+					     u64 *deposit_status)
+{
+	if (page_offset + page_count > region->nr_pages)
+		return -EINVAL;
+
+	while (page_count) {
+		bool chunk_mapping_may_exist;
+		bool huge_page;
+		u32 flags = map_flags;
+		long count;
+		int ret;
+
+		if (!region->mreg_pages[page_offset]) {
+			page_offset++;
+			page_count--;
+			continue;
+		}
+
+		count = mshv_region_chunk_count(region, page_offset, page_count,
+						&huge_page);
+		if (count < 0)
+			return count;
+
+		if (huge_page)
+			flags |= HV_MAP_GPA_LARGE_PAGE;
+
+		ret = hv_call_map_gpa_pages_nodeposit(region->partition->pt_id,
+						      region->start_gfn +
+						      page_offset,
+						      count, flags,
+						      region->mreg_pages +
+						      page_offset,
+						      &chunk_mapping_may_exist,
+						      deposit_status);
+		if (chunk_mapping_may_exist)
+			region->mapping_may_exist = true;
+		if (ret)
+			return ret;
+
+		page_offset += count;
+		page_count -= count;
+	}
+
+	return 0;
+}
+
 int mshv_region_map(struct mshv_mem_region *region)
 {
 	u32 map_flags = region->hv_map_flags;
@@ -344,50 +420,110 @@ int mshv_region_pin(struct mshv_mem_region *region)
 	return ret < 0 ? ret : -ENOMEM;
 }
 
-static int mshv_region_chunk_unmap(struct mshv_mem_region *region,
-				   u32 flags,
-				   u64 page_offset, u64 page_count,
-				   bool huge_page)
+/*
+ * Split a GFN range into an unaligned head, a 2M-aligned middle, and a tail,
+ * invoking @fn on each non-empty piece. Ranges with no 2M-aligned middle are
+ * handled in one call.
+ */
+static int mshv_region_for_each_gfn_chunk(struct mshv_mem_region *region,
+					  u64 gfn, u64 nr_pages,
+					  u32 base_flags, u32 large_flag,
+					  int (*fn)(struct mshv_mem_region *,
+						    u64, u64, u32))
 {
-	if (huge_page)
-		flags |= HV_UNMAP_GPA_LARGE_PAGE;
+	u64 rem, head, aligned, tail;
+	int ret;
 
-	return hv_call_unmap_gpa_pages(region->partition->pt_id,
-				       region->start_gfn + page_offset,
-				       page_count, flags);
+	rem = gfn & (HV_PAGES_PER_LARGE_PAGE - 1);
+	head = rem ? min(HV_PAGES_PER_LARGE_PAGE - rem, nr_pages) : 0;
+	aligned = ALIGN_DOWN(nr_pages - head, HV_PAGES_PER_LARGE_PAGE);
+	tail = nr_pages - head - aligned;
+
+	if (!aligned)
+		return nr_pages ? fn(region, gfn, nr_pages, base_flags) : 0;
+
+	if (head) {
+		ret = fn(region, gfn, head, base_flags);
+		if (ret)
+			return ret;
+		gfn += head;
+	}
+
+	if (aligned) {
+		ret = fn(region, gfn, aligned, base_flags | large_flag);
+		if (ret)
+			return ret;
+		gfn += aligned;
+	}
+
+	if (tail) {
+		ret = fn(region, gfn, tail, base_flags);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
 }
 
-static int mshv_region_unmap(struct mshv_mem_region *region)
+static int mshv_remap_noaccess_gfns(struct mshv_mem_region *region,
+				    u64 gfn, u64 count, u32 flags)
 {
-	return mshv_region_process_range(region, 0,
-					 0, region->nr_pages,
-					 mshv_region_chunk_unmap);
+	bool chunk_mapping_may_exist = false;
+	u64 deposit_status = 0;
+	int ret;
+
+	ret = hv_call_map_gpa_pages_nodeposit(region->partition->pt_id, gfn,
+					      count, flags, NULL,
+					      &chunk_mapping_may_exist,
+					      &deposit_status);
+	if (chunk_mapping_may_exist)
+		region->mapping_may_exist = true;
+
+	return ret;
+}
+
+static int mshv_unmap_gfns(struct mshv_mem_region *region, u64 gfn,
+			   u64 count, u32 flags)
+{
+	return hv_call_unmap_gpa_pages(region->partition->pt_id, gfn, count,
+				       flags);
+}
+
+int mshv_region_unmap(struct mshv_mem_region *region)
+{
+	int ret;
+
+	if (!region->mapping_may_exist)
+		return 0;
+
+	/*
+	 * Unmap the entire GFN range regardless of mreg_pages[] so movable
+	 * regions with 2M mappings or no-access holes and MMIO regions are
+	 * all handled uniformly.
+	 */
+	ret = mshv_region_for_each_gfn_chunk(region, region->start_gfn,
+					     region->nr_pages, 0,
+					     HV_UNMAP_GPA_LARGE_PAGE,
+					     mshv_unmap_gfns);
+	if (!ret)
+		region->mapping_may_exist = false;
+
+	return ret;
 }
 
 static void mshv_region_destroy(struct kref *ref)
 {
 	struct mshv_mem_region *region =
 		container_of(ref, struct mshv_mem_region, mreg_refcount);
-	struct mshv_partition *partition = region->partition;
-	int ret;
+
+	/* Callers must retain the list reference until cleanup is certain. */
+	if (WARN_ON_ONCE(region->mapping_may_exist))
+		return;
 
 	if (region->mreg_type == MSHV_REGION_TYPE_MEM_MOVABLE)
 		mshv_region_movable_fini(region);
 
-	if (mshv_partition_encrypted(partition)) {
-		ret = mshv_region_share(region);
-		if (ret) {
-			pt_err(partition,
-			       "Failed to regain access to memory, unpinning user pages will fail and crash the host error: %d\n",
-			       ret);
-			return;
-		}
-	}
-
-	mshv_region_unmap(region);
-
 	mshv_region_invalidate(region);
-
 	vfree(region);
 }
 
@@ -401,25 +537,24 @@ int mshv_region_get(struct mshv_mem_region *region)
 	return kref_get_unless_zero(&region->mreg_refcount);
 }
 
-/**
- * mshv_region_range_fault - Handle memory range faults for a given region.
- * @region: Pointer to the memory region structure.
- * @page_offset: Offset of the page within the region.
- * @page_count: Number of pages to handle.
- *
- * This function resolves memory faults for a specified range of pages
- * within a memory region. It uses HMM (Heterogeneous Memory Management)
- * to fault in the required pages and updates the region's page array.
+/*
+ * Fault and map pages for a movable region.
  *
- * Return: 0 on success, negative error code on failure.
+ * Teardown sets faults_blocked and takes mreg_fault_lock for write to drain
+ * in-flight faults. Drop mreg_mutex and mreg_fault_lock before retrying on a
+ * notifier sequence change or depositing memory for the hypervisor, so
+ * mreg_mutex never sits above fs_reclaim / MMU notifier invalidation.
  */
 static int mshv_region_range_fault(struct mshv_mem_region *region,
 				   u64 page_offset, u64 page_count)
 {
+	u64 deposit_status;
+	bool retry_seq;
 	struct hmm_range range = {
 		.notifier = &region->mreg_mni,
 		.default_flags = HMM_PFN_REQ_FAULT | HMM_PFN_REQ_WRITE,
 	};
+	struct mm_struct *mm;
 	unsigned long *pfns;
 	int ret;
 	u64 i;
@@ -432,27 +567,53 @@ static int mshv_region_range_fault(struct mshv_mem_region *region,
 	range.start = region->start_uaddr + page_offset * HV_HYP_PAGE_SIZE;
 	range.end = range.start + page_count * HV_HYP_PAGE_SIZE;
 
-again:
+retry:
+	deposit_status = 0;
+	retry_seq = false;
+	mm = NULL;
+	down_read(&region->mreg_fault_lock);
+	if (READ_ONCE(region->faults_blocked) ||
+	    !mmget_not_zero(region->mreg_mni.mm)) {
+		ret = -ECANCELED;
+		goto out_unlock_faults;
+	}
+	mm = region->mreg_mni.mm;
+
 	ret = hmm_range_fault_unlocked_timeout(&range, 0);
 	if (ret)
-		goto out;
+		goto out_unlock_faults;
 
 	mutex_lock(&region->mreg_mutex);
-
 	if (mmu_interval_read_retry(range.notifier, range.notifier_seq)) {
 		mutex_unlock(&region->mreg_mutex);
-		cond_resched();
-		goto again;
+		retry_seq = true;
+		goto out_unlock_faults;
 	}
 
 	for (i = 0; i < page_count; i++)
 		region->mreg_pages[page_offset + i] = hmm_pfn_to_page(pfns[i]);
 
-	ret = mshv_region_remap_pages(region, region->hv_map_flags,
-				      page_offset, page_count);
-
+	ret = mshv_region_remap_pages_nodeposit(region, region->hv_map_flags,
+						page_offset, page_count,
+						&deposit_status);
 	mutex_unlock(&region->mreg_mutex);
-out:
+
+out_unlock_faults:
+	up_read(&region->mreg_fault_lock);
+	if (mm)
+		mmput(mm);
+	if (retry_seq) {
+		cond_resched();
+		goto retry;
+	}
+	if (ret == -EAGAIN && deposit_status) {
+		ret = hv_deposit_memory(region->partition->pt_id,
+					deposit_status);
+		if (!ret) {
+			cond_resched();
+			goto retry;
+		}
+	}
 	kfree(pfns);
 	return ret;
 }
@@ -472,32 +633,45 @@ bool mshv_region_handle_gfn_fault(struct mshv_mem_region *region, u64 gfn)
 
 	ret = mshv_region_range_fault(region, page_offset, page_count);
 
-	WARN_ONCE(ret,
+	WARN_ONCE(ret && ret != -ECANCELED,
 		  "p%llu: GPA intercept failed: region %#llx-%#llx, gfn %#llx, page_offset %llu, page_count %llu\n",
 		  region->partition->pt_id, region->start_uaddr,
-		  region->start_uaddr + (region->nr_pages << HV_HYP_PAGE_SHIFT),
+		  region->start_uaddr +
+		  (region->nr_pages << HV_HYP_PAGE_SHIFT),
 		  gfn, page_offset, page_count);
 
 	return !ret;
 }
 
+static int mshv_region_invalidate_fallback(struct mshv_mem_region *region,
+					   u64 start_gfn, u64 inv_count,
+					   int ret, u64 deposit_status)
+{
+	if (ret == -EAGAIN && deposit_status)
+		ret = mshv_region_for_each_gfn_chunk(region, start_gfn,
+						     inv_count,
+						     HV_MAP_GPA_NO_ACCESS,
+						     HV_MAP_GPA_LARGE_PAGE,
+						     mshv_remap_noaccess_gfns);
+	if (ret)
+		ret = mshv_region_for_each_gfn_chunk(region, start_gfn,
+						     inv_count, 0,
+						     HV_UNMAP_GPA_LARGE_PAGE,
+						     mshv_unmap_gfns);
+	return ret;
+}
+
 /**
  * mshv_region_interval_invalidate - Invalidate a range of memory region
  * @mni: Pointer to the mmu_interval_notifier structure
  * @range: Pointer to the mmu_notifier_range structure
  * @cur_seq: Current sequence number for the interval notifier
  *
- * This function invalidates a memory region by remapping its pages with
- * no access permissions. It locks the region's mutex to ensure thread safety
- * and updates the sequence number for the interval notifier. If the range
- * is blockable, it uses a blocking lock; otherwise, it attempts a non-blocking
- * lock and returns false if unsuccessful.
- *
- * NOTE: Failure to invalidate a region is a serious error, as the pages will
- * be considered freed while they are still mapped by the hypervisor.
- * Any attempt to access such pages will likely crash the system.
+ * Revokes guest access for the invalidated range under mreg_mutex without
+ * allocating memory or depositing pages to the hypervisor. Rejects
+ * non-blockable ranges because acquiring mreg_mutex may sleep.
  *
- * Return: true if the region was successfully invalidated, false otherwise.
+ * Return: true for blockable ranges, false for non-blockable ranges.
  */
 static bool mshv_region_interval_invalidate(struct mmu_interval_notifier *mni,
 					    const struct mmu_notifier_range *range,
@@ -506,9 +680,12 @@ static bool mshv_region_interval_invalidate(struct mmu_interval_notifier *mni,
 	struct mshv_mem_region *region = container_of(mni,
 						      struct mshv_mem_region,
 						      mreg_mni);
-	u64 page_offset, page_count;
+	u64 page_offset, page_count, inv_offset, inv_count;
 	unsigned long mstart, mend;
-	int ret = -EPERM;
+	int ret = 0;
+
+	if (!mmu_notifier_range_blockable(range))
+		return false;
 
 	mstart = max(range->start, region->start_uaddr);
 	mend = min(range->end, region->start_uaddr +
@@ -516,35 +693,64 @@ static bool mshv_region_interval_invalidate(struct mmu_interval_notifier *mni,
 
 	page_offset = HVPFN_DOWN(mstart - region->start_uaddr);
 	page_count = HVPFN_DOWN(mend - mstart);
+	inv_offset = page_offset;
+	inv_count = page_count;
 
-	if (mmu_notifier_range_blockable(range))
-		mutex_lock(&region->mreg_mutex);
-	else if (!mutex_trylock(&region->mreg_mutex))
-		goto out_fail;
-
+	mutex_lock(&region->mreg_mutex);
 	mmu_interval_set_seq(mni, cur_seq);
 
-	ret = mshv_region_remap_pages(region, HV_MAP_GPA_NO_ACCESS,
-				      page_offset, page_count);
-	if (ret)
-		goto out_unlock;
+	if (region->mapping_may_exist && page_count) {
+		u64 deposit_status = 0;
 
-	mshv_region_invalidate_pages(region, page_offset, page_count);
+		/*
+		 * Never deposit memory from an MMU notifier callback. If
+		 * splitting a 2M mapping needs a deposit, widen to the
+		 * enclosing 2M-aligned range within the region so no split is
+		 * needed, and fall back to UnmapGpaPages if remapping still
+		 * fails.
+		 */
+		ret = mshv_region_remap_pages_nodeposit(region,
+							HV_MAP_GPA_NO_ACCESS,
+							page_offset, page_count,
+							&deposit_status);
+		if (ret) {
+			u64 gfn = region->start_gfn + page_offset;
+			u64 reg_end = region->start_gfn + region->nr_pages;
+			u64 aligned = ALIGN_DOWN(gfn, HV_PAGES_PER_LARGE_PAGE);
+			u64 start_gfn = max(region->start_gfn, aligned);
+			u64 end_gfn = gfn + page_count;
+			u64 rem = end_gfn & (HV_PAGES_PER_LARGE_PAGE - 1);
+
+			if (rem)
+				end_gfn += min(HV_PAGES_PER_LARGE_PAGE - rem,
+					       reg_end - end_gfn);
+
+			inv_offset = start_gfn - region->start_gfn;
+			inv_count = end_gfn - start_gfn;
+			ret = mshv_region_invalidate_fallback(region, start_gfn,
+							      inv_count, ret,
+							      deposit_status);
+		}
+	}
 
+	mshv_region_invalidate_pages(region, inv_offset, inv_count);
+	if (ret)
+		WRITE_ONCE(region->faults_blocked, true);
 	mutex_unlock(&region->mreg_mutex);
 
-	return true;
+	if (ret) {
+		WARN_ONCE(ret,
+			  "Failed to invalidate region %#llx-%#llx (range %#lx-%#lx, event: %u, pages %#llx-%#llx, mm: %#llx): %d\n",
+			  region->start_uaddr,
+			  region->start_uaddr +
+			  (region->nr_pages << HV_HYP_PAGE_SHIFT),
+			  range->start, range->end, range->event,
+			  inv_offset, inv_offset + inv_count - 1,
+			  (u64)range->mm, ret);
+		mshv_quarantine_partition(region->partition);
+	}
 
-out_unlock:
-	mutex_unlock(&region->mreg_mutex);
-out_fail:
-	WARN_ONCE(ret,
-		  "Failed to invalidate region %#llx-%#llx (range %#lx-%#lx, event: %u, pages %#llx-%#llx, mm: %#llx): %d\n",
-		  region->start_uaddr,
-		  region->start_uaddr + (region->nr_pages << HV_HYP_PAGE_SHIFT),
-		  range->start, range->end, range->event,
-		  page_offset, page_offset + page_count - 1, (u64)range->mm, ret);
-	return false;
+	return true;
 }
 
 static const struct mmu_interval_notifier_ops mshv_region_mni_ops = {
@@ -553,7 +759,11 @@ static const struct mmu_interval_notifier_ops mshv_region_mni_ops = {
 
 void mshv_region_movable_fini(struct mshv_mem_region *region)
 {
+	if (!region->mni_registered)
+		return;
+
 	mmu_interval_notifier_remove(&region->mreg_mni);
+	region->mni_registered = false;
 }
 
 bool mshv_region_movable_init(struct mshv_mem_region *region)
@@ -567,7 +777,6 @@ bool mshv_region_movable_init(struct mshv_mem_region *region)
 	if (ret)
 		return false;
 
-	mutex_init(&region->mreg_mutex);
-
+	region->mni_registered = true;
 	return true;
 }
diff --git a/drivers/hv/mshv_root.h b/drivers/hv/mshv_root.h
index e2692ee2bc4a..a620a32671f7 100644
--- a/drivers/hv/mshv_root.h
+++ b/drivers/hv/mshv_root.h
@@ -8,6 +8,7 @@
 
 #include <linux/spinlock.h>
 #include <linux/mutex.h>
+#include <linux/rwsem.h>
 #include <linux/semaphore.h>
 #include <linux/sched.h>
 #include <linux/srcu.h>
@@ -88,10 +89,15 @@ struct mshv_mem_region {
 	u64 start_gfn;
 	u64 start_uaddr;
 	u32 hv_map_flags;
+	/* True until a checked hypervisor unmap has completed. */
+	bool mapping_may_exist;
 	struct mshv_partition *partition;
 	enum mshv_region_type mreg_type;
 	struct mmu_interval_notifier mreg_mni;
 	struct mutex mreg_mutex;	/* protects region pages remapping */
+	struct rw_semaphore mreg_fault_lock;
+	bool faults_blocked;
+	bool mni_registered;
 	struct page *mreg_pages[];
 };
 
@@ -139,6 +145,7 @@ struct mshv_partition {
 	struct mshv_girq_routing_table __rcu *pt_girq_tbl;
 	u64 isolation_type;
 	bool import_completed;
+	atomic_t teardown_quarantined;
 	bool pt_initialized;
 #if IS_ENABLED(CONFIG_DEBUG_FS)
 	struct dentry *pt_stats_dentry;
@@ -259,6 +266,7 @@ static inline bool mshv_partition_encrypted(struct mshv_partition *partition)
 
 struct mshv_partition *mshv_partition_get(struct mshv_partition *partition);
 void mshv_partition_put(struct mshv_partition *partition);
+void mshv_quarantine_partition(struct mshv_partition *partition);
 struct mshv_partition *mshv_partition_find(u64 partition_id) __must_hold(RCU);
 
 static inline bool is_l1vh_parent(u64 partition_id)
@@ -282,9 +290,16 @@ int hv_call_initialize_partition(u64 partition_id);
 int hv_call_scrub_partition(u64 partition_id);
 int hv_call_finalize_partition(u64 partition_id);
 int hv_call_delete_partition(u64 partition_id);
-int hv_call_map_mmio_pages(u64 partition_id, u64 gfn, u64 mmio_spa, u64 numpgs);
+int hv_call_map_mmio_pages(u64 partition_id, u64 gfn, u64 mmio_spa,
+			   u64 numpgs, bool *mapping_may_exist);
 int hv_call_map_gpa_pages(u64 partition_id, u64 gpa_target, u64 page_count,
-			  u32 flags, struct page **pages);
+			  u32 flags, struct page **pages,
+			  bool *mapping_may_exist);
+int hv_call_map_gpa_pages_nodeposit(u64 partition_id, u64 gpa_target,
+				    u64 page_count, u32 flags,
+				    struct page **pages,
+				    bool *mapping_may_exist,
+				    u64 *deposit_status);
 int hv_call_unmap_gpa_pages(u64 partition_id, u64 gpa_target, u64 page_count,
 			    u32 flags);
 int hv_call_delete_vp(u64 partition_id, u32 vp_index);
@@ -372,6 +387,7 @@ struct mshv_mem_region *mshv_region_create(u64 guest_pfn, u64 nr_pages,
 int mshv_region_share(struct mshv_mem_region *region);
 int mshv_region_unshare(struct mshv_mem_region *region);
 int mshv_region_map(struct mshv_mem_region *region);
+int mshv_region_unmap(struct mshv_mem_region *region);
 void mshv_region_invalidate(struct mshv_mem_region *region);
 int mshv_region_pin(struct mshv_mem_region *region);
 void mshv_region_put(struct mshv_mem_region *region);
diff --git a/drivers/hv/mshv_root_hv_call.c b/drivers/hv/mshv_root_hv_call.c
index ac9c786c27aa..a043cc383cc8 100644
--- a/drivers/hv/mshv_root_hv_call.c
+++ b/drivers/hv/mshv_root_hv_call.c
@@ -192,14 +192,21 @@ int hv_call_delete_partition(u64 partition_id)
 
 /* Ask the hypervisor to map guest ram pages or the guest mmio space */
 static int hv_do_map_gpa_hcall(u64 partition_id, u64 gfn, u64 page_struct_count,
-			       u32 flags, struct page **pages, u64 mmio_spa)
+			       u32 flags, struct page **pages, u64 mmio_spa,
+			       bool *mapping_may_exist, u64 *deposit_status)
 {
 	struct hv_input_map_gpa_pages *input_page;
 	u64 status, *pfnlist;
 	unsigned long irq_flags, large_shift = 0;
-	int ret = 0, done = 0;
 	u64 page_count = page_struct_count;
+	u64 done = 0;
+	bool cleanup_needed = false;
+	int ret = 0;
 
+	if (mapping_may_exist)
+		*mapping_may_exist = false;
+	if (deposit_status)
+		*deposit_status = 0;
 	if (page_count == 0 || (pages && mmio_spa))
 		return -EINVAL;
 
@@ -215,8 +222,9 @@ static int hv_do_map_gpa_hcall(u64 partition_id, u64 gfn, u64 page_struct_count,
 	}
 
 	while (done < page_count) {
-		ulong i, completed, remain = page_count - done;
-		int rep_count = min(remain, HV_MAP_GPA_BATCH_SIZE);
+		u64 i, completed, remain = page_count - done;
+		unsigned int rep_count = min_t(u64, remain,
+					       HV_MAP_GPA_BATCH_SIZE);
 
 		local_irq_save(irq_flags);
 		input_page = *this_cpu_ptr(hyperv_pcpu_input_arg);
@@ -226,48 +234,72 @@ static int hv_do_map_gpa_hcall(u64 partition_id, u64 gfn, u64 page_struct_count,
 		input_page->map_flags = flags;
 		pfnlist = input_page->source_gpa_page_list;
 
-		for (i = 0; i < rep_count; i++)
+		for (i = 0; i < rep_count; i++) {
 			if (flags & HV_MAP_GPA_NO_ACCESS) {
 				pfnlist[i] = 0;
 			} else if (pages) {
 				u64 index = (done + i) << large_shift;
 
-				if (index >= page_struct_count) {
-					ret = -EINVAL;
-					break;
-				}
 				pfnlist[i] = page_to_pfn(pages[index]);
 			} else {
 				pfnlist[i] = mmio_spa + done + i;
 			}
-		if (ret)
-			break;
+		}
 
 		status = hv_do_rep_hypercall(HVCALL_MAP_GPA_PAGES, rep_count, 0,
 					     input_page, NULL);
 		local_irq_restore(irq_flags);
 
 		completed = hv_repcomp(status);
+		if (completed > rep_count) {
+			cleanup_needed = true;
+			ret = -EIO;
+			break;
+		}
+		done += completed;
 
 		if (hv_result_needs_memory(status)) {
+			if (deposit_status) {
+				*deposit_status = status;
+				ret = -EAGAIN;
+				break;
+			}
 			ret = hv_deposit_memory(partition_id, status);
 			if (ret)
 				break;
-
-		} else if (!hv_result_success(status)) {
+			continue;
+		}
+		if (!hv_result_success(status)) {
 			ret = hv_result_to_errno(status);
 			break;
 		}
-
-		done += completed;
+		if (!completed) {
+			cleanup_needed = true;
+			ret = -EIO;
+			break;
+		}
 	}
 
-	if (ret && done) {
+	if (deposit_status && *deposit_status) {
+		if (done && mapping_may_exist)
+			*mapping_may_exist = true;
+	} else if (ret && (done || cleanup_needed)) {
 		u32 unmap_flags = 0;
+		int unmap_ret;
 
 		if (flags & HV_MAP_GPA_LARGE_PAGE)
 			unmap_flags |= HV_UNMAP_GPA_LARGE_PAGE;
-		hv_call_unmap_gpa_pages(partition_id, gfn, done, unmap_flags);
+		/*
+		 * Unmap the full request so no unknown partial mapping
+		 * survives.
+		 */
+		unmap_ret =
+			hv_call_unmap_gpa_pages(partition_id, gfn,
+						page_struct_count, unmap_flags);
+		if (unmap_ret && mapping_may_exist)
+			*mapping_may_exist = true;
+	} else if (!ret && mapping_may_exist) {
+		*mapping_may_exist = true;
 	}
 
 	return ret;
@@ -275,16 +307,34 @@ static int hv_do_map_gpa_hcall(u64 partition_id, u64 gfn, u64 page_struct_count,
 
 /* Ask the hypervisor to map guest ram pages */
 int hv_call_map_gpa_pages(u64 partition_id, u64 gpa_target, u64 page_count,
-			  u32 flags, struct page **pages)
+			  u32 flags, struct page **pages,
+			  bool *mapping_may_exist)
 {
 	return hv_do_map_gpa_hcall(partition_id, gpa_target, page_count,
-				   flags, pages, 0);
+				   flags, pages, 0, mapping_may_exist, NULL);
+}
+
+/*
+ * Map guest RAM pages without depositing memory under the caller's locks.
+ * Returns -EAGAIN with the raw hypervisor status in *deposit_status when the
+ * caller must deposit memory and retry.
+ */
+int hv_call_map_gpa_pages_nodeposit(u64 partition_id, u64 gpa_target,
+				    u64 page_count, u32 flags,
+				    struct page **pages,
+				    bool *mapping_may_exist,
+				    u64 *deposit_status)
+{
+	return hv_do_map_gpa_hcall(partition_id, gpa_target, page_count,
+				   flags, pages, 0, mapping_may_exist,
+				   deposit_status);
 }
 
 /* Ask the hypervisor to map guest mmio space */
-int hv_call_map_mmio_pages(u64 partition_id, u64 gfn, u64 mmio_spa, u64 numpgs)
+int hv_call_map_mmio_pages(u64 partition_id, u64 gfn, u64 mmio_spa,
+			   u64 numpgs, bool *mapping_may_exist)
 {
-	int i;
+	u64 i;
 	u32 flags = HV_MAP_GPA_READABLE | HV_MAP_GPA_WRITABLE |
 		    HV_MAP_GPA_NOT_CACHED;
 
@@ -293,7 +343,7 @@ int hv_call_map_mmio_pages(u64 partition_id, u64 gfn, u64 mmio_spa, u64 numpgs)
 			return -EINVAL;
 
 	return hv_do_map_gpa_hcall(partition_id, gfn, numpgs, flags, NULL,
-				   mmio_spa);
+				   mmio_spa, mapping_may_exist, NULL);
 }
 
 int hv_call_unmap_gpa_pages(u64 partition_id, u64 gfn, u64 page_count_4k,
@@ -302,7 +352,8 @@ int hv_call_unmap_gpa_pages(u64 partition_id, u64 gfn, u64 page_count_4k,
 	struct hv_input_unmap_gpa_pages *input_page;
 	u64 status, page_count = page_count_4k;
 	unsigned long irq_flags, large_shift = 0;
-	int ret = 0, done = 0;
+	u64 done = 0;
+	int ret = 0;
 
 	if (page_count == 0)
 		return -EINVAL;
@@ -316,8 +367,9 @@ int hv_call_unmap_gpa_pages(u64 partition_id, u64 gfn, u64 page_count_4k,
 	}
 
 	while (done < page_count) {
-		ulong completed, remain = page_count - done;
-		int rep_count = min(remain, HV_UMAP_GPA_PAGES);
+		u64 completed, remain = page_count - done;
+		unsigned int rep_count = min_t(u64, remain,
+					       HV_UMAP_GPA_PAGES);
 
 		local_irq_save(irq_flags);
 		input_page = *this_cpu_ptr(hyperv_pcpu_input_arg);
@@ -330,12 +382,21 @@ int hv_call_unmap_gpa_pages(u64 partition_id, u64 gfn, u64 page_count_4k,
 		local_irq_restore(irq_flags);
 
 		completed = hv_repcomp(status);
+		if (completed > rep_count) {
+			ret = -EIO;
+			break;
+		}
 		if (!hv_result_success(status)) {
 			ret = hv_result_to_errno(status);
 			break;
 		}
+		if (!completed) {
+			ret = -EIO;
+			break;
+		}
 
 		done += completed;
+		cond_resched();
 	}
 
 	return ret;
diff --git a/drivers/hv/mshv_root_main.c b/drivers/hv/mshv_root_main.c
index 1a0739aee413..5230f517d8f0 100644
--- a/drivers/hv/mshv_root_main.c
+++ b/drivers/hv/mshv_root_main.c
@@ -907,6 +907,11 @@ mshv_vp_ioctl(struct file *filp, unsigned int ioctl, unsigned long arg)
 	if (mutex_lock_killable(&vp->vp_mutex))
 		return -EINTR;
 
+	if (atomic_read(&vp->vp_partition->teardown_quarantined)) {
+		mutex_unlock(&vp->vp_mutex);
+		return -EIO;
+	}
+
 	switch (ioctl) {
 	case MSHV_RUN_VP:
 		r = mshv_vp_ioctl_run_vp(vp, (void __user *)arg);
@@ -1319,9 +1324,27 @@ static int mshv_prepare_pinned_region(struct mshv_mem_region *region)
 	}
 
 	ret = mshv_region_map(region);
-	if (ret && mshv_partition_encrypted(partition)) {
+	if (ret) {
 		int shrc;
 
+		/*
+		 * A partial map must be removed before host access is
+		 * restored.
+		 */
+		if (region->mapping_may_exist) {
+			int cleanup_ret = mshv_region_unmap(region);
+
+			if (cleanup_ret || region->mapping_may_exist) {
+				pt_err(partition,
+				       "Failed to clean up mapping at GFN %#llx after map failure: %d; retaining region\n",
+				       region->start_gfn, cleanup_ret);
+				return ret;
+			}
+		}
+
+		if (!mshv_partition_encrypted(partition))
+			return ret;
+
 		shrc = mshv_region_share(region);
 		if (!shrc)
 			goto invalidate_region;
@@ -1330,8 +1353,8 @@ static int mshv_prepare_pinned_region(struct mshv_mem_region *region)
 		       "Failed to share memory region (guest_pfn: %llu): %d\n",
 		       region->start_gfn, shrc);
 		/*
-		 * Don't unpin if marking shared failed because pages are no
-		 * longer mapped in the host, ie root, anymore.
+		 * Do not unpin if restoring host access failed because the
+		 * pages are no longer mapped in the host.
 		 */
 		goto err_out;
 	}
@@ -1388,22 +1411,32 @@ mshv_map_user_memory(struct mshv_partition *partition,
 	case MSHV_REGION_TYPE_MEM_PINNED:
 		ret = mshv_prepare_pinned_region(region);
 		break;
-	case MSHV_REGION_TYPE_MEM_MOVABLE:
+	case MSHV_REGION_TYPE_MEM_MOVABLE: {
+		bool mapping_may_exist = false;
+
 		/*
-		 * For movable memory regions, remap with no access to let
-		 * the hypervisor track dirty pages, enabling pre-copy live
-		 * migration.
+		 * Map with no access so the hypervisor can track dirty pages
+		 * for pre-copy live migration. Run the hypercall outside
+		 * mreg_mutex so memory deposits cannot trigger reclaim under
+		 * the notifier lock; the region is unpublished and has no
+		 * backing pages yet.
 		 */
 		ret = hv_call_map_gpa_pages(partition->pt_id,
 					    region->start_gfn,
 					    region->nr_pages,
-					    HV_MAP_GPA_NO_ACCESS, NULL);
+					    HV_MAP_GPA_NO_ACCESS, NULL,
+					    &mapping_may_exist);
+		mutex_lock(&region->mreg_mutex);
+		region->mapping_may_exist = mapping_may_exist;
+		mutex_unlock(&region->mreg_mutex);
 		break;
+	}
 	case MSHV_REGION_TYPE_MMIO:
 		ret = hv_call_map_mmio_pages(partition->pt_id,
 					     region->start_gfn,
 					     mmio_pfn,
-					     region->nr_pages);
+					     region->nr_pages,
+					     &region->mapping_may_exist);
 		break;
 	}
 
@@ -1421,6 +1454,29 @@ mshv_map_user_memory(struct mshv_partition *partition,
 	return 0;
 
 errout:
+	if (region->mreg_type == MSHV_REGION_TYPE_MEM_MOVABLE) {
+		bool mapping_may_exist;
+
+		mutex_lock(&region->mreg_mutex);
+		mapping_may_exist = region->mapping_may_exist;
+		mutex_unlock(&region->mreg_mutex);
+		if (!mapping_may_exist)
+			goto put_region;
+	} else if (!region->mapping_may_exist) {
+		goto put_region;
+	}
+
+	WRITE_ONCE(region->faults_blocked, true);
+	spin_lock(&partition->pt_mem_regions_lock);
+	hlist_add_head(&region->hnode, &partition->pt_mem_regions);
+	spin_unlock(&partition->pt_mem_regions_lock);
+	pt_err(partition,
+	       "Retaining region after uncertain map cleanup at GFN %#llx\n",
+	       region->start_gfn);
+	mshv_quarantine_partition(partition);
+	return ret;
+
+put_region:
 	mshv_region_put(region);
 	return ret;
 }
@@ -1431,33 +1487,65 @@ mshv_unmap_user_memory(struct mshv_partition *partition,
 		       struct mshv_user_mem_region *mem)
 {
 	struct mshv_mem_region *region;
+	bool was_blocked;
+	long ret;
 
 	if (!(mem->flags & BIT(MSHV_SET_MEM_BIT_UNMAP)))
 		return -EINVAL;
 
+	/*
+	 * The list owns one reference. Take a temporary reference and detach
+	 * under the lookup lock before waiting for existing remappers. This
+	 * prevents a zero-ref region from being reinserted on unmap failure.
+	 */
 	spin_lock(&partition->pt_mem_regions_lock);
-
 	region = mshv_partition_region_by_gfn(partition, mem->guest_pfn);
-	if (!region) {
+	if (!region || !mshv_region_get(region)) {
 		spin_unlock(&partition->pt_mem_regions_lock);
 		return -ENOENT;
 	}
 
-	/* Paranoia check */
 	if (region->start_uaddr != mem->userspace_addr ||
 	    region->start_gfn != mem->guest_pfn ||
 	    region->nr_pages != HVPFN_DOWN(mem->size)) {
 		spin_unlock(&partition->pt_mem_regions_lock);
+		mshv_region_put(region);
 		return -EINVAL;
 	}
 
-	hlist_del(&region->hnode);
-
+	was_blocked = READ_ONCE(region->faults_blocked);
+	WRITE_ONCE(region->faults_blocked, true);
+	hlist_del_init(&region->hnode);
 	spin_unlock(&partition->pt_mem_regions_lock);
 
-	mshv_region_put(region);
+	/* Drain admitted faults, then serialize against the notifier remap. */
+	down_write(&region->mreg_fault_lock);
+	mutex_lock(&region->mreg_mutex);
+	ret = mshv_region_unmap(region);
+	if (ret)
+		goto restore_region;
+
+	mutex_unlock(&region->mreg_mutex);
+	up_write(&region->mreg_fault_lock);
+
+	if (region->mreg_type == MSHV_REGION_TYPE_MEM_MOVABLE)
+		mshv_region_movable_fini(region);
 
+	/* Drop the detached list ownership and the temporary reference. */
+	mshv_region_put(region);
+	mshv_region_put(region);
 	return 0;
+
+restore_region:
+	/* Restore lookup visibility before allowing remappers to proceed. */
+	spin_lock(&partition->pt_mem_regions_lock);
+	hlist_add_head(&region->hnode, &partition->pt_mem_regions);
+	WRITE_ONCE(region->faults_blocked, was_blocked);
+	spin_unlock(&partition->pt_mem_regions_lock);
+	mutex_unlock(&region->mreg_mutex);
+	up_write(&region->mreg_fault_lock);
+	mshv_region_put(region);
+	return ret;
 }
 
 static long
@@ -1465,6 +1553,7 @@ mshv_partition_ioctl_set_memory(struct mshv_partition *partition,
 				struct mshv_user_mem_region __user *user_mem)
 {
 	struct mshv_user_mem_region mem;
+	u64 end;
 
 	if (copy_from_user(&mem, user_mem, sizeof(mem)))
 		return -EFAULT;
@@ -1472,6 +1561,8 @@ mshv_partition_ioctl_set_memory(struct mshv_partition *partition,
 	if (!mem.size ||
 	    !PAGE_ALIGNED(mem.size) ||
 	    !PAGE_ALIGNED(mem.userspace_addr) ||
+	    check_add_overflow(mem.guest_pfn, HVPFN_DOWN(mem.size), &end) ||
+	    check_add_overflow(mem.userspace_addr, mem.size, &end) ||
 	    (mem.flags & ~MSHV_SET_MEM_FLAGS_MASK) ||
 	    mshv_field_nonzero(mem, rsvd))
 		return -EINVAL;
@@ -1620,6 +1711,17 @@ mshv_partition_ioctl_set_msi_routing(struct mshv_partition *partition,
 	return ret;
 }
 
+static void mshv_partition_clear_mapped(struct hlist_head *head)
+{
+	struct mshv_mem_region *region;
+
+	hlist_for_each_entry(region, head, hnode) {
+		mutex_lock(&region->mreg_mutex);
+		region->mapping_may_exist = false;
+		mutex_unlock(&region->mreg_mutex);
+	}
+}
+
 static long
 mshv_partition_ioctl_initialize(struct mshv_partition *partition)
 {
@@ -1641,7 +1743,12 @@ mshv_partition_ioctl_initialize(struct mshv_partition *partition)
 	return 0;
 
 finalize_partition:
-	hv_call_finalize_partition(partition->pt_id);
+	if (hv_call_finalize_partition(partition->pt_id)) {
+		partition->pt_initialized = true;
+		mshv_quarantine_partition(partition);
+		return ret;
+	}
+	mshv_partition_clear_mapped(&partition->pt_mem_regions);
 withdraw_mem:
 	hv_call_withdraw_memory(U64_MAX, NUMA_NO_NODE, partition->pt_id);
 
@@ -1705,6 +1812,11 @@ mshv_partition_ioctl(struct file *filp, unsigned int ioctl, unsigned long arg)
 	if (mutex_lock_killable(&partition->pt_mutex))
 		return -EINTR;
 
+	if (atomic_read(&partition->teardown_quarantined)) {
+		ret = -EIO;
+		goto out;
+	}
+
 	switch (ioctl) {
 	case MSHV_INITIALIZE_PARTITION:
 		ret = mshv_partition_ioctl_initialize(partition);
@@ -1738,6 +1850,7 @@ mshv_partition_ioctl(struct file *filp, unsigned int ioctl, unsigned long arg)
 		ret = -ENOTTY;
 	}
 
+out:
 	mutex_unlock(&partition->pt_mutex);
 	return ret;
 }
@@ -1784,37 +1897,37 @@ get_vp_signaled_count(struct mshv_vp *vp, u64 *count)
 	return ret;
 }
 
-static void
-drain_vp_signals(struct mshv_vp *vp)
+static s64 vp_signal_delta(const struct mshv_vp *vp, u64 target)
 {
-	u64 hv_signal_count;
-	u64 vp_signal_count;
+	return (s64)(target - atomic64_read(&vp->run.vp_signaled_count));
+}
 
-	get_vp_signaled_count(vp, &hv_signal_count);
+static int
+drain_vp_signals(struct mshv_vp *vp)
+{
+	u64 target;
+	int ret;
 
-	vp_signal_count = atomic64_read(&vp->run.vp_signaled_count);
+	ret = get_vp_signaled_count(vp, &target);
+	if (ret)
+		return ret;
 
 	/*
-	 * There should be at most 1 outstanding notification, but be extra
-	 * careful anyway.
+	 * Drain through the sampled count using a signed delta so we handle
+	 * wraparound and signals that arrive if dispatch-disable failed.
 	 */
-	while (hv_signal_count != vp_signal_count) {
-		WARN_ON(hv_signal_count - vp_signal_count != 1);
-
-		if (wait_event_interruptible(vp->run.vp_suspend_queue,
-					     vp->run.kicked_by_hv == 1))
-			break;
-		vp->run.kicked_by_hv = 0;
-		vp_signal_count = atomic64_read(&vp->run.vp_signaled_count);
-	}
+	WARN_ON(vp_signal_delta(vp, target) > 1);
+	wait_event(vp->run.vp_suspend_queue, vp_signal_delta(vp, target) <= 0);
 
 	trace_mshv_drain_vp_signals(vp->vp_partition->pt_id, vp->vp_index);
+
+	return 0;
 }
 
 static void drain_all_vps(const struct mshv_partition *partition)
 {
-	int i;
 	struct mshv_vp *vp;
+	int i, err, ret = 0;
 
 	/*
 	 * VPs are reachable from ISR. It is safe to not take the partition
@@ -1825,14 +1938,18 @@ static void drain_all_vps(const struct mshv_partition *partition)
 		vp = partition->pt_vp_array[i];
 		if (!vp)
 			continue;
-		/*
-		 * Disable dispatching of the VP in the hypervisor. After this
-		 * the hypervisor guarantees it won't generate any signals for
-		 * the VP and the hypervisor's VP signal count won't change.
-		 */
-		disable_vp_dispatch(vp);
-		drain_vp_signals(vp);
+
+		err = disable_vp_dispatch(vp);
+		if (err && !ret)
+			ret = err;
+
+		err = drain_vp_signals(vp);
+		if (err && !ret)
+			ret = err;
 	}
+
+	WARN(ret, "mshv: p%llu: VP drain failed, continuing teardown: %d\n",
+	     partition->pt_id, ret);
 }
 
 static void
@@ -1845,10 +1962,60 @@ remove_partition(struct mshv_partition *partition)
 	synchronize_rcu();
 }
 
+void mshv_quarantine_partition(struct mshv_partition *partition)
+{
+	if (atomic_xchg(&partition->teardown_quarantined, 1))
+		return;
+
+	/* Retain both the partition and the cleanup code indefinitely. */
+	__module_get(THIS_MODULE);
+}
+
+static void mshv_partition_fini_movable_regions(struct hlist_head *head)
+{
+	struct mshv_mem_region *region;
+
+	hlist_for_each_entry(region, head, hnode) {
+		if (region->mreg_type == MSHV_REGION_TYPE_MEM_MOVABLE)
+			mshv_region_movable_fini(region);
+	}
+}
+
+static void
+mshv_partition_quarantine_teardown(struct mshv_partition *partition)
+{
+	mshv_partition_fini_movable_regions(&partition->pt_mem_regions);
+	mshv_quarantine_partition(partition);
+}
+
 /*
  * Tear down a partition and remove it from the list.
  * Partition's refcount must be 0
  */
+static int mshv_teardown_finalize_partition(u64 partition_id)
+{
+	int ret = hv_call_finalize_partition(partition_id);
+
+	WARN(ret,
+	     "mshv: p%llu: Failed to finalize partition, retaining resources: %d\n",
+	     partition_id, ret);
+	return ret;
+}
+
+static void mshv_teardown_delete_partition(u64 partition_id)
+{
+	int ret;
+
+	/* Withdraw and free all pages we deposited. */
+	ret = hv_call_withdraw_memory(U64_MAX, NUMA_NO_NODE, partition_id);
+	WARN(ret, "mshv: p%llu: Failed to withdraw partition memory: %d\n",
+	     partition_id, ret);
+
+	ret = hv_call_delete_partition(partition_id);
+	WARN(ret, "mshv: p%llu: Failed to delete partition: %d\n",
+	     partition_id, ret);
+}
+
 static void destroy_partition(struct mshv_partition *partition)
 {
 	struct mshv_vp *vp;
@@ -1864,16 +2031,44 @@ static void destroy_partition(struct mshv_partition *partition)
 
 	trace_mshv_destroy_partition(partition->pt_id);
 
+	/*
+	 * Best-effort unmap every region before finalization. Keep faults
+	 * blocked even if an unmap fails; finalization revokes remaining GPA
+	 * mappings for initialized partitions.
+	 */
+	hlist_for_each_entry(region, &partition->pt_mem_regions, hnode) {
+		int unmap_ret;
+
+		spin_lock(&partition->pt_mem_regions_lock);
+		WRITE_ONCE(region->faults_blocked, true);
+		spin_unlock(&partition->pt_mem_regions_lock);
+
+		down_write(&region->mreg_fault_lock);
+		mutex_lock(&region->mreg_mutex);
+		unmap_ret = mshv_region_unmap(region);
+		mutex_unlock(&region->mreg_mutex);
+		up_write(&region->mreg_fault_lock);
+
+		if (unmap_ret)
+			pt_err(partition,
+			       "Failed to unmap region at GFN %#llx: %d\n",
+			       region->start_gfn, unmap_ret);
+		else if (region->mreg_type == MSHV_REGION_TYPE_MEM_MOVABLE)
+			mshv_region_movable_fini(region);
+	}
+
 	if (partition->pt_initialized) {
 		/*
-		 * We only need to drain signals for root scheduler. This should be
-		 * done before removing the partition from the partition list.
+		 * Drain signals for the root scheduler before removing the
+		 * partition from the hash table.
 		 */
 		if (hv_scheduler_type == HV_SCHEDULER_TYPE_ROOT)
 			drain_all_vps(partition);
 
-		/* Remove vps */
+		/* Unmap VP pages before finalizing; free VPs after RCU sync. */
 		for (i = 0; i < MSHV_MAX_VPS; ++i) {
+			struct page *page;
+
 			vp = partition->pt_vp_array[i];
 			if (!vp)
 				continue;
@@ -1883,56 +2078,88 @@ static void destroy_partition(struct mshv_partition *partition)
 					    vp->vp_stats_pages);
 
 			if (vp->vp_register_page) {
-				(void)hv_unmap_vp_state_page(partition->pt_id,
-							     vp->vp_index,
-							     HV_VP_STATE_PAGE_REGISTERS,
-							     virt_to_page(vp->vp_register_page),
-							     input_vtl_zero);
-				vp->vp_register_page = NULL;
+				u64 pt_id = partition->pt_id;
+				u32 type = HV_VP_STATE_PAGE_REGISTERS;
+
+				page = virt_to_page(vp->vp_register_page);
+				if (!hv_unmap_vp_state_page(pt_id, vp->vp_index,
+							    type, page,
+							    input_vtl_zero))
+					vp->vp_register_page = NULL;
 			}
 
-			(void)hv_unmap_vp_state_page(partition->pt_id,
-						     vp->vp_index,
-						     HV_VP_STATE_PAGE_INTERCEPT_MESSAGE,
-						     virt_to_page(vp->vp_intercept_msg_page),
-						     input_vtl_zero);
-			vp->vp_intercept_msg_page = NULL;
+			if (vp->vp_intercept_msg_page) {
+				u64 pt_id = partition->pt_id;
+				u32 type = HV_VP_STATE_PAGE_INTERCEPT_MESSAGE;
 
-			if (vp->vp_ghcb_page) {
-				(void)hv_unmap_vp_state_page(partition->pt_id,
-							     vp->vp_index,
-							     HV_VP_STATE_PAGE_GHCB,
-							     virt_to_page(vp->vp_ghcb_page),
-							     input_vtl_normal);
-				vp->vp_ghcb_page = NULL;
+				page = virt_to_page(vp->vp_intercept_msg_page);
+				if (!hv_unmap_vp_state_page(pt_id, vp->vp_index,
+							    type, page,
+							    input_vtl_zero))
+					vp->vp_intercept_msg_page = NULL;
 			}
 
-			kfree(vp);
-
-			partition->pt_vp_array[i] = NULL;
+			if (vp->vp_ghcb_page) {
+				u64 pt_id = partition->pt_id;
+				u32 type = HV_VP_STATE_PAGE_GHCB;
+
+				page = virt_to_page(vp->vp_ghcb_page);
+				if (!hv_unmap_vp_state_page(pt_id, vp->vp_index,
+							    type, page,
+							    input_vtl_normal))
+					vp->vp_ghcb_page = NULL;
+			}
 		}
 
 		mshv_debugfs_partition_remove(partition);
 
-		/* Deallocates and unmaps everything including vcpus, GPA mappings etc */
-		hv_call_finalize_partition(partition->pt_id);
+		/* Deallocates and unmaps everything including vCPUs and GPAs */
+		if (mshv_teardown_finalize_partition(partition->pt_id)) {
+			mshv_partition_quarantine_teardown(partition);
+			return;
+		}
 
 		partition->pt_initialized = false;
+		mshv_partition_clear_mapped(&partition->pt_mem_regions);
+	}
+
+	hlist_for_each_entry(region, &partition->pt_mem_regions, hnode) {
+		bool mapping_may_exist;
+
+		mutex_lock(&region->mreg_mutex);
+		mapping_may_exist = region->mapping_may_exist;
+		mutex_unlock(&region->mreg_mutex);
+
+		if (mapping_may_exist) {
+			pt_err(partition,
+			       "Region at GFN %#llx still mapped; retaining partition\n",
+			       region->start_gfn);
+			mshv_partition_quarantine_teardown(partition);
+			return;
+		}
+
+		if (region->mreg_type == MSHV_REGION_TYPE_MEM_MOVABLE)
+			mshv_region_movable_fini(region);
 	}
 
 	remove_partition(partition);
 
+	for (i = 0; i < MSHV_MAX_VPS; ++i) {
+		kfree(partition->pt_vp_array[i]);
+		partition->pt_vp_array[i] = NULL;
+	}
+
 	hlist_for_each_entry_safe(region, n, &partition->pt_mem_regions,
 				  hnode) {
-		hlist_del(&region->hnode);
+		hlist_del_init(&region->hnode);
 		mshv_region_put(region);
 	}
 
-	/* Withdraw and free all pages we deposited */
-	hv_call_withdraw_memory(U64_MAX, NUMA_NO_NODE, partition->pt_id);
-	hv_call_delete_partition(partition->pt_id);
+	mshv_teardown_delete_partition(partition->pt_id);
 
 	mshv_free_routing_table(partition);
+	if (atomic_read(&partition->teardown_quarantined))
+		module_put(THIS_MODULE);
 	kfree(partition);
 }
 
-- 
2.43.0

