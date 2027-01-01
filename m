Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798837503;
	b=SOd1vmxRKX9vJvDNlW85JkggstAxArr1vL8ActIX+97cNLEKaar4ld45dgEKnkxmm0Yt
	 /o6kKLov5pe3GbJ0yRWURF/Mej36b70hZvhV04GAkU0Q0BVENfwEalQ/PlJKLCLhgPumV
	 BVRHksEadZRSeW9c5UCurwfBVcJg23fMvDzk4aCimpXxyhgExo7l/ychZ+dlleL2kphxu
	 j/vQv+GsCLgyx5ZKAIKDLm8UKtLw5F9ANrPGDMT/SzuaNgu9dFjY/fLi/f5WzVWocmL7C
	 4l6eS3M+77CJFVZG/O9iUhuYyuqL/07W1OAC9jIzj5YC2bnZlWBHoJK7MLTfyGLimVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798837503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+5o+hGMLMlyyJfHgyk7bDMWuuN8TqajCK/rSCdf6KIY=;
	b=qoK+xi9WPf+9Xo2fYGAObde/ygjyiL+4iJNzcrEiPU54B0x4n6rJj3s/OMGnLTQp1L9s
	 csI3tEbs+CAh7xTgBVwHyYQDad5XEmYtu4+LPgJhM+R+7NxzjfT+OdTATKGWTJfN9MPo0
	 koSOGACFswh04FBnJfhxUARlhiDtZpRMGkrMJc2j+RUUAlwJYUMgcvpE9hTS2LjqRkTMN
	 5PDWL7V7HmrViK2Svi9RK351bUqRIMOsLycWFPL79rKt84CBtFvmlcJabiqfs4z0LS074
	 OD1Hca/BOULSP6tyVAw6Kf8ztZiaQ3fDPT0bwHO+aw7/bTb6BekFr1lCP+sgccc6unw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JPtLbbrG;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3561D606A68A
	for <linux-hyperv@vger.kernel.org>; Fri,  1 Jan 2027 21:05:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3561D606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JPtLbbrG
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso7902284f8f.1
        for <linux-hyperv@vger.kernel.org>; Fri, 01 Jan 2027 13:05:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798837502; x=1799442302; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+5o+hGMLMlyyJfHgyk7bDMWuuN8TqajCK/rSCdf6KIY=;
        b=JPtLbbrG1PxQBd3Mu1zM5uqHVk9u2ZNcyR/X4O6xG+bBoy2WhASP14C3O+WndVAyur
         gP2TZV4eOAU5dSlkqpHn3eVrtSfTbVWFh73SpsPLLh3eZdPS/ylK+bDvVbrFr8ONpmi8
         UA834eW0Qg/eYuf7HEhnGVTQnJr+5ujtULN6TIx481qDFQ58MTiEL6NCUhwHHSvUhTrm
         V6anpSAz1uumrpnPnfNthaqLioXJe0Ekwhkbbu9IO7dTD7d43aAReP7KwgZp7fi0tGmj
         imVUluMERZjjY1/eHnz5G6CSQ9TRdzuorNPm4V+OYbXj21CPC3dqWQH5ZO/sQgS3K9Wq
         rJcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798837502; x=1799442302;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+5o+hGMLMlyyJfHgyk7bDMWuuN8TqajCK/rSCdf6KIY=;
        b=UmiuRubJOUtRSDidXr7L9L+R3uySQY+njYOGSjX1FIbj7EbudfinQX1wg/zLnZbIMB
         WVI81EiytwaV5EagW3K6MCZ2+tBv0+E8dcYs3fhn9QpAwox4/XCCE5AkQb8WgpSFSxVY
         VKOUqjU+IhCHoUIU9ukg+4H++uSFUIoqsuNETiGTy84UhmXRJvP//nQojWaTI0bzZPMO
         RW260dnNSgHRveWDEgaOrPYEQlgTven1ItQH3//TCiusPnK5TGKvqSeinIIAShVFqjX5
         ix7WgwuqkWBNI4OgNXGEQrJoWW9R0QXF7Iw1xFIor90ANZm9RZvZhqDN6HQyq7s9M8SX
         wEpw==
