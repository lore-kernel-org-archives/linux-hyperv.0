Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798799048;
	b=QWxq0E/fiDnfbDMe5M5/osg0f/L5P06LfEJ1QYkS1Jq0t1XpI2OVV6oCjwoGQAd+elMa
	 29IAUBEy10cdXqLU90pOOzrjRt9J1PRdp98fnKoMW372pheklV6fTekMR7KM1LFY4xjSM
	 yYSk3QhkCodTNNLKU9gT5JfMpP9PfAXTFLNylNrvecZdUEWono8qK8ToCgruXuwUN/mua
	 MsMbQ94ziDsaRzS3hyg6czFly1hMmriHjQyrmvvmD0gVhymq2/imYOPqZB9u0ZAEuRPIc
	 jBFlI2iHOfRerc3EE3P+6Cs0aDWA17+BZEigGMU8dz+MSP61hEtyNdo72Clh5Ir6uvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798799048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TtNhanUPb+s/ZXfl+Km1HOAkJ1x+zz/YU8sKSTX5pBc=;
	b=tRqpaYRKf3+SX6I5WhLlAdG7bla91EjUxsrGs4JoIzK+Wa0mp9M5POQAngvbe3yfyHmb
	 KB8ZpVc4VuLrN0N3R0czcjxf0j7QzKkhNgDHPXil3M/WtXkPccolKiPi943ZcDO3MPtgM
	 JICQi9TspncMIorAyF7OHxdmgTEmCP0j8ex3I8lqciiB6Cj22Z9PhD13ftgdpRIKpfdmv
	 suN+IvTLXVjgbs5tbcmXlm4TFq7Mnp7zbVvsJ+YzdciC+kI/VILvMlZFtoKohU+N//Qbi
	 tJSXib7n/Iwm3gcHo+YC5aBPhmatqZQpHlsVUNd9530cb1M2ky7NaHC5hag6xX1gPHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hcTAFd95;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF2CD606A685
	for <linux-hyperv@vger.kernel.org>; Fri,  1 Jan 2027 10:24:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF2CD606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hcTAFd95
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4f1579078b9so5098706f8f.1
        for <linux-hyperv@vger.kernel.org>; Fri, 01 Jan 2027 02:24:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798799046; x=1799403846; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TtNhanUPb+s/ZXfl+Km1HOAkJ1x+zz/YU8sKSTX5pBc=;
        b=hcTAFd95URPC0wnsatj30v/4qHrnADaCJeVfZQdFiHK4suCDoM4IuC3dY45MhGKaHt
         5T+iVN3+szEb7532bMVO0YfPemjM7sEF1rTUjE/9c2jsAaA+Xh0AEpsnGdZZRja1UqGB
         hxdMOAAJxoK9ZIhUTU/nXJeDtqz/Q9kmlAm/tHTqK9BJl1uKvVnutQECDXYeeDLInrKC
         yc4jy+vtB/oJe/88XrfBMsQQ2cm/MkBq9Pgm1bo3rqvJVIVG5gKoIjF6pqencaEmdtBq
         F3e2nm33PIavcRByDfAmKsoMUTGwm/ZpDqHwXlVlBxU6Dhz04i8B630NnVvWNwVq+3yl
         GCOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798799046; x=1799403846;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TtNhanUPb+s/ZXfl+Km1HOAkJ1x+zz/YU8sKSTX5pBc=;
        b=ZRmdsaJ6Ko6rFQ2Wi+eILqU7yI7ykeWjoQ1SLs5PTUHnZm8w0oBpJlBw1dpwUzEXY3
         VkH4x4DKAL9ItEw4i+d2Wt6F/9Giq4njDBOTZRw+mOOtR4ifzID9sp+hIkrK+9xdAJFn
         jMPewCb5T3zd1LRpSRHTGi+nBt6541zQVKZHgkrs3oj4txTAiwrHd0ZUNX0XgujpblWZ
         RN/C0AnI+s2ZsdB220Fq8IoNiR1asZzwkS+jB9YVZEszAAFivLDi9rv51ExNe/F27QbE
         gSXeCREAGpLNRQYnilyeWYeYF2JV/hbFpcdDXeRxc1hFjrOtLMqpRvEGsvFgkZ8lP7d6
         s0EA==
X-Forwarded-Encrypted: i=1; AL+hErH3ajJFavuZ7IwoZjzmBf36KlbgsC4SjwQhC4dUUsDBuqcyp1aG5KA+0mp1pyYuIyrldWo2RUKZJoKvT4Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZ14he87q1uJ7PClDSXpn3ggeJun+Rt1sacJ6XFPCI1sXznobU
	UsTQU8DG6HBtQ+4tzkZoR4ENi4j1gFURrdobXHS+NiPs/ouMaNZcKuA=
