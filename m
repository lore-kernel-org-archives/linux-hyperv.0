Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796783910;
	b=DTPcSvgSZkbcdE7EDuJg4KgZZZvhgDy4OMnDH5lGjnsEOce5PH3nU+wQYb7cN3VUidmA
	 d9/WSLMe/NxPZMc11j4ZAVilkad1nlfLMIfc4252ptMaYPd+t+CrBf2XtlPttzMhAjc4x
	 galmWIYCyPSHtchV/dtwZdk04eaPaeTzeXIvFU4z9Dt7uJq7/Q3GoLAhV4R79fEa1GrYI
	 7HWGcrD7n2CC7fchY5mFE27mZ+dLLGMZ4BBAwgO5UDmKDPE50fytFg9VDASWqX+D+NETi
	 upc57QRTqoLIJesDYLQ39+aoOYU6OjEdzfVejQB6UCuY/gVFA9G1v6nMZfADs2FfAkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783910;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Spam-Status:X-Spam-Checker-Version;
	bh=SQyyg0gL+vmSzKGRTEQBm4+c6L7RHqHZt3r1Q9gqOpk=;
	b=1gFVtM9sC3Ia8bzsbvEUOrbtGhkaz5VXwREpjaiyJI8sjCIWN/1+LhQlDiGHT7/6wVFj
	 fFkmQ6lc1uaPhJxgoIvWGlVplblCSQtDLPpL6XZ5y4+NImvvFEixc2Nn+36JifaLozAzu
	 lvgwFHYtQpFaj11l9qH5Ci3uoG+wCV44aorcGPkCm0IGB++tEk2ffQgZppo0KD4xjzqGT
	 8UGEUKwm6kF/cB+MtL1fiQ6az4lKTra16t2f20K+SPO9IbEKfIzLXiZVf69F4FrojU8lC
	 xEb06m3CqXiIXCKn38BQn6ljprWAKnXoFajIaRSTFE0s3eOUoZXj+X78BKw4LCA/XfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=hSSLJQI3;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3CBEF606A320;
	Wed,  9 Dec 2026 02:38:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CBEF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=hSSLJQI3
Received: from mrdev.corp.microsoft.com (192-184-212-33.fiber.dynamic.sonic.net [192.184.212.33])
	by linux.microsoft.com (Postfix) with ESMTPSA id 2EF5F20B717A;
	Tue,  8 Dec 2026 18:38:26 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 2EF5F20B717A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796783906;
	bh=SQyyg0gL+vmSzKGRTEQBm4+c6L7RHqHZt3r1Q9gqOpk=;
	h=From:To:Cc:Subject:Date:From;
	b=hSSLJQI3R3WjSj+mRLNQt7YEJDZXZ66c+wiupWJmYA0Fr2ND/N4tRzxvBQni/sYnL
	 AmrUQAzWNVFlbVBo/KWlP1KeAyJa/puaudPeTA2/mpALVjzLe8JH7bObl/9MLf8fhQ
	 8b/rR0cWqlmW5cPW2nZrRutp885PwCWqVZDc85pw=
From: Mukesh R <mrathor@linux.microsoft.com>
To: linux-hyperv@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	mhkelley58@gmail.com
Subject: [PATCH V1] mshv: Do not map mmio in map user memory ioctl
Date: Tue,  8 Dec 2026 18:38:18 -0800
Message-ID: <20261209023818.427268-1-mrathor@linux.microsoft.com>
X-Mailer: git-send-email 2.51.2.vfs.0.1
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

Currently, mshv_map_user_memory() snoops into vma to get the mmio pfn
via vm_pgoff. This is not ok as no driver is allowed to snoop into the
vm_pgoff outside VFIO, and moreover, VFIO doesn't store the pfn there
anymore. So, if a malicous VMM calls this ioctl after somehow mapping
the PCI bars, system will crash. This code accidentally got checked in
during the big initial checkin. Remove it. Upcoming patches to add pci
passthru support on mshv using iommufd will add support for mmio mappings
on demand, so leave the create region logic in place.

Fixes: 621191d709b1 ("Drivers: hv: Introduce mshv_root module to expose /dev/mshv to VMMs")
Signed-off-by: Mukesh R <mrathor@linux.microsoft.com>
---

V1:
 - Reword commit log message, and add Fixes: tag.
 - Remove unused mmio_spa parameter from hv_do_map_gpa_hcall()
 - Nit code changes.

 drivers/hv/mshv_root.h         |  1 -
 drivers/hv/mshv_root_hv_call.c | 26 +++-----------------------
 drivers/hv/mshv_root_main.c    | 27 ++++++++++-----------------
 3 files changed, 13 insertions(+), 41 deletions(-)

