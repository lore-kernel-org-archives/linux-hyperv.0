Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798452829;
	b=dYm4ZTXUSOHKQcC2FLsDpmniYCCn4Szf4DIKMn/5QnnylUHmW976ZtURl5hWRvlhmXvG
	 kfHBFhNDRzhAwVH+Ay/2AeWWD7MlC96XuKoaPe0F/M5h9wq4dwnjighJ2L9HC4e6S9AgC
	 3aIMEMxwRgvqJqn+XZE7q9senoWy709VsFAOZ2xBdVVxM9Nq/CMu318DeKIYwEoxK/UdG
	 dr7gqFNLlopo9IFT6UkPxM+ugUbvhmSkLTvD7XTGctH2Jilvr/X5GThbQyBtZNcZaTfEo
	 w+KYUZu9H64n4fuXpOlbezwRctGiHOMK7ahQBn1oiPvFeX1aKx1yWABAgpraDaRuS2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798452829;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=PqOPv/cf+LWA2PhGMrjfdYSMOhNtuDiwB3HSUDBCkNk=;
	b=1odpHj6lK0liTCklkEiWub53DqnwOOjSxL+dj8OqMnfH9kQUUUcM6KBOX7dV9TxGhyOa
	 qkuumNjKwNB8HRXtdDUUkGo7mKrasJ+paictRl9/qYbO6n9Vci+kyC/VXPOOmhJsj7sDb
	 N3novYh5ITl9OB5ncR9WEKvntsG4MrDTAceBz0Yzkwzl2meQ8DLr0B8GZ8d197cncrWNk
	 lS2O/hOlT6Qfl8rarOydtKeaGUXI0ahzeAE/R3YcClDMmUmoCAHUKkdROzHldjh75lAgB
	 fqppkWXVGEQPvC3ZhL5PN2OGH6DK4tUEH3RmESNyYg1evwLG5QZoLMhe1qxDqvDxXnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=J844MfFn;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 387AE606A68A;
	Mon, 28 Dec 2026 10:13:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 387AE606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=J844MfFn
Received: from weh-cvm-dev-vm.y50bckvjo0hefgfnzfztsfttff.phxx.internal.cloudapp.net (unknown [20.169.55.37])
	by linux.microsoft.com (Postfix) with ESMTPSA id 37A7720B716B;
	Mon, 28 Dec 2026 02:13:44 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 37A7720B716B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1798452824;
	bh=PqOPv/cf+LWA2PhGMrjfdYSMOhNtuDiwB3HSUDBCkNk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=J844MfFnyQm526W1td/DScNk9h9y2xpb3tEAzjrdKPmoPMaQV4kVPdFkDwh4gPSFg
	 uzY8YHYBstvZdh5ZPo9ZSZ5Zu92P979XlPiexpxpizn4M80TrUDb2/TSOo+2Fr+cC8
	 hFCg8YoAzD4r4hgvstE0f8urxk37bdT9V1kZ3zyg=
From: Wei Hu <weh@linux.microsoft.com>
To: linux-hyperv@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	weh@microsoft.com,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Nuno Das Neves <nunodasneves@linux.microsoft.com>,
	"Anirudh Rayabharam (Microsoft)" <anirudh@anirudhrb.com>,
	Stanislav Kinsburskii <skinsburskii@linux.microsoft.com>,
	Allen Pais <apais@linux.microsoft.com>,
	Hamza Mahfooz <hamza@kernel.org>,
	Naman Jain <namjain@linux.microsoft.com>,
	Saurabh Sengar <ssengar@linux.microsoft.com>
Subject: [PATCH v9 01/13] mshv: verify 2M physical contiguity before using large-page stride
Date: Mon, 28 Dec 2026 10:13:23 +0000
Message-ID: <20261228101345.4087506-2-weh@linux.microsoft.com>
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

mshv_chunk_stride() currently inspects only the first struct page of a
candidate 2 MiB step and returns a 2 MiB stride whenever its folio order
is at least PMD_ORDER and the PFN, GFN, and page_count are 2 MiB-aligned.

When a transparent huge page is partially unmapped (for example via
MADV_DONTNEED), the PMD can be split while the underlying compound folio
remains intact. Subsequent faults can replace subpages within the 2 MiB
virtual range with unrelated physical pages or leave holes in
region->mreg_pages[]. In that case, pages[0] still belongs to an
order-PMD_ORDER folio with a 2 MiB-aligned PFN, so mshv_chunk_stride()
still returns 2 MiB and the caller passes only pages[0]'s PFN with a
large-page hypercall flag. That maps the wrong physical pages into the
guest, or for encrypted memory changes host access on physical pages
different from the ones tracked in region->mreg_pages[].

Pass the page pointer array starting at the current offset to
mshv_chunk_stride(), guard against NULL entries and page_count smaller
than PTRS_PER_PMD, and verify that all PTRS_PER_PMD entries in the step
are present and map consecutive PFNs before returning a 2 MiB stride.
Fall back to single-page stride otherwise so normal 4 KiB traversal
handles mixed or partial steps safely while preserving 2 MiB and 1 GiB
large-page traversal for genuinely contiguous ranges.

