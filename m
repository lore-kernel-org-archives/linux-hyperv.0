Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798452849;
	b=wKaQKVyv61KZQ/4kmaSjPyay5quRapTi4Ef32fU22pzkM6BeqZAeI1BSlfPQXn7ykKhg
	 xODOfyIqwZD2TpV/qbgJp5UOlIQGYkfviSStt4z9ZqBxr4C2oi2WWeg+S82uZEobCOXpi
	 8oM9fA8P1kdhXYDRF9cAE4IwVDsXgoywyoYBaEwBhNglfZw8iGoX7DE4o4EHGg/PIoeDr
	 a6vkvxPCB1I7PSSjMnwgYSLqhM3pWjtgA/R4aKiQ5o2Ay8Z0cdmX3RGDKr/mQxFRRu8PO
	 9laXRVHgMFM2n4pH+PQJZmQsxEDxXoj58iHLpJuWiTlC6d/PVevjcoEgcj1nAQnALcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798452849;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=oQNJJUYAJ2LjSEB+t4RpYRr+7u0QPfr6aQbl5srJDyc=;
	b=S6W5sifXwd53BtU0BnXWo9TrxVvhExlEMYcsRSdGHXl9yCMklUXi75RHLfb6axSpSc2q
	 rV2uJdUgcmi0SFF2FNs5uTRWzTBh7K/Uys+4LalVAcOp5hsUE1voqeB26dzkIyjAlBOq7
	 WvJ8axRxCepxZzib8TYMoelc18hu6lTmoekpoCVsPqvTiMjg2hDBASjxzvqUUqQS8Pt4m
	 XXDVcviShOQGspgvrbZLSlm1duTZHz6/mua55Fpg3L/ZkF6KlBonfVzfDSwkIa8Jmwivx
	 k/eSDR5WV2Q8pVcj3/5ZdFxBQtpi9ttqoIUb9KntcC5uw/pgm2sc3raXrbsYgD311ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=RZSpdsBL;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 56922606A683;
	Mon, 28 Dec 2026 10:14:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56922606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=RZSpdsBL
Received: from weh-cvm-dev-vm.y50bckvjo0hefgfnzfztsfttff.phxx.internal.cloudapp.net (unknown [20.169.55.37])
	by linux.microsoft.com (Postfix) with ESMTPSA id E371B20B719D;
	Mon, 28 Dec 2026 02:13:58 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com E371B20B719D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1798452839;
	bh=oQNJJUYAJ2LjSEB+t4RpYRr+7u0QPfr6aQbl5srJDyc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=RZSpdsBLOZFQRKJIWWET8VcZ6qBzZul+f/BHTCS4/c7b/6I0lveByDSpGVrQZtHt2
	 46xGPSdf4NbrocPDGdbypzScXq7RrAHR3MkJLbzTJ2UUXE9TNDDcu+7s6eOtBzAwtt
	 SAmjC8UHqrKXVn6esU7uPqdcEzNybSVKrBvxqX4E=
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
Subject: [PATCH v9 08/13] mshv: track per-page host access for encrypted regions
Date: Mon, 28 Dec 2026 10:13:30 +0000
Message-ID: <20261228101345.4087506-9-weh@linux.microsoft.com>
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

Track host READ/WRITE permissions and shared/exclusive ownership for every
pinned 4K page of an encrypted partition using four compact per-region
bitmaps rooted at host_access_read. The initial baseline is host RW/shared;
completed setup releases become host-none/exclusive. Maintain an uncertain
state and a nonbaseline page count so teardown and reclaim restore only
known changed pages and unpin a region only once every page is known
baseline.

Harden hv_call_modify_spa_host_access() and add mshv_modify_host_access()
to keep the ACQUIRE/RELEASE opcode independent from ownership flags,
preserve caller flags, supply the child partition ID only for
MAKE_EXCLUSIVE (and zero for ACQUIRE+MAKE_SHARED or permission-only calls),
validate rep completion counts before converting 2M reps to 4K page counts,
and report only the trusted completed prefix alongside an uncertainty flag.

Audit pinned backing PFNs for duplicates across active regions before
releasing host access in mshv_prepare_pinned_region(), add
mshv_region_reclaim() to restore nonbaseline pages back to host RW/shared
on reclaim, and periodically reschedule long user-controlled region loops.

Hyper-V transfers root-to-child SPA/SLAT ownership directly; this
intentionally does not alter the root direct map, memory encryption
attributes, or GPA shared-bit encoding.

Signed-off-by: Wei Liu <wei.liu@kernel.org>
Signed-off-by: Wei Hu <weh@linux.microsoft.com>
---
 drivers/hv/mshv_regions.c      | 378 ++++++++++++++++++++++++++++++---
 drivers/hv/mshv_root.h         |  63 +++++-
 drivers/hv/mshv_root_hv_call.c | 125 +++++++++--
 drivers/hv/mshv_root_main.c    | 111 ++++++----
 4 files changed, 585 insertions(+), 92 deletions(-)

