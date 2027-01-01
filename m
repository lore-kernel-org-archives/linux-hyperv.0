Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798814554;
	b=zca5XFIt4bhgT0vtwa731L713RpcBm1a/MQNvhcLN9zuC8CeM25TvXLcO0NiuC6UwZEq
	 //xd3LJ+XErbjt+7LVdTIIywGlt30C+2lZ96vDRmg8+b7s38r3VdgMBB9NGurNcd0DNt5
	 7bpO2w8yTFgG3kGu1KKHNafCrErxXW7uypN1slcuMOxjGGT7JO3ub8hh+5Ss0EVUT2wRP
	 wsvZ/L141a6/8Q2TWS27SvUpvLdT4NASZBPWYF1KSOeVnY2AHdH/6kTuiU20P7Xyxqa6E
	 2sIgRnU1G45gkt6Yy/5i+HcRHZo+u3+4lbjk3vwFL282WiL543tTvDmy+Ho7mw1tpcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798814554;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0t9gFlOU2YRhDImdU+9+Megn0FhH5F8j8Vnuzkbqzd8=;
	b=h09kg9D4oqsvHSRpO784b44K7d+qHIdAPwzymkMOyk27einFXKcsmc8sXy32i0g/lRFs
	 cftPVgKYTRLzP/+3jnowvT76TzmbYya01MyOB3n4KJ+BqNVyUow2kSUY/g4KofvJbuwCj
	 4H2Zng0ToA+3R/upQKiJTzvIaAUoSK6M8M0lE+pYXh8j7lYwitmdemqFokyI6cvteJ6vA
	 jDKik24V9SfypmNYtm7z+EGzlHgOMz0pHVvkn9Qjhka+0s2Ak0f/ko3JjcM7jtsYiyTvb
	 j5FmnQTRbWCDPqPcj122N1N9n8cmDp98J5baMxZxhSc/vVIt55qBhWZd6WerPLhVdbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N7SZ0f+3;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25FCF606A685
	for <linux-hyperv@vger.kernel.org>; Fri,  1 Jan 2027 14:42:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25FCF606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N7SZ0f+3
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so78241875e9.0
        for <linux-hyperv@vger.kernel.org>; Fri, 01 Jan 2027 06:42:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798814552; x=1799419352; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0t9gFlOU2YRhDImdU+9+Megn0FhH5F8j8Vnuzkbqzd8=;
        b=N7SZ0f+3T79k5/wTavxV0Y3hcDsD20EEHHeQO+7HvpF9SxFNWdPHnEFwG3qGdWKMwH
         QTv1kbUh1rWQus6CLKyWeu9mQMSaqrHPz+hgz4QYV2OPBvs8j0N0SmRyqOgE6LmPoim+
         BWSI29M0uQpQ5e86fjMbZA341yUwUJS3vvT04Cmfs48y3Nhdx/pWh0FmtmDya+SfwHTr
         nkemKTv7og2CueLfDb2WDFE+R66VxpAcXMOc+4+Xh8njOpHq3TTrFH9gOS1FjazS9x1q
         5RHFJqUl2s8BoDvlzJZM9ySnhm7br4E0JZDwG13kfzoEQ3fHEHdt2M17xnUOuOYs7P0K
         6pxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798814552; x=1799419352;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0t9gFlOU2YRhDImdU+9+Megn0FhH5F8j8Vnuzkbqzd8=;
        b=Np+mN4kgFSavpnzt/6SR+OOjvgTOc8wZOnN5udo8fXq4k7PDfhKFqQAbCMbTWmSlQV
         EIr8N+xBdQ9meSFnDSeNa0+SI6XV9eqZomVRyAkN68Ptc7AsFlzWBtnzBfuzVj/Cj/O0
         PjC/8jm6Qfjq3CQJA03rdUlYG4CXNoRm78HtdMFKH/TxdJXLrkfaWqf/Tv+inx/iHvFm
         xx+PwfOp15RbJYWIhv0rFmLpYxqzpN//Pn3yZUh2vhW91nM7dwRFOXUp8NrSJAnmQCVA
         0UiMbdpS460WyyeCYO6ANYRTJt9N9B/dP/hom/WVnsPFjH1T6//guj3TKxrKaRdjctv5
         fuSA==