Fixes: abceb4297bf8 ("mshv: Fix huge page handling in memory region traversal")
Signed-off-by: Wei Hu <weh@linux.microsoft.com>
---
 drivers/hv/mshv_regions.c | 58 ++++++++++++++++++++++++++-------------
 1 file changed, 39 insertions(+), 19 deletions(-)

diff --git a/drivers/hv/mshv_regions.c b/drivers/hv/mshv_regions.c
index dddaade31b5d..d5f3c75abd89 100644
--- a/drivers/hv/mshv_regions.c
+++ b/drivers/hv/mshv_regions.c
@@ -21,33 +21,56 @@
 
 /**
  * mshv_chunk_stride - Compute stride for mapping guest memory
- * @page      : The page to check for huge page backing
+ * @pages     : Pointer to the first entry of the range to check
  * @gfn       : Guest frame number for the mapping
  * @page_count: Total number of pages in the mapping
  *
  * Determines the appropriate stride (in pages) for mapping guest memory.
- * Uses huge page stride if the backing page is huge and the guest mapping
- * is properly aligned; otherwise falls back to single page stride.
+ * Uses huge page stride if the backing page is huge, the guest mapping is
+ * properly aligned, and every entry in the 2M step is present and maps
+ * consecutive PFNs; otherwise falls back to single page stride.
  *
  * Return: Stride in pages.
  */
-static unsigned int mshv_chunk_stride(struct page *page, u64 gfn,
+static unsigned int mshv_chunk_stride(struct page **pages, u64 gfn,
 				      u64 page_count)
 {
-	unsigned int page_order = folio_order(page_folio(page));
+	unsigned long pfn;
+	struct page *page;
+	unsigned int i;
 
 	/*
-	 * Use single page stride by default. For huge page stride, the
-	 * folio order must be at least PMD_ORDER, the page's PFN must be
-	 * 2M-aligned (so that a 2M-aligned tail page of a larger folio is
-	 * acceptable), and both gfn and page_count must be 2M-aligned.
+	 * Use single page stride by default. For huge page stride, both
+	 * gfn and page_count must be 2M-aligned and cover at least one
+	 * 2M step, the first page's folio order must be at least
+	 * PMD_ORDER, and its PFN must be 2M-aligned (so that a
+	 * 2M-aligned tail page of a larger folio is acceptable).
 	 */
-	if (page_order < PMD_ORDER ||
-	    !IS_ALIGNED(page_to_pfn(page), PTRS_PER_PMD) ||
+	if (page_count < PTRS_PER_PMD ||
 	    !IS_ALIGNED(gfn, PTRS_PER_PMD) ||
 	    !IS_ALIGNED(page_count, PTRS_PER_PMD))
 		return 1;
 
+	page = pages[0];
+	if (!page || folio_order(page_folio(page)) < PMD_ORDER)
+		return 1;
+
+	pfn = page_to_pfn(page);
+	if (!IS_ALIGNED(pfn, PTRS_PER_PMD))
+		return 1;
+
+	/*
+	 * The first page's folio order alone is not enough: a partially
+	 * unmapped THP (e.g. via MADV_DONTNEED) can have its PMD split
+	 * while the folio stays intact, so later faults may replace a
+	 * subpage with an unrelated PFN or leave a hole. Verify that all
+	 * entries in this 2M step are present and physically contiguous.
+	 */
+	for (i = 1; i < PTRS_PER_PMD; i++) {
+		if (!pages[i] || page_to_pfn(pages[i]) != pfn + i)
+			return 1;
+	}
+
 	/* Use 2M stride always i.e. process 1G folios as 2M chunks */
 	return 1 << PMD_ORDER;
 }
@@ -81,28 +104,25 @@ static long mshv_region_process_chunk(struct mshv_mem_region *region,
 						     u64 page_count,
 						     bool huge_page))
 {
+	struct page **pages = &region->mreg_pages[page_offset];
 	u64 gfn = region->start_gfn + page_offset;
 	u64 count;
-	struct page *page;
 	unsigned int stride;
 	int ret;
 
-	page = region->mreg_pages[page_offset];
-	if (!page)
+	if (!page_count || !pages[0])
 		return -EINVAL;
 
-	stride = mshv_chunk_stride(page, gfn, page_count);
+	stride = mshv_chunk_stride(pages, gfn, page_count);
 
 	/* Start at stride since the first stride is validated */
 	for (count = stride; count < page_count; count += stride) {
-		page = region->mreg_pages[page_offset + count];
-
 		/* Break if current page is not present */
-		if (!page)
+		if (!pages[count])
 			break;
 
 		/* Break if stride size changes */
-		if (stride != mshv_chunk_stride(page, gfn + count,
+		if (stride != mshv_chunk_stride(&pages[count], gfn + count,
 						page_count - count))
 			break;
 	}

base-commit: 0badbe57726d69c80f1b934556858c7466f27765
-- 
2.43.0