X-Gm-Gg: AZFdTZe06Svgmr2HPpUrJCYCgxb35bvofOfmT20UzAk6p3lpB/VlbTOWXSxshzabMj8
	DNvRMQFVmVKMWYWPVUVoBNBZK59jyqcUz+4MBaY3uWkw6nnF23VcZ8m2qUhQnS6kxveebBGAvYU
	0MHMQLj6Vt2+TiBvXary4hfnpxCj0fL9PNknm7HyJpdbV1AA0dVKnJ+ANKZ3bnyGP28IBl4iCCd
	lbWSkVHAlbutyg3WfHeNNjMuAMYvkIdNOLZtwipPhGR02Ol4qX8UvARsCSe4nDgsMIEIctbVjGi
	g7RapjEnlcAlSJ9klFlbZLqlPGq88fWdkMcwH5MjPP3BhaqpFTh4hYpkaiXacIc4MF9nfgDziTb
	l0WH2eR9WQTUZreQJmmbZ+T5GZX7LSkTQD19QP5Wbg9whjpCF9heu/+jhqubD91AnCndbPyvDk5
	BK2DfgfiVAqxxasbWQOEOLlDbPcrfZK+B50oRAYH+nVnK6r60lmlCsoFIeAfZi7LzQxTv1Enrwy
	KDBLKqKiWjGvx3585P1IClj2O+4fEpIWdVXtd0bZDygbCs2SMaVpt2+/64HuW2TWmpw0sCmuXB9
	jt1Iai7Jem5zdxR/FKKA/Ii+ApuYaoNLCJV+
X-Received: by 2002:a05:600c:3f0d:b0:4bd:c97a:7e96 with SMTP id 5b1f17b1804b1-4bdcf8ba039mr439058455e9.30.1798799045905;
        Fri, 01 Jan 2027 02:24:05 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm1033035045e9.6.2027.01.01.02.24.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 02:24:05 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Allen Pais <apais@linux.microsoft.com>,
	Hamza Mahfooz <hamza@kernel.org>,
	Naman Jain <namjain@linux.microsoft.com>,
	Saurabh Sengar <ssengar@linux.microsoft.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-hyperv@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH v2 2/2] Drivers: hv: hv_balloon: only free ballooned pages on unballoon
Date: Fri,  1 Jan 2027 10:23:55 +0000
Message-ID: <20270101102355.1971008-3-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20270101102355.1971008-1-tristmd@gmail.com>
References: <20270101102355.1971008-1-tristmd@gmail.com>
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

Mark the pages in alloc_balloon_pages() with a tag in page->private,
next to PageOffline. In free_balloon_pages(), look the page up with
pfn_to_online_page(), so that a PFN without an online memmap is
rejected, and free the page only if it is PageOffline and carries the
tag. PageOffline alone is not enough, because hv_page_online_one() also
sets it on hot-added pages that are not backed yet.

Test and clear the tag under ha_lock, which hv_page_online_one()
already runs under, and set it under the same lock. This also
serializes the updates of num_pages_ballooned, which were done from the
channel tasklet and from the balloon work without a common lock.

Stop at the first page that fails the test and abandon the request
without sending the response, as the protocol has no way to report a
failure. The work done for one request is then bounded by the number of
pages that are ballooned. Also reject a PFN that does not fit in an
unsigned long, which is possible on 32-bit as start_page is 40 bits
wide.

Fixes: 9aa8b50b2b3d ("Drivers: hv: Add Hyper-V balloon driver")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
Changes in v2:
- Split out of the v1 patch.
- Identify ballooned pages by a tag set in page->private when they
  are ballooned; pfn_valid() and PageOffline() alone also matched
  pages that were never ballooned.
- Use pfn_to_online_page() and not pfn_valid().
- Test and update the page state under ha_lock.
- Stop at the first page that is rejected, and abandon the request,
  instead of skipping the page and continuing.
- Reject a PFN that does not fit in an unsigned long.
- Ratelimit the warning.

 drivers/hv/hv_balloon.c | 79 +++++++++++++++++++++++++++++++++++------
 1 file changed, 68 insertions(+), 11 deletions(-)

diff --git a/drivers/hv/hv_balloon.c b/drivers/hv/hv_balloon.c
index 0ae00e784bab6..3edc5a697fb51 100644
--- a/drivers/hv/hv_balloon.c
+++ b/drivers/hv/hv_balloon.c
@@ -500,6 +500,15 @@ static unsigned long ha_pages_in_chunk;
 
 #define PAGES_IN_2M (2 * 1024 * 1024 / PAGE_SIZE)
 