X-Forwarded-Encrypted: i=1; AL+hErE/dgdYwSq6sJgmKUUOioGndCn0YvtrEeKchh8eEI4xjqDplmpzaF6UuHzM4vxSIRGlc7S9vNr8Vc2oRYY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkY34woLPfOjMS5KDbS/Nd7P8o0nDMjc6MtTGmeyyHywpHgKZd
	sWfY6k1jDzfgnCq08NC7e8I6zVF3HzTQ9ZAdV6OBzdw9dpZSKGeBYkA=
X-Gm-Gg: AZFdTZdOy7rwQxjBo/HFR9IDU8ebIe4yhnD97thuLQwgcqC7tyCUqCKHkKYjPHzpHwx
	FRUyLYP1lQtkB37TV/4ADxGBYvP07tpNKAtql4D3nL/BNBxpnup7B8PODaCG8bcSRiRvI7ToEOl
	pP5dMmJyCH+qf1fe/xsfb0U5zlgCVFh45xHrDDBJNU7oO+Ri5XrNM9YctGkx62xHs62KMm1O8AS
	Aqf0LIQGgeTSnV8on7YGiH3jprwQIggIAyNsKT4Ds49cyJ/6N2SyDHf+ypLkdvIXjAYczpXm+4I
	WyPDygw5KmMLON3O5kMXFXBRfinfgRVaPrKPXfnDPbxoWndeKVAxB0/eQxMjMpd8QIjD11fAP6E
	YO2N3E6OAvcR1a+DoKf5SGbRhJUiQ9M3tdS9FSj3QLtqaCmd/CemwlmIDerzUcfdS0mP3x9xHMl
	6R6tj/+rRZjvTXUzjpugpYW5gF9C3aW2bl4QPLUwt+II+6Ph0kjtuCtyc2diL45exuiNbfZLtCF
	xLJcHy8oFuO0mKU5IkXIx7GBfqmzH+1PBLjElDwnnAnQHk0c1zVgA+pIJsWObSA0nkJmcU/g1tT
	SMTL+IlxP11hDSYCcaKlOMvqiAN5wfPdzCTM
X-Received: by 2002:a05:600d:8:b0:4bd:8751:8a59 with SMTP id 5b1f17b1804b1-4bdcf8ab6b1mr366339925e9.18.1798814552472;
        Fri, 01 Jan 2027 06:42:32 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm1056935045e9.9.2027.01.01.06.42.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 06:42:32 -0800 (PST)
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
Subject: [PATCH v3 1/2] Drivers: hv: hv_balloon: validate the length of unballoon requests
Date: Fri,  1 Jan 2027 14:42:21 +0000
Message-ID: <20270101144222.2342427-2-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20270101144222.2342427-1-tristmd@gmail.com>
References: <20270101144222.2342427-1-tristmd@gmail.com>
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

balloon_down() walks req->range_array for range_count entries, but
range_count is taken from the message and is never compared with the
number of bytes that were received. Entries past the end of a short
message read as zero because recv_buffer is cleared before each
receive, but once range_count exceeds the 510 ranges that fit in
recv_buffer the loop reads past the buffer and hands whatever it finds
there to free_balloon_pages() as page ranges.

Pass the received length to balloon_down() and ignore the ranges of a
request that is shorter than its fixed part, or whose range_count does
not fit in the bytes that were received.

The unballoon response has no status field, so do not send it when a
request was rejected. An unballoon transaction can span several
messages and only the last one is answered. Remember a failure until
then, so that the last message does not confirm the transaction.

Fixes: 9aa8b50b2b3d ("Drivers: hv: Add Hyper-V balloon driver")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
Changes in v3:
- Do not confirm an unballoon transaction when any of its messages was
  rejected, and not only the last one.