X-Forwarded-Encrypted: i=1; AL+hErHRA+T+BuPKLJcPPtf4k52YcaavbbQ6uU8aQM3O8ZE0GleqC9ZztkMNi5M5cdv7X1j0GnX0zWHlUffNZ4M=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPFOT85fwu+oNPD0Vampgmdz3J/WMzP1tau9OZ/a0cq0sjzRSv
	2rWxH8F6bphX6LJJNc9FQtn9pO+70CmvCJ2wuyQ3AJgicgASm4MBOnc=
X-Gm-Gg: AZFdTZfV/Grp9Ouf38MqLzWpSOvhM1GX9xzkM+TBL/1fkFMGwjgtz2FvoEL5yOfl6Um
	zYcBZdfcryJVIiqtoKU4yuZ70VPcJBbOX7jYlnubBG6HMgXCpI1vxCRxAy5Jc8aq9yHYE4bbtfp
	Db7bOw0XdAT/cRuaU2SAHtmDmo+jRv3RdQMxNBEOdrBeA2Rdg2n5qrYWR94OjQumeyPzloZBTH2
	uThfR1Nrv/rMBMyZZqAZg9oMRkL3qkZW0hH2uuGO4HaPVdk6fiUVo8lGVnG/f8JVTudeapfQoAC
	SlelEm48ucvQnOE592ovTimRu23Q5+M9zqRfaVpqyANEDmq6xM3LCEhjzRg0JcTpYodh8Jkzn3b
	y7Wla7gHQhwuOB8qc1OWuBl0RidNQP4SJsC/ZD9A0JpnQ0igWH8TibNR14rl3flxNrJmj2o44Qe
	g8vhfYzGUyfxexFJy3E0LcvBpDL1YvsRF9UEQsomWU7+j8hPk73/6kkOUED/1TaXOoFCFwVejwt
	6wPi1u0nDqOYAHsXJOaToTHewA5zgwWPpZGsV2tu4Y405VTD/Ig3CJdJc+w43AaSS+fHhEU6vex
	qIb0JlMcW4HnWGbJQJvJqrZGsAjRxArpthmrNQ==
X-Received: by 2002:a05:600c:3ba5:b0:4bd:b4f2:261 with SMTP id 5b1f17b1804b1-4bdcf8be6e3mr499611435e9.8.1798837501380;
        Fri, 01 Jan 2027 13:05:01 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad9a82sm673083765e9.3.2027.01.01.13.05.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 13:05:01 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Allen Pais <apais@linux.microsoft.com>,
	Hamza Mahfooz <hamza@kernel.org>,
	Naman Jain <namjain@linux.microsoft.com>,
	Saurabh Sengar <ssengar@linux.microsoft.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Markus Elfring <Markus.Elfring@web.de>,
	linux-hyperv@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH v4 2/2] Drivers: hv: hv_balloon: only free ballooned pages on unballoon
Date: Fri,  1 Jan 2027 21:04:51 +0000
Message-ID: <20270101210451.2817335-3-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20270101210451.2817335-1-tristmd@gmail.com>
References: <20270101210451.2817335-1-tristmd@gmail.com>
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

From: Tristan Madani <tristan@talencesecurity.com>

free_balloon_pages() converts every PFN of an unballoon request with
pfn_to_page(), clears PageOffline and frees the page. Nothing checks
that the PFN refers to a page that the driver ballooned earlier. A
request that names any other PFN frees a page that is still in use or
touches a struct page that does not exist, and a range with a large
page count keeps the channel tasklet busy for all of it.

PageOffline does not identify a ballooned page, because
hv_page_online_one() also sets it on hot-added pages that are not
backed yet. It also cannot be tested safely, as the tasklet cannot
prevent the memmap of an arbitrary PFN from being removed.

Keep track of the ballooned pages instead, with one bitmap for each 2M
block that has any, and look up a PFN there before its struct page is
accessed. The memmap of a ballooned page stays in place, because
memory offlining fails on a PageOffline page that holds a reference.

Mark pages as ballooned when the balloon response is sent, under the
same lock. A request can then not free pages that balloon_up() is
still working on, and the pages of a response that could not be sent
are freed without looking at the bitmap. The lock also serializes the
updates of num_pages_ballooned, which were done from the channel
tasklet and from the balloon work without a common lock.