diff --git a/drivers/hv/mshv_regions.c b/drivers/hv/mshv_regions.c
index ad3eec03767d..021c342284cf 100644
--- a/drivers/hv/mshv_regions.c
+++ b/drivers/hv/mshv_regions.c
@@ -7,11 +7,13 @@
  * Authors: Microsoft Linux virtualization team
  */
 
+#include <linux/bitmap.h>
 #include <linux/hmm.h>
 #include <linux/hyperv.h>
 #include <linux/kref.h>
 #include <linux/mm.h>
 #include <linux/vmalloc.h>
+#include <linux/xarray.h>
 
 #include <asm/mshyperv.h>
 
@@ -100,6 +102,7 @@ static long mshv_region_chunk_count(struct mshv_mem_region *region,
 		if (stride != mshv_chunk_stride(&pages[count], gfn + count,
 						page_count - count))
 			break;
+		mshv_user_loop_cond_resched(count);
 	}
 
 	*huge_page = stride > 1;
@@ -189,6 +192,7 @@ static int mshv_region_process_range(struct mshv_mem_region *region,
 		if (!region->mreg_pages[page_offset]) {
 			page_offset++;
 			page_count--;
+			mshv_user_loop_cond_resched(page_count);
 			continue;
 		}
 
@@ -201,6 +205,7 @@ static int mshv_region_process_range(struct mshv_mem_region *region,
 
 		page_offset += ret;
 		page_count -= ret;
+		cond_resched();
 	}
 
 	return 0;
@@ -231,51 +236,353 @@ struct mshv_mem_region *mshv_region_create(u64 guest_pfn, u64 nr_pages,
 	return region;
 }
 
-static int mshv_region_chunk_share(struct mshv_mem_region *region,
-				   u32 flags,
-				   u64 page_offset, u64 page_count,
-				   bool huge_page)
+int mshv_region_host_access_init(struct mshv_mem_region *region)
+{
+	unsigned int nr_pages;
+	unsigned int longs;
+	size_t bytes;
+
+	if (region->nr_pages > UINT_MAX)
+		return -E2BIG;
+
+	nr_pages = region->nr_pages;
+	longs = BITS_TO_LONGS(nr_pages);
+	bytes = array_size(longs, sizeof(unsigned long));
+	region->host_access_read = kvcalloc(4, bytes, GFP_KERNEL);
+	if (!region->host_access_read)
+		return -ENOMEM;
+
+	region->host_access_write = region->host_access_read + longs;
+	region->host_access_exclusive = region->host_access_write + longs;
+	region->host_access_uncertain =
+		region->host_access_exclusive + longs;
+	bitmap_fill(region->host_access_read, nr_pages);
+	bitmap_fill(region->host_access_write, nr_pages);
+	return 0;
+}
+
+static int mshv_check_dup_pfns_list(struct hlist_head *head,
+				    struct xarray *pfns)
+{
+	struct mshv_mem_region *existing;
+	u64 i;
+
+	hlist_for_each_entry(existing, head, hnode) {
+		if (existing->mreg_type != MSHV_REGION_TYPE_MEM_PINNED)
+			continue;
+		for (i = 0; i < existing->nr_pages; i++) {
+			mshv_user_loop_cond_resched(i + 1);
+			if (!existing->mreg_pages[i])
+				continue;
+			if (xa_load(pfns, page_to_pfn(existing->mreg_pages[i])))
+				return -EEXIST;
+		}
+	}
+
+	return 0;
+}
+
+int mshv_region_check_duplicate_pfns(struct mshv_mem_region *region)
+{
+	struct mshv_partition *partition = region->partition;
+	DEFINE_XARRAY(pfns);
+	u64 i;
+	int ret = 0;
+
+	lockdep_assert_held(&partition->pt_mutex);
+
+	/* Index new PFNs temporarily to reject aliased pages. */
+	for (i = 0; i < region->nr_pages; i++) {
+		ret = xa_insert(&pfns, page_to_pfn(region->mreg_pages[i]),
+				region, GFP_KERNEL);
+		if (ret) {
+			if (ret == -EBUSY)
+				ret = -EEXIST;
+			goto out;
+		}
+		mshv_user_loop_cond_resched(i + 1);
+	}
+
+	ret = mshv_check_dup_pfns_list(&partition->pt_mem_regions, &pfns);
+
+out:
+	xa_destroy(&pfns);
+	return ret;
+}
+
+static bool mshv_host_access_state_is_baseline(u8 state)
+{
+	return state == MSHV_HOST_ACCESS_BASELINE;
+}
+
+u8 mshv_region_host_access_get(const struct mshv_mem_region *region, u64 index)
+{
+	u8 state = 0;
+
+	if (WARN_ON_ONCE(!region->host_access_read ||
+			 index >= region->nr_pages))
+		return MSHV_HOST_ACCESS_UNCERTAIN;
+
+	if (test_bit(index, region->host_access_read))
+		state |= MSHV_HOST_ACCESS_READ;
+	if (test_bit(index, region->host_access_write))
+		state |= MSHV_HOST_ACCESS_WRITE;
+	if (test_bit(index, region->host_access_exclusive))
+		state |= MSHV_HOST_ACCESS_EXCLUSIVE;
+	if (test_bit(index, region->host_access_uncertain))
+		state |= MSHV_HOST_ACCESS_UNCERTAIN;
+	return state;
+}
+
+static void mshv_region_host_access_set(struct mshv_mem_region *region,
+					u64 index, u8 state)
+{
+	u8 old = mshv_region_host_access_get(region, index);
+
+	if (mshv_host_access_state_is_baseline(old) &&
+	    !mshv_host_access_state_is_baseline(state))
+		region->host_nonbaseline_pages++;
+	else if (!mshv_host_access_state_is_baseline(old) &&
+		 mshv_host_access_state_is_baseline(state))
+		region->host_nonbaseline_pages--;
+
+	assign_bit(index, region->host_access_read,
+		   state & MSHV_HOST_ACCESS_READ);
+	assign_bit(index, region->host_access_write,
+		   state & MSHV_HOST_ACCESS_WRITE);
+	assign_bit(index, region->host_access_exclusive,
+		   state & MSHV_HOST_ACCESS_EXCLUSIVE);
+	assign_bit(index, region->host_access_uncertain,
+		   state & MSHV_HOST_ACCESS_UNCERTAIN);
+}
+
+static void
+mshv_region_host_access_mark_uncertain(struct mshv_mem_region *region,
+				       u64 index, u64 count)
+{
+	u64 i;
+
+	for (i = 0; i < count; i++) {
+		u8 state = mshv_region_host_access_get(region, index + i);
+
+		mshv_region_host_access_set(region, index + i,
+					    state | MSHV_HOST_ACCESS_UNCERTAIN);
+		mshv_user_loop_cond_resched(i + 1);
+	}
+}
+
+static int
+mshv_host_access_normalize_result(struct mshv_host_access_result *result,
+				  u64 count)
+{
+	if (result->completed > count) {
+		result->completed = 0;
+		result->uncertain = true;
+		result->error = -EPROTO;
+	} else if (result->error && result->completed >= count) {
+		result->completed = 0;
+		result->uncertain = true;
+		result->error = -EPROTO;
+	} else if (!result->error && result->completed != count) {
+		result->uncertain = true;
+		result->error = -EPROTO;
+	}
+
+	return result->error;
+}
+
+static u8 mshv_make_host_access_state(u8 old_state, u32 host_access, u32 flags)
+{
+	/* Permissions are replaced; only explicit flags change ownership. */
+	u8 state = old_state & (MSHV_HOST_ACCESS_EXCLUSIVE |
+			      MSHV_HOST_ACCESS_UNCERTAIN);
+
+	if (host_access & HV_MAP_GPA_READABLE)
+		state |= MSHV_HOST_ACCESS_READ;
+	if (host_access & HV_MAP_GPA_WRITABLE)
+		state |= MSHV_HOST_ACCESS_WRITE;
+
+	if (flags & HV_MODIFY_SPA_PAGE_HOST_ACCESS_MAKE_EXCLUSIVE) {
+		state |= MSHV_HOST_ACCESS_EXCLUSIVE;
+		state &= ~MSHV_HOST_ACCESS_UNCERTAIN;
+	} else if (flags & HV_MODIFY_SPA_PAGE_HOST_ACCESS_MAKE_SHARED) {
+		state &= ~(MSHV_HOST_ACCESS_EXCLUSIVE |
+			   MSHV_HOST_ACCESS_UNCERTAIN);
+	}
+
+	return state;
+}
+
+static int
+mshv_apply_region_host_access(struct mshv_mem_region *region, u64 index,
+			      u64 count, u32 host_access, u32 flags,
+			      struct mshv_host_access_result *result)
+{
+	u64 i;
+
+	mshv_host_access_normalize_result(result, count);
+	for (i = 0; i < result->completed; i++) {
+		u8 old_state = mshv_region_host_access_get(region, index + i);
+		u8 state = mshv_make_host_access_state(old_state, host_access,
+						       flags);
+
+		mshv_region_host_access_set(region, index + i, state);
+		mshv_user_loop_cond_resched(i + 1);
+	}
+	if (result->uncertain) {
+		u64 remaining = count - result->completed;
+		u64 uncertain_index = index + result->completed;
+
+		mshv_region_host_access_mark_uncertain(region, uncertain_index,
+						       remaining);
+	}
+
+	return result->error;
+}
+
+static u8 mshv_host_access_page_state(const struct mshv_host_access_page *page)
+{
+	return mshv_region_host_access_get(page->region, page->index);
+}
+
+static void mshv_host_access_page_set(struct mshv_host_access_page *page,
+				      u8 state)
+{
+	mshv_region_host_access_set(page->region, page->index, state);
+}
+
+int
+mshv_apply_host_access(struct mshv_host_access_page *host_pages,
+		       u64 count, u32 host_access, u32 flags,
+		       struct mshv_host_access_result *result)
+{
+	u64 i;
+
+	mshv_host_access_normalize_result(result, count);
+	for (i = 0; i < result->completed; i++) {
+		struct mshv_host_access_page *host_page = &host_pages[i];
+		u8 old_state = mshv_host_access_page_state(host_page);
+		u8 state = mshv_make_host_access_state(old_state, host_access,
+						       flags);
+
+		mshv_host_access_page_set(host_page, state);
+		mshv_user_loop_cond_resched(i + 1);
+	}
+	if (result->uncertain) {
+		for (i = result->completed; i < count; i++) {
+			struct mshv_host_access_page *host_page =
+				&host_pages[i];
+			u8 old = mshv_host_access_page_state(host_page);
+
+			mshv_host_access_page_set(host_page,
+						  old |
+						  MSHV_HOST_ACCESS_UNCERTAIN);
+			mshv_user_loop_cond_resched(i + 1);
+		}
+	}
+
+	return result->error;
+}
+
+bool mshv_region_host_access_is_baseline(const struct mshv_mem_region *region)
+{
+	return !region->host_access_read || !region->host_nonbaseline_pages;
+}
+
+bool mshv_region_host_access_uncertain(const struct mshv_mem_region *region)
+{
+	return region->host_access_uncertain &&
+	       !bitmap_empty(region->host_access_uncertain, region->nr_pages);
+}
+
+static int
+mshv_region_modify_host_access(struct mshv_mem_region *region, u32 flags,
+			       u64 page_offset, u64 page_count, bool huge_page,
+			       u32 host_access, bool acquire)
 {
+	struct mshv_host_access_result result;
+
 	if (huge_page)
 		flags |= HV_MODIFY_SPA_PAGE_HOST_ACCESS_LARGE_PAGE;
 
-	return hv_call_modify_spa_host_access(region->partition->pt_id,
-					      region->mreg_pages + page_offset,
-					      page_count,
+	mshv_modify_host_access(region->partition->pt_id,
+				region->mreg_pages + page_offset, page_count,
+				host_access, flags, acquire, &result);
+
+	/* result.completed is always in 4K pages, including for 2M entries. */
+	return mshv_apply_region_host_access(region, page_offset, page_count,
+					     host_access, flags, &result);
+}
+
+static int mshv_region_chunk_share(struct mshv_mem_region *region,
+				   u32 flags, u64 page_offset,
+				   u64 page_count, bool huge_page)
+{
+	return mshv_region_modify_host_access(region, flags, page_offset,
+					      page_count, huge_page,
 					      HV_MAP_GPA_READABLE |
-					      HV_MAP_GPA_WRITABLE,
-					      flags, true);
+					      HV_MAP_GPA_WRITABLE, true);
 }
 
 int mshv_region_share(struct mshv_mem_region *region)
 {
-	u32 flags = HV_MODIFY_SPA_PAGE_HOST_ACCESS_MAKE_SHARED;
+	u64 offset = 0;
+	int state_error = 0;
+	int ret;
+
+	while (offset < region->nr_pages) {
+		u64 count;
+		u32 flags;
+		u8 state = mshv_region_host_access_get(region, offset);
+
+		if (state & MSHV_HOST_ACCESS_UNCERTAIN) {
+			state_error = -EUCLEAN;
+			offset++;
+			mshv_user_loop_cond_resched(offset);
+			continue;
+		}
+		if (mshv_host_access_state_is_baseline(state)) {
+			offset++;
+			mshv_user_loop_cond_resched(offset);
+			continue;
+		}
+
+		flags = state & MSHV_HOST_ACCESS_EXCLUSIVE ?
+			HV_MODIFY_SPA_PAGE_HOST_ACCESS_MAKE_SHARED : 0;
+		/*
+		 * One call may cover only pages with identical restore state.
+		 */
+		for (count = 1; offset + count < region->nr_pages; count++) {
+			u8 next = mshv_region_host_access_get(region,
+							      offset + count);
 
-	return mshv_region_process_range(region, flags,
-					 0, region->nr_pages,
-					 mshv_region_chunk_share);
+			if (next != state)
+				break;
+			mshv_user_loop_cond_resched(count);
+		}
+
+		ret = mshv_region_process_range(region, flags, offset, count,
+						mshv_region_chunk_share);
+		if (ret)
+			return ret;
+		offset += count;
+	}
+	return state_error;
 }
 
 static int mshv_region_chunk_unshare(struct mshv_mem_region *region,
-				     u32 flags,
-				     u64 page_offset, u64 page_count,
-				     bool huge_page)
+				     u32 flags, u64 page_offset,
+				     u64 page_count, bool huge_page)
 {
-	if (huge_page)
-		flags |= HV_MODIFY_SPA_PAGE_HOST_ACCESS_LARGE_PAGE;
-
-	return hv_call_modify_spa_host_access(region->partition->pt_id,
-					      region->mreg_pages + page_offset,
-					      page_count, 0,
-					      flags, false);
+	return mshv_region_modify_host_access(region, flags, page_offset,
+					      page_count, huge_page, 0, false);
 }
 
 int mshv_region_unshare(struct mshv_mem_region *region)
 {
 	u32 flags = HV_MODIFY_SPA_PAGE_HOST_ACCESS_MAKE_EXCLUSIVE;
 
-	return mshv_region_process_range(region, flags,
-					 0, region->nr_pages,
+	return mshv_region_process_range(region, flags, 0, region->nr_pages,
 					 mshv_region_chunk_unshare);
 }
 
@@ -511,18 +818,37 @@ int mshv_region_unmap(struct mshv_mem_region *region)
 	return ret;
 }
 