+/*
+ * Stored in page->private of each page handed to the host by
+ * alloc_balloon_pages(). Together with PageOffline it tells the pages that
+ * an unballoon request may return to the page allocator from every other
+ * page. A constant is used so that pages left ballooned when the driver is
+ * unbound are still recognized after it is bound again.
+ */
+#define HV_BALLOON_PAGE_TAG	0x4856424cUL
+
 struct hv_dynmem_device {
 	struct hv_device *dev;
 	enum hv_dm_state state;
@@ -543,7 +552,9 @@ struct hv_dynmem_device {
 
 	/*
 	 * Protects ha_region_list, num_pages_onlined counter and individual
-	 * regions from ha_region_list.
+	 * regions from ha_region_list. Also protects num_pages_ballooned
+	 * and the marking of ballooned pages (PageOffline and the tag in
+	 * page->private).
 	 */
 	spinlock_t ha_lock;
 
@@ -1181,22 +1192,55 @@ static void post_status(struct hv_dynmem_device *dm)
 				VM_PKT_DATA_INBAND, 0);
 }
 
-static void free_balloon_pages(struct hv_dynmem_device *dm,
+/*
+ * Return the pages of one range to the page allocator. Stops at the first
+ * page that is not a ballooned page and returns false in that case.
+ */
+static bool free_balloon_pages(struct hv_dynmem_device *dm,
 			       union dm_mem_page_range *range_array)
 {
-	int num_pages = range_array->finfo.page_cnt;
+	unsigned int num_pages = range_array->finfo.page_cnt;
 	__u64 start_frame = range_array->finfo.start_page;
+	unsigned long flags;
+	unsigned long pfn;
 	struct page *pg;
-	int i;
+	unsigned int i;
+	bool ballooned;
 
 	for (i = 0; i < num_pages; i++) {
-		pg = pfn_to_page(i + start_frame);
-		__ClearPageOffline(pg);
+		/* start_page is 40 bits wide and may not fit in a pfn */
+		pfn = start_frame + i;
+		if (pfn != start_frame + i)
+			goto not_ballooned;
+
+		pg = pfn_to_online_page(pfn);
+		if (!pg)
+			goto not_ballooned;
+
+		spin_lock_irqsave(&dm->ha_lock, flags);
+		ballooned = PageOffline(pg) &&
+			    page_private(pg) == HV_BALLOON_PAGE_TAG;
+		if (ballooned) {
+			set_page_private(pg, 0);
+			__ClearPageOffline(pg);
+			dm->num_pages_ballooned--;
+		}
+		spin_unlock_irqrestore(&dm->ha_lock, flags);
+
+		if (!ballooned)
+			goto not_ballooned;
+
 		__free_page(pg);
-		dm->num_pages_ballooned--;
 		mod_node_page_state(page_pgdat(pg), NR_BALLOON_PAGES, -1);
 		adjust_managed_page_count(pg, 1);
 	}
+
+	return true;
+
+not_ballooned:
+	pr_warn_ratelimited("PFN %llu is not a ballooned page\n",
+			    start_frame + i);
+	return false;
 }
 
 static unsigned int alloc_balloon_pages(struct hv_dynmem_device *dm,
@@ -1205,6 +1249,7 @@ static unsigned int alloc_balloon_pages(struct hv_dynmem_device *dm,
 					int alloc_unit)
 {
 	unsigned int i, j;
+	unsigned long flags;
 	struct page *pg;
 
 	for (i = 0; i < num_pages / alloc_unit; i++) {
@@ -1223,7 +1268,6 @@ static unsigned int alloc_balloon_pages(struct hv_dynmem_device *dm,
 		if (!pg)
 			return i * alloc_unit;
 
-		dm->num_pages_ballooned += alloc_unit;
 		mod_node_page_state(page_pgdat(pg), NR_BALLOON_PAGES, alloc_unit);
 
 		/*
@@ -1234,11 +1278,17 @@ static unsigned int alloc_balloon_pages(struct hv_dynmem_device *dm,
 		if (alloc_unit != 1)
 			split_page(pg, get_order(alloc_unit << PAGE_SHIFT));
 
-		/* mark all pages offline */
+		/* mark all pages offline and ballooned */
+		spin_lock_irqsave(&dm->ha_lock, flags);
 		for (j = 0; j < alloc_unit; j++) {
 			__SetPageOffline(pg + j);
-			adjust_managed_page_count(pg + j, -1);
+			set_page_private(pg + j, HV_BALLOON_PAGE_TAG);
 		}
+		dm->num_pages_ballooned += alloc_unit;
+		spin_unlock_irqrestore(&dm->ha_lock, flags);
+
+		for (j = 0; j < alloc_unit; j++)
+			adjust_managed_page_count(pg + j, -1);
 
 		bl_resp->range_count++;
 		bl_resp->range_array[i].finfo.start_page =
@@ -1369,7 +1419,14 @@ static void balloon_down(struct hv_dynmem_device *dm,
 	dm->state = DM_BALLOON_DOWN;
 
 	for (i = 0; i < range_count; i++) {
-		free_balloon_pages(dm, &range_array[i]);
+		/*
+		 * There is no way to report a failure to the host. Give up
+		 * on the request without confirming it.
+		 */
+		if (!free_balloon_pages(dm, &range_array[i])) {
+			dm->state = DM_INITIALIZED;
+			return;
+		}
 		complete(&dm_device.config_event);
 	}
 
-- 
2.47.3