Stop processing a range at the first page that is not ballooned. The
work done for a request is then bounded by the number of ballooned
pages. Continue with the next range, so that pages which the host did
return are not lost, but do not confirm the transaction.

Fixes: 9aa8b50b2b3d ("Drivers: hv: Add Hyper-V balloon driver")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
Changes in v4:
- None.

Changes in v3:
- Track ballooned pages in bitmaps and not with a tag in page->private,
  so that no struct page is accessed before the PFN is known to be a
  ballooned page.
- Mark pages as ballooned when the balloon response is sent, and free
  the pages of a failed response without the check, so that none are
  leaked.
- Use a separate lock, taken once for up to 2M and without disabling
  interrupts, instead of ha_lock for each page.
- Use scoped_guard() and guard() (Markus Elfring).
- Continue with the next range after a rejected one.

Changes in v2:
- Split out of the v1 patch.
- Identify ballooned pages by more than pfn_valid() and PageOffline().
- Stop at the first page that is rejected.
- Ratelimit the warning.

 drivers/hv/hv_balloon.c | 213 ++++++++++++++++++++++++++++++++++++----
 1 file changed, 193 insertions(+), 20 deletions(-)

diff --git a/drivers/hv/hv_balloon.c b/drivers/hv/hv_balloon.c
index 5856def2d6b7d..a67dd3f418521 100644
--- a/drivers/hv/hv_balloon.c
+++ b/drivers/hv/hv_balloon.c
@@ -8,6 +8,7 @@
 
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
+#include <linux/bitmap.h>
 #include <linux/cleanup.h>
 #include <linux/kernel.h>
 #include <linux/jiffies.h>
@@ -26,6 +27,7 @@
 #include <linux/percpu_counter.h>
 #include <linux/page_reporting.h>
 #include <linux/sizes.h>
+#include <linux/xarray.h>
 
 #include <linux/hyperv.h>
 #include <hyperv/hvhdk.h>
@@ -500,6 +502,28 @@ static unsigned long ha_pages_in_chunk;
 
 #define PAGES_IN_2M (2 * 1024 * 1024 / PAGE_SIZE)
 
+/*
+ * Tracks the ballooned pages of one 2M aligned block of guest memory.
+ *
+ * nr_pages: Number of pages allocated by alloc_balloon_pages() and not
+ * freed since, whether or not the host was told about them yet.
+ *
+ * ballooned: The pages that were reported to the host, and that the host
+ * may return with an unballoon request.
+ */
+struct balloon_block {
+	unsigned int nr_pages;
+	DECLARE_BITMAP(ballooned, PAGES_IN_2M);
+};
+
+/*
+ * All balloon blocks, indexed by pfn / PAGES_IN_2M. Blocks are added by
+ * balloon_up() only. The lock also protects the contents of the blocks and
+ * num_pages_ballooned. Like the pages, the blocks outlive an unbind of the
+ * device.
+ */
+static DEFINE_XARRAY_FLAGS(balloon_blocks, XA_FLAGS_LOCK_BH);
+
 struct hv_dynmem_device {
 	struct hv_device *dev;
 	enum hv_dm_state state;
@@ -507,7 +531,8 @@ struct hv_dynmem_device {
 	struct completion config_event;
 
 	/*
-	 * Number of pages we have currently ballooned out.
+	 * Number of pages we have currently ballooned out. Updated under
+	 * the lock of balloon_blocks.
 	 */
 	unsigned int num_pages_ballooned;
 	unsigned int num_pages_onlined;
@@ -1187,24 +1212,174 @@ static void post_status(struct hv_dynmem_device *dm)
 				VM_PKT_DATA_INBAND, 0);
 }
 