+int mshv_region_reclaim(struct mshv_mem_region *region)
+{
+	int ret;
+
+	if (region->partition->pt_initialized || region->mapping_may_exist)
+		return -EBUSY;
+
+	if (!mshv_region_host_access_is_baseline(region)) {
+		ret = mshv_region_share(region);
+		if (ret || !mshv_region_host_access_is_baseline(region))
+			return ret ?: -EUCLEAN;
+	}
+
+	mshv_region_invalidate(region);
+	return 0;
+}
+
 static void mshv_region_destroy(struct kref *ref)
 {
 	struct mshv_mem_region *region =
 		container_of(ref, struct mshv_mem_region, mreg_refcount);
 
 	/* Callers must retain the list reference until cleanup is certain. */
-	if (WARN_ON_ONCE(region->mapping_may_exist))
+	if (WARN_ON_ONCE(region->mapping_may_exist ||
+			 !mshv_region_host_access_is_baseline(region)))
 		return;
 
 	if (region->mreg_type == MSHV_REGION_TYPE_MEM_MOVABLE)
 		mshv_region_movable_fini(region);
 
+	kvfree(region->host_access_read);
 	mshv_region_invalidate(region);
 	vfree(region);
 }
diff --git a/drivers/hv/mshv_root.h b/drivers/hv/mshv_root.h
index e876b9c67dd4..a42260893835 100644
--- a/drivers/hv/mshv_root.h
+++ b/drivers/hv/mshv_root.h
@@ -91,6 +91,15 @@ struct mshv_mem_region {
 	u32 hv_map_flags;
 	/* True until a checked hypervisor unmap has completed. */
 	bool mapping_may_exist;
+	/*
+	 * SNP host access is tracked per 4K page. The four bitmaps are one
+	 * contiguous allocation rooted at host_access_read.
+	 */
+	unsigned long *host_access_read;
+	unsigned long *host_access_write;
+	unsigned long *host_access_exclusive;
+	unsigned long *host_access_uncertain;
+	u64 host_nonbaseline_pages;
 	struct mshv_partition *partition;
 	enum mshv_region_type mreg_type;
 	struct mmu_interval_notifier mreg_mni;
@@ -101,6 +110,36 @@ struct mshv_mem_region {
 	struct page *mreg_pages[];
 };
 
+enum mshv_host_access_state {
+	MSHV_HOST_ACCESS_READ = BIT(0),
+	MSHV_HOST_ACCESS_WRITE = BIT(1),
+	MSHV_HOST_ACCESS_EXCLUSIVE = BIT(2),
+	MSHV_HOST_ACCESS_UNCERTAIN = BIT(3),
+};
+
+#define MSHV_HOST_ACCESS_BASELINE \
+	(MSHV_HOST_ACCESS_READ | MSHV_HOST_ACCESS_WRITE)
+
+#define MSHV_USER_LOOP_RESCHED_INTERVAL	1024
+
+static inline void mshv_user_loop_cond_resched(u64 completed)
+{
+	if (IS_ALIGNED(completed, MSHV_USER_LOOP_RESCHED_INTERVAL))
+		cond_resched();
+}
+
+struct mshv_host_access_page {
+	struct page *page;
+	struct mshv_mem_region *region;
+	u64 index;
+};
+
+struct mshv_host_access_result {
+	u64 completed;
+	int error;
+	bool uncertain;
+};
+
 struct mshv_irq_ack_notifier {
 	struct hlist_node link;
 	unsigned int irq_ack_gsi;
@@ -164,6 +203,12 @@ do { \
 #define pt_crit(p, fmt, ...)	pt_devprintk(crit, p, fmt, ##__VA_ARGS__)
 #define pt_alert(p, fmt, ...)	pt_devprintk(alert, p, fmt, ##__VA_ARGS__)
 #define pt_err(p, fmt, ...)	pt_devprintk(err, p, fmt, ##__VA_ARGS__)
+#define pt_err_ratelimited(p, fmt, ...) \
+do { \
+	const struct mshv_partition *__pt = (p); \
+	dev_err_ratelimited(__pt->pt_module_dev, pt_fmt(fmt), __pt->pt_id, \
+			    ##__VA_ARGS__); \
+} while (0)
 #define pt_warn(p, fmt, ...)	pt_devprintk(warn, p, fmt, ##__VA_ARGS__)
 #define pt_notice(p, fmt, ...)	pt_devprintk(notice, p, fmt, ##__VA_ARGS__)
 #define pt_info(p, fmt, ...)	pt_devprintk(info, p, fmt, ##__VA_ARGS__)
@@ -345,8 +390,13 @@ int hv_unmap_stats_page(enum hv_stats_object_type type,
 			struct hv_stats_page *page_addr,
 			const union hv_stats_object_identity *identity);
 int hv_call_modify_spa_host_access(u64 partition_id, struct page **pages,
-				   u64 page_struct_count, u32 host_access,
-				   u32 flags, u8 acquire);
+				   u64 page_struct_count, u64 *completed_pages,
+				   bool *completion_uncertain,
+				   u32 host_access, u32 flags, bool acquire);
+void mshv_modify_host_access(u64 partition_id, struct page **pages,
+			     u64 page_count, u32 host_access, u32 flags,
+			     bool acquire,
+			     struct mshv_host_access_result *result);
 int hv_call_get_partition_property_ex(u64 partition_id, u64 property_code, u64 arg,
 				      void *property_value, size_t property_value_sz);
 int hv_call_get_system_property(u32 property_id, u64 arg, u64 *value);
@@ -384,10 +434,19 @@ extern u8 * __percpu *hv_synic_eventring_tail;
 
 struct mshv_mem_region *mshv_region_create(u64 guest_pfn, u64 nr_pages,
 					   u64 uaddr, u32 flags);
+int mshv_region_host_access_init(struct mshv_mem_region *region);
+int mshv_region_check_duplicate_pfns(struct mshv_mem_region *region);
+u8 mshv_region_host_access_get(const struct mshv_mem_region *region, u64 index);
+int mshv_apply_host_access(struct mshv_host_access_page *host_pages,
+			   u64 count, u32 host_access, u32 flags,
+			   struct mshv_host_access_result *result);
+bool mshv_region_host_access_is_baseline(const struct mshv_mem_region *region);
+bool mshv_region_host_access_uncertain(const struct mshv_mem_region *region);
 int mshv_region_share(struct mshv_mem_region *region);
 int mshv_region_unshare(struct mshv_mem_region *region);
 int mshv_region_map(struct mshv_mem_region *region);
 int mshv_region_unmap(struct mshv_mem_region *region);
+int mshv_region_reclaim(struct mshv_mem_region *region);
 void mshv_region_invalidate(struct mshv_mem_region *region);
 int mshv_region_pin(struct mshv_mem_region *region);
 void mshv_region_put(struct mshv_mem_region *region);
diff --git a/drivers/hv/mshv_root_hv_call.c b/drivers/hv/mshv_root_hv_call.c
index 2f7beacc52b6..45a26851654b 100644
--- a/drivers/hv/mshv_root_hv_call.c
+++ b/drivers/hv/mshv_root_hv_call.c
@@ -1253,20 +1253,74 @@ int hv_call_issue_psp_guest_request(u64 partition_id, u64 req_pfn,
 }
 #endif
 
+#define MSHV_HOST_ACCESS_MASK \
+	(HV_MAP_GPA_READABLE | HV_MAP_GPA_WRITABLE)
+#define MSHV_MODIFY_SPA_HOST_ACCESS_FLAGS_MASK \
+	(HV_MODIFY_SPA_PAGE_HOST_ACCESS_MAKE_EXCLUSIVE | \
+	 HV_MODIFY_SPA_PAGE_HOST_ACCESS_MAKE_SHARED | \
+	 HV_MODIFY_SPA_PAGE_HOST_ACCESS_LARGE_PAGE)
+
+static int mshv_validate_host_access_flags(u32 host_access, u32 flags,
+					   bool acquire)
+{
+	if (host_access & ~MSHV_HOST_ACCESS_MASK)
+		return -EINVAL;
+	if ((host_access & HV_MAP_GPA_WRITABLE) &&
+	    !(host_access & HV_MAP_GPA_READABLE))
+		return -EINVAL;
+	if (flags & ~MSHV_MODIFY_SPA_HOST_ACCESS_FLAGS_MASK)
+		return -EINVAL;
+	if ((flags & HV_MODIFY_SPA_PAGE_HOST_ACCESS_MAKE_EXCLUSIVE) &&
+	    (flags & HV_MODIFY_SPA_PAGE_HOST_ACCESS_MAKE_SHARED))
+		return -EINVAL;
+	if ((flags & HV_MODIFY_SPA_PAGE_HOST_ACCESS_MAKE_EXCLUSIVE) &&
+	    (acquire || host_access))
+		return -EINVAL;
+	if (!acquire && (flags & HV_MODIFY_SPA_PAGE_HOST_ACCESS_MAKE_SHARED))
+		return -EINVAL;
+	if (acquire && !host_access)
+		return -EINVAL;
+	if (!acquire && host_access == MSHV_HOST_ACCESS_MASK)
+		return -EINVAL;
+	return 0;
+}
+
+static u64 mshv_host_access_partition_id(u64 partition_id, u32 flags)
+{
+	return flags & HV_MODIFY_SPA_PAGE_HOST_ACCESS_MAKE_EXCLUSIVE ?
+		partition_id : 0;
+}
+
+static int mshv_repcomp_to_page_count(u64 repcomp, u64 rep_count,
+				      unsigned int page_shift,
+				      u64 *completed_pages)
+{
+	if (repcomp > rep_count)
+		return -EPROTO;
+	if (check_shl_overflow(repcomp, page_shift, completed_pages))
+		return -EOVERFLOW;
+	return 0;
+}
+
 int hv_call_modify_spa_host_access(u64 partition_id, struct page **pages,
-				   u64 page_struct_count, u32 host_access,
-				   u32 flags, u8 acquire)
+				   u64 page_struct_count, u64 *completed_pages,
+				   bool *completion_uncertain,
+				   u32 host_access, u32 flags, bool acquire)
 {
 	struct hv_input_modify_sparse_spa_page_host_access *input_page;
 	u64 status;
-	int done = 0;
+	u64 done = 0;
+	u64 completed_4k;
 	unsigned long irq_flags, large_shift = 0;
+	int ret;
 	u64 page_count = page_struct_count;
 	u16 code = acquire ? HVCALL_ACQUIRE_SPARSE_SPA_PAGE_HOST_ACCESS :
 			     HVCALL_RELEASE_SPARSE_SPA_PAGE_HOST_ACCESS;
 
-	if (page_count == 0)
+	if (!page_count || !completed_pages || !completion_uncertain)
 		return -EINVAL;
+	*completed_pages = 0;
+	*completion_uncertain = false;
 
 	if (flags & HV_MODIFY_SPA_PAGE_HOST_ACCESS_LARGE_PAGE) {
 		if (!HV_PAGE_COUNT_2M_ALIGNED(page_count))
@@ -1275,31 +1329,32 @@ int hv_call_modify_spa_host_access(u64 partition_id, struct page **pages,
 		page_count >>= large_shift;
 	}
 
+	ret = mshv_validate_host_access_flags(host_access, flags, acquire);
+	if (ret)
+		return ret;
+
 	while (done < page_count) {
-		ulong i, completed, remain = page_count - done;
-		int rep_count = min(remain,
-				    HV_MODIFY_SPARSE_SPA_PAGE_HOST_ACCESS_MAX_PAGE_COUNT);
+		u64 i, completed, remain = page_count - done;
+		unsigned int rep_count = min_t(u64, remain,
+			HV_MODIFY_SPARSE_SPA_PAGE_HOST_ACCESS_MAX_PAGE_COUNT);
 
 		local_irq_save(irq_flags);
 		input_page = *this_cpu_ptr(hyperv_pcpu_input_arg);
-
 		memset(input_page, 0, sizeof(*input_page));
-		/* Only set the partition id if you are making the pages
-		 * exclusive
+		/*
+		 * ACQUIRE and permission-only RELEASE require
+		 * partition_id zero.
 		 */
-		if (flags & HV_MODIFY_SPA_PAGE_HOST_ACCESS_MAKE_EXCLUSIVE)
-			input_page->partition_id = partition_id;
+		input_page->partition_id =
+			mshv_host_access_partition_id(partition_id, flags);
 		input_page->flags = flags;
 		input_page->host_access = host_access;
 
 		for (i = 0; i < rep_count; i++) {
 			u64 index = (done + i) << large_shift;
 
-			if (index >= page_struct_count)
-				return -EINVAL;
-
 			input_page->spa_page_list[i] =
-						page_to_pfn(pages[index]);
+				page_to_pfn(pages[index]);
 		}
 
 		status = hv_do_rep_hypercall(code, rep_count, 0, input_page,
@@ -1307,12 +1362,44 @@ int hv_call_modify_spa_host_access(u64 partition_id, struct page **pages,
 		local_irq_restore(irq_flags);
 
 		completed = hv_repcomp(status);
-
-		if (!hv_result_success(status))
-			return hv_result_to_errno(status);
+		ret = mshv_repcomp_to_page_count(completed, rep_count,
+						 large_shift, &completed_4k);
+		if (ret ||
+		    (!hv_result_success(status) && completed >= rep_count)) {
+			*completion_uncertain = true;
+			pr_err_ratelimited("%s: invalid completion count %llu/%u\n",
+					   __func__, completed, rep_count);
+			return ret ?: -EPROTO;
+		}
 
 		done += completed;
+		*completed_pages += completed_4k;
+		if (!hv_result_success(status)) {
+			pr_err_ratelimited("%s: completed %llu of %llu pages: %s\n",
+					   __func__, *completed_pages,
+					   page_struct_count,
+					   hv_result_to_string(status));
+			return hv_result_to_errno(status);
+		}
+		if (!completed) {
+			*completion_uncertain = true;
+			return -EPROTO;
+		}
+		cond_resched();
 	}
 
 	return 0;
 }
+
+void mshv_modify_host_access(u64 partition_id, struct page **pages,
+			     u64 page_count, u32 host_access, u32 flags,
+			     bool acquire,
+			     struct mshv_host_access_result *result)
+{
+	result->error = hv_call_modify_spa_host_access(partition_id, pages,
+						       page_count,
+						       &result->completed,
+						       &result->uncertain,
+						       host_access, flags,
+						       acquire);
+}
diff --git a/drivers/hv/mshv_root_main.c b/drivers/hv/mshv_root_main.c
index 0a8ada6f2c39..cd9a5a4ada9c 100644
--- a/drivers/hv/mshv_root_main.c
+++ b/drivers/hv/mshv_root_main.c
@@ -1303,69 +1303,89 @@ static int mshv_prepare_pinned_region(struct mshv_mem_region *region)
 
 	ret = mshv_region_pin(region);
 	if (ret) {
-		pt_err(partition, "Failed to pin memory region: %d\n",
-		       ret);
-		goto err_out;
+		pt_err(partition, "Failed to pin memory region: %d\n", ret);
+		return ret;
 	}
 
-	/*
-	 * For an SNP partition it is a requirement that for every memory region
-	 * that we are going to map for this partition we should make sure that
-	 * host access to that region is released. This is ensured by doing an
-	 * additional hypercall which will update the SLAT to release host
-	 * access to guest memory regions.
-	 */
 	if (mshv_partition_encrypted(partition)) {
-		ret = mshv_region_unshare(region);
+		int recovery_ret;
+
+		ret = mshv_region_host_access_init(region);
+		if (ret)
+			goto invalidate_region;
+
+		ret = mshv_region_check_duplicate_pfns(region);
 		if (ret) {
-			pt_err(partition,
-			       "Failed to unshare memory region (guest_pfn: %llu): %d\n",
-			       region->start_gfn, ret);
+			if (ret == -EEXIST)
+				pt_err_ratelimited(partition,
+						   "Duplicate pinned PFN\n");
+			else
+				pt_err_ratelimited(partition,
+						   "Pinned PFN audit failed: %d\n",
+						   ret);
 			goto invalidate_region;
 		}
-	}
 
-	ret = mshv_region_map(region);
-	if (ret) {
-		int shrc;
-
-		/*
-		 * A partial map must be removed before host access is
-		 * restored.
-		 */
-		if (region->mapping_may_exist) {
-			int cleanup_ret = mshv_region_unmap(region);
-
-			if (cleanup_ret || region->mapping_may_exist) {
+		ret = mshv_region_unshare(region);
+		if (ret) {
+			pt_err_ratelimited(partition,
+					   "Failed to release host access at GFN %#llx: %d\n",
+					   region->start_gfn, ret);
+			if (mshv_region_host_access_is_baseline(region))
+				goto invalidate_region;
+			if (partition->pt_initialized)
+				return ret;
+			recovery_ret = mshv_region_share(region);
+			if (recovery_ret ||
+			    !mshv_region_host_access_is_baseline(region)) {
 				pt_err(partition,
-				       "Failed to clean up mapping at GFN %#llx after map failure: %d; retaining region\n",
-				       region->start_gfn, cleanup_ret);
+				       "Failed to recover host access at GFN %#llx: %d; retaining region\n",
+				       region->start_gfn, recovery_ret);
 				return ret;
 			}
+			goto invalidate_region;
 		}
+	}
 
-		if (!mshv_partition_encrypted(partition))
-			return ret;
+	ret = mshv_region_map(region);
+	if (!ret)
+		return 0;
 
-		shrc = mshv_region_share(region);
-		if (!shrc)
-			goto invalidate_region;
+	/* A partial map must be removed before host access is reacquired. */
+	if (region->mapping_may_exist) {
+		int cleanup_ret = mshv_region_unmap(region);
 
-		pt_err(partition,
-		       "Failed to share memory region (guest_pfn: %llu): %d\n",
-		       region->start_gfn, shrc);
-		/*
-		 * Do not unpin if restoring host access failed because the
-		 * pages are no longer mapped in the host.
-		 */
-		goto err_out;
+		if (cleanup_ret || region->mapping_may_exist) {
+			pt_err(partition,
+			       "Failed to clean up mapping at GFN %#llx after map failure: %d; retaining region\n",
+			       region->start_gfn, cleanup_ret);
+			return ret;
+		}
 	}
 
-	return 0;
+	if (mshv_partition_encrypted(partition) &&
+	    !mshv_region_host_access_is_baseline(region)) {
+		int recovery_ret;
+
+		if (partition->pt_initialized)
+			return ret;
+		recovery_ret = mshv_region_share(region);
+		if (recovery_ret ||
+		    !mshv_region_host_access_is_baseline(region)) {
+			pt_err(partition,
+			       "Failed to recover host access after map failure at GFN %#llx: %d; retaining region\n",
+			       region->start_gfn, recovery_ret);
+			return ret;
+		}
+	}
 
 invalidate_region:
+	kvfree(region->host_access_read);
+	region->host_access_read = NULL;
+	region->host_access_write = NULL;
+	region->host_access_exclusive = NULL;
+	region->host_access_uncertain = NULL;
 	mshv_region_invalidate(region);
-err_out:
 	return ret;
 }
 
@@ -1464,7 +1484,8 @@ mshv_map_user_memory(struct mshv_partition *partition,
 		mutex_unlock(&region->mreg_mutex);
 		if (!mapping_may_exist)
 			goto put_region;
-	} else if (!region->mapping_may_exist) {
+	} else if (!region->mapping_may_exist &&
+		   mshv_region_host_access_is_baseline(region)) {
 		goto put_region;
 	}
 
-- 
2.43.0