diff --git a/drivers/hv/mshv_root.h b/drivers/hv/mshv_root.h
index 1f086dcb7aa1..6a5e7339f804 100644
--- a/drivers/hv/mshv_root.h
+++ b/drivers/hv/mshv_root.h
@@ -281,7 +281,6 @@ int hv_call_create_partition(u64 flags,
 int hv_call_initialize_partition(u64 partition_id);
 int hv_call_finalize_partition(u64 partition_id);
 int hv_call_delete_partition(u64 partition_id);
-int hv_call_map_mmio_pages(u64 partition_id, u64 gfn, u64 mmio_spa, u64 numpgs);
 int hv_call_map_gpa_pages(u64 partition_id, u64 gpa_target, u64 page_count,
 			  u32 flags, struct page **pages);
 int hv_call_unmap_gpa_pages(u64 partition_id, u64 gpa_target, u64 page_count,
diff --git a/drivers/hv/mshv_root_hv_call.c b/drivers/hv/mshv_root_hv_call.c
index e761addda50e..f627011c632b 100644
--- a/drivers/hv/mshv_root_hv_call.c
+++ b/drivers/hv/mshv_root_hv_call.c
@@ -183,7 +183,7 @@ int hv_call_delete_partition(u64 partition_id)
 
 /* Ask the hypervisor to map guest ram pages or the guest mmio space */
 static int hv_do_map_gpa_hcall(u64 partition_id, u64 gfn, u64 page_struct_count,
-			       u32 flags, struct page **pages, u64 mmio_spa)
+			       u32 flags, struct page **pages)
 {
 	struct hv_input_map_gpa_pages *input_page;
 	u64 status, *pfnlist;
@@ -191,13 +191,10 @@ static int hv_do_map_gpa_hcall(u64 partition_id, u64 gfn, u64 page_struct_count,
 	int ret = 0, done = 0;
 	u64 page_count = page_struct_count;
 
-	if (page_count == 0 || (pages && mmio_spa))
+	if (page_count == 0)
 		return -EINVAL;
 
 	if (flags & HV_MAP_GPA_LARGE_PAGE) {
-		if (mmio_spa)
-			return -EINVAL;
-
 		if (!HV_PAGE_COUNT_2M_ALIGNED(page_count))
 			return -EINVAL;
 
@@ -228,8 +225,6 @@ static int hv_do_map_gpa_hcall(u64 partition_id, u64 gfn, u64 page_struct_count,
 					break;
 				}
 				pfnlist[i] = page_to_pfn(pages[index]);
-			} else {
-				pfnlist[i] = mmio_spa + done + i;
 			}
 		if (ret)
 			break;
@@ -269,22 +264,7 @@ int hv_call_map_gpa_pages(u64 partition_id, u64 gpa_target, u64 page_count,
 			  u32 flags, struct page **pages)
 {
 	return hv_do_map_gpa_hcall(partition_id, gpa_target, page_count,
-				   flags, pages, 0);
-}
-
-/* Ask the hypervisor to map guest mmio space */
-int hv_call_map_mmio_pages(u64 partition_id, u64 gfn, u64 mmio_spa, u64 numpgs)
-{
-	int i;
-	u32 flags = HV_MAP_GPA_READABLE | HV_MAP_GPA_WRITABLE |
-		    HV_MAP_GPA_NOT_CACHED;
-
-	for (i = 0; i < numpgs; i++)
-		if (page_is_ram(mmio_spa + i))
-			return -EINVAL;
-
-	return hv_do_map_gpa_hcall(partition_id, gfn, numpgs, flags, NULL,
-				   mmio_spa);
+				   flags, pages);
 }
 
 int hv_call_unmap_gpa_pages(u64 partition_id, u64 gfn, u64 page_count_4k,
diff --git a/drivers/hv/mshv_root_main.c b/drivers/hv/mshv_root_main.c
index cc2cfce2aefd..f2ecf8aa9341 100644
--- a/drivers/hv/mshv_root_main.c
+++ b/drivers/hv/mshv_root_main.c
@@ -1345,16 +1345,8 @@ static int mshv_prepare_pinned_region(struct mshv_mem_region *region)
 }
 
 /*
- * This maps two things: guest RAM and for pci passthru mmio space.
- *
- * mmio:
- *  - vfio overloads vm_pgoff to store the mmio start pfn/spa.
- *  - Two things need to happen for mapping mmio range:
- *	1. mapped in the uaddr so VMM can access it.
- *	2. mapped in the hwpt (gfn <-> mmio phys addr) so guest can access it.
- *
- *   This function takes care of the second. The first one is managed by vfio,
- *   and hence is taken care of via vfio_pci_mmap_fault().
+ * This is called for both user ram and mmio space. The mmio space is not
+ * mapped here, that should happen later during intercept on demand.
  */
 static long
 mshv_map_user_memory(struct mshv_partition *partition,
@@ -1363,7 +1355,7 @@ mshv_map_user_memory(struct mshv_partition *partition,
 	struct mshv_mem_region *region;
 	struct vm_area_struct *vma;
 	bool is_mmio;
-	ulong mmio_pfn;
+	size_t vma_sz;
 	long ret;
 
 	if (mem->flags & BIT(MSHV_SET_MEM_BIT_UNMAP) ||
@@ -1372,13 +1364,18 @@ mshv_map_user_memory(struct mshv_partition *partition,
 
 	mmap_read_lock(current->mm);
 	vma = vma_lookup(current->mm, mem->userspace_addr);
-	is_mmio = vma ? !!(vma->vm_flags & (VM_IO | VM_PFNMAP)) : 0;
-	mmio_pfn = is_mmio ? vma->vm_pgoff : 0;
+	is_mmio = vma ? !!(vma->vm_flags & (VM_IO | VM_PFNMAP)) : false;
+	if (is_mmio)
+		vma_sz = vma->vm_end - mem->userspace_addr;
 	mmap_read_unlock(current->mm);
 
 	if (!vma)
 		return -EINVAL;
 
+	/* Upon mmio intercept, entire region will be mapped */
+	if (is_mmio && mem->size > vma_sz)
+		return -EPERM;
+
 	ret = mshv_partition_create_region(partition, mem, &region,
 					   is_mmio);
 	if (ret)
@@ -1400,10 +1397,6 @@ mshv_map_user_memory(struct mshv_partition *partition,
 					    HV_MAP_GPA_NO_ACCESS, NULL);
 		break;
 	case MSHV_REGION_TYPE_MMIO:
-		ret = hv_call_map_mmio_pages(partition->pt_id,
-					     region->start_gfn,
-					     mmio_pfn,
-					     region->nr_pages);
 		break;
 	}
 
-- 
2.51.2.vfs.0.1