-static void free_balloon_pages(struct hv_dynmem_device *dm,
-			       union dm_mem_page_range *range_array)
+/* Account for pages that are about to be ballooned. */
+static int balloon_block_get(struct hv_dynmem_device *dm, unsigned long pfn,
+			     unsigned int nr_pages)
+{
+	unsigned long index = pfn / PAGES_IN_2M;
+	gfp_t gfp = GFP_KERNEL | __GFP_NORETRY | __GFP_NOMEMALLOC | __GFP_NOWARN;
+	struct balloon_block *block;
+	int ret;
+
+	scoped_guard(spinlock_bh, &balloon_blocks.xa_lock) {
+		block = xa_load(&balloon_blocks, index);
+		if (block) {
+			block->nr_pages += nr_pages;
+			dm->num_pages_ballooned += nr_pages;
+			return 0;
+		}
+	}
+
+	block = kzalloc_obj(*block, gfp);
+	if (!block)
+		return -ENOMEM;
+
+	block->nr_pages = nr_pages;
+
+	ret = xa_err(xa_store_bh(&balloon_blocks, index, block, gfp));
+	if (ret) {
+		kfree(block);
+		return ret;
+	}
+
+	scoped_guard(spinlock_bh, &balloon_blocks.xa_lock)
+		dm->num_pages_ballooned += nr_pages;
+
+	return 0;
+}
+
+/* Undo balloon_block_get() for pages that are about to be freed. */
+static void balloon_block_put(struct hv_dynmem_device *dm, unsigned long index,
+			      struct balloon_block *block, unsigned int nr_pages)
+{
+	lockdep_assert_held(&balloon_blocks.xa_lock);
+
+	dm->num_pages_ballooned -= nr_pages;
+	block->nr_pages -= nr_pages;
+	if (!block->nr_pages) {
+		__xa_erase(&balloon_blocks, index);
+		kfree(block);
+	}
+}
+
+static void free_offline_pages(unsigned long pfn, unsigned int nr_pages)
 {
-	int num_pages = range_array->finfo.page_cnt;
-	__u64 start_frame = range_array->finfo.start_page;
 	struct page *pg;
-	int i;
 
-	for (i = 0; i < num_pages; i++) {
-		pg = pfn_to_page(i + start_frame);
+	for (; nr_pages; nr_pages--, pfn++) {
+		pg = pfn_to_page(pfn);
 		__ClearPageOffline(pg);
 		__free_page(pg);
-		dm->num_pages_ballooned--;
 		mod_node_page_state(page_pgdat(pg), NR_BALLOON_PAGES, -1);
 		adjust_managed_page_count(pg, 1);
 	}
 }
 
+/*
+ * Free a range of pages returned by the host. Stops at the first page that
+ * is not ballooned and returns false in that case.
+ *
+ * The struct page is not accessed before the page is known to be ballooned,
+ * as the host may name a page that does not exist. The memmap of a ballooned
+ * page cannot go away: the page holds a reference, which prevents its memory
+ * block from being offlined.
+ */
+static bool free_balloon_pages(struct hv_dynmem_device *dm,
+			       union dm_mem_page_range *range)
+{
+	unsigned int num_pages = range->finfo.page_cnt;
+	__u64 pfn = range->finfo.start_page;
+
+	while (num_pages) {
+		/* A 40-bit PFN divided by PAGES_IN_2M fits on 32-bit, too. */
+		unsigned long index = div_u64(pfn, PAGES_IN_2M);
+		unsigned int first = pfn % PAGES_IN_2M;
+		unsigned int end = min_t(unsigned int, first + num_pages,
+					 PAGES_IN_2M);
+		struct balloon_block *block;
+		unsigned int nr = 0;
+
+		scoped_guard(spinlock_bh, &balloon_blocks.xa_lock) {
+			block = xa_load(&balloon_blocks, index);
+			if (block)
+				nr = find_next_zero_bit(block->ballooned, end,
+							first) - first;
+			if (nr) {
+				bitmap_clear(block->ballooned, first, nr);
+				balloon_block_put(dm, index, block, nr);
+			}
+		}
+
+		free_offline_pages(pfn, nr);
+		pfn += nr;
+		num_pages -= nr;
+
+		if (nr != end - first) {
+			pr_warn_ratelimited("Unballoon request for PFN %llu, which is not ballooned\n",
+					    pfn);
+			return false;
+		}
+	}
+
+	return true;
+}
+
+/*
+ * Send a balloon response and, if that worked, mark its pages as ballooned.
+ * This is done under the lock so that the host can return a page as soon as
+ * it was told about it, but not earlier.
+ */
+static int send_balloon_response(struct hv_dynmem_device *dm,
+				 struct dm_balloon_response *bl_resp)
+{
+	union dm_mem_page_range *range;
+	struct balloon_block *block;
+	unsigned long pfn;
+	int ret;
+	int i;
+
+	guard(spinlock_bh)(&balloon_blocks.xa_lock);
+
+	ret = vmbus_sendpacket(dm->dev->channel, bl_resp, bl_resp->hdr.size,
+			       (unsigned long)NULL, VM_PKT_DATA_INBAND, 0);
+	if (ret)
+		return ret;
+
+	for (i = 0; i < bl_resp->range_count; i++) {
+		range = &bl_resp->range_array[i];
+		pfn = range->finfo.start_page;
+		block = xa_load(&balloon_blocks, pfn / PAGES_IN_2M);
+		bitmap_set(block->ballooned, pfn % PAGES_IN_2M,
+			   range->finfo.page_cnt);
+	}
+
+	return 0;
+}
+
+/* Free the pages of a balloon response that could not be sent. */
+static void cancel_balloon_response(struct hv_dynmem_device *dm,
+				    struct dm_balloon_response *bl_resp)
+{
+	union dm_mem_page_range *range;
+	struct balloon_block *block;
+	unsigned long index, pfn;
+	int i;
+
+	for (i = 0; i < bl_resp->range_count; i++) {
+		range = &bl_resp->range_array[i];
+		pfn = range->finfo.start_page;
+		index = pfn / PAGES_IN_2M;
+
+		scoped_guard(spinlock_bh, &balloon_blocks.xa_lock) {
+			block = xa_load(&balloon_blocks, index);
+			balloon_block_put(dm, index, block,
+					  range->finfo.page_cnt);
+		}
+
+		free_offline_pages(pfn, range->finfo.page_cnt);
+	}
+}
+
 static unsigned int alloc_balloon_pages(struct hv_dynmem_device *dm,
 					unsigned int num_pages,
 					struct dm_balloon_response *bl_resp,
@@ -1229,7 +1404,11 @@ static unsigned int alloc_balloon_pages(struct hv_dynmem_device *dm,
 		if (!pg)
 			return i * alloc_unit;
 
-		dm->num_pages_ballooned += alloc_unit;
+		if (balloon_block_get(dm, page_to_pfn(pg), alloc_unit)) {
+			__free_pages(pg, get_order(alloc_unit << PAGE_SHIFT));
+			return i * alloc_unit;
+		}
+
 		mod_node_page_state(page_pgdat(pg), NR_BALLOON_PAGES, alloc_unit);
 
 		/*
@@ -1264,7 +1443,6 @@ static void balloon_up(struct work_struct *dummy)
 	int alloc_unit;
 	int ret;
 	bool done = false;
-	int i;
 	long avail_pages;
 	unsigned long floor;
 
@@ -1319,11 +1497,7 @@ static void balloon_up(struct work_struct *dummy)
 
 		do {
 			bl_resp->hdr.trans_id = atomic_inc_return(&trans_id);
-			ret = vmbus_sendpacket(dm_device.dev->channel,
-						bl_resp,
-						bl_resp->hdr.size,
-						(unsigned long)NULL,
-						VM_PKT_DATA_INBAND, 0);
+			ret = send_balloon_response(&dm_device, bl_resp);
 
 			if (ret == -EAGAIN)
 				msleep(20);
@@ -1336,9 +1510,7 @@ static void balloon_up(struct work_struct *dummy)
 			 */
 			pr_err("Balloon response failed\n");
 
-			for (i = 0; i < bl_resp->range_count; i++)
-				free_balloon_pages(&dm_device,
-						   &bl_resp->range_array[i]);
+			cancel_balloon_response(&dm_device, bl_resp);
 
 			done = true;
 		}
@@ -1375,7 +1547,8 @@ static void balloon_down(struct hv_dynmem_device *dm,
 	}
 
 	for (i = 0; i < range_count; i++) {
-		free_balloon_pages(dm, &range_array[i]);
+		if (!free_balloon_pages(dm, &range_array[i]))
+			dm->unballoon_failed = true;
 		complete(&dm_device.config_event);
 	}
 
-- 
2.47.3