Changes in v2:
- Split out of the v1 patch.
- Bound range_count by the received length and not by
  sizeof(recv_buffer), and reject a packet that is shorter than the
  fixed part of the request.
- Keep range_count unsigned and ratelimit the warnings.

 drivers/hv/hv_balloon.c | 46 ++++++++++++++++++++++++++++++++++++-----
 1 file changed, 41 insertions(+), 5 deletions(-)

diff --git a/drivers/hv/hv_balloon.c b/drivers/hv/hv_balloon.c
index 39c1b793a8934..4caf456f45c42 100644
--- a/drivers/hv/hv_balloon.c
+++ b/drivers/hv/hv_balloon.c
@@ -518,6 +518,12 @@ struct hv_dynmem_device {
 	 */
 	struct balloon_state balloon_wrk;
 
+	/*
+	 * Part of the current unballoon transaction was rejected. Only
+	 * used by the channel callback.
+	 */
+	bool unballoon_failed;
+
 	/*
 	 * State to execute the "hot-add" operation.
 	 */
@@ -1340,14 +1346,32 @@ static void balloon_up(struct work_struct *dummy)
 }
 
 static void balloon_down(struct hv_dynmem_device *dm,
-			 struct dm_unballoon_request *req)
+			 struct dm_unballoon_request *req, u32 recvlen)
 {
 	union dm_mem_page_range *range_array = req->range_array;
-	int range_count = req->range_count;
 	struct dm_unballoon_response resp;
-	int i;
+	u32 range_count;
+	u32 i;
 	unsigned int prev_pages_ballooned = dm->num_pages_ballooned;
 
+	if (recvlen < sizeof(*req)) {
+		pr_warn_ratelimited("Unballoon request too short: %u bytes\n",
+				    recvlen);
+		dm->unballoon_failed = true;
+		return;
+	}
+
+	dm->state = DM_BALLOON_DOWN;
+
+	/* The range array ends where the received packet ends. */
+	range_count = req->range_count;
+	if (range_count > (recvlen - sizeof(*req)) / sizeof(*range_array)) {
+		pr_warn_ratelimited("Unballoon request with %u ranges in %u bytes\n",
+				    range_count, recvlen);
+		dm->unballoon_failed = true;
+		range_count = 0;
+	}
+
 	for (i = 0; i < range_count; i++) {
 		free_balloon_pages(dm, &range_array[i]);
 		complete(&dm_device.config_event);
@@ -1359,6 +1383,16 @@ static void balloon_down(struct hv_dynmem_device *dm,
 	if (req->more_pages == 1)
 		return;
 
+	/*
+	 * The response has no status field. Do not confirm a transaction
+	 * that was not carried out in full.
+	 */
+	if (dm->unballoon_failed) {
+		dm->unballoon_failed = false;
+		dm->state = DM_INITIALIZED;
+		return;
+	}
+
 	memset(&resp, 0, sizeof(struct dm_unballoon_response));
 	resp.hdr.type = DM_UNBALLOON_RESPONSE;
 	resp.hdr.trans_id = atomic_inc_return(&trans_id);
@@ -1517,9 +1551,9 @@ static void balloon_onchannelcallback(void *context)
 				break;
 			}
 
-			dm->state = DM_BALLOON_DOWN;
 			balloon_down(dm,
-				     (struct dm_unballoon_request *)recv_buffer);
+				     (struct dm_unballoon_request *)recv_buffer,
+				     recvlen);
 			break;
 
 		case DM_MEM_HOT_ADD_REQUEST:
@@ -1720,6 +1754,8 @@ static int balloon_connect_vsp(struct hv_device *dev)
 	 */
 	dev->channel->max_pkt_size = HV_HYP_PAGE_SIZE * 2;
 
+	dm_device.unballoon_failed = false;
+
 	ret = vmbus_open(dev->channel, dm_ring_size, dm_ring_size, NULL, 0,
 			 balloon_onchannelcallback, dev);
 	if (ret)
-- 
2.47.3

