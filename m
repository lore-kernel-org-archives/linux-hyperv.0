Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798837503;
	b=scpmnR8NZB6RORtEjpiJNogYCm2OdgVwo5Yi06nYNnf4Fos6YjfXeGmgb02q+jOboAzt
	 ObOmDbpD2uoqwgwsrE46bjAZNzRIjLNqoGLUgxM7iNiWU3ZQvnxHy7BqchDYMxaNRe80F
	 pvswCFqBhevbXAv9W5udJUVQiyo7q+iA2qexRQcJRkab9XRzIifqWLYCGxKntUs0+8fcG
	 Ai+99XA2urtOKQmmBNPB/dB6cOUxNJ5cZNmg0IyuHdlcgB5lXBei8+zl685VjhTdns+0j
	 UzP/wV2SQ7XfSHb3yuQldzf8gnsF1YRokbqNj6qsCTtSFwRXIAKjBKUBb5GFxe2+/Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798837503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4ge0gOck7XnMy9eRacN1KIgQ2mG0usH9K7ic2mqcKWw=;
	b=lGLwGnCMhNzQ08yaM2E1iHK13jnrDuaea750lsWmalqHvlgnFgzEElbEGchgl1WofqHT
	 CkE8E9tqEOMk98p6gRMbOHf9gOk2CQXwIfFAVoCX8k72jxj5S3JV8PB/513fdzMJs/Y7V
	 vpfX6DBY2NvAkKDO3UsI6MZ2yi5pT81pWkIwU1dk2F+L8dTDVcVf8y3scW25jDh6VVdeg
	 uPhY5ZQzvMFk2geNu95cEyIAGEQH+UyNbJWEM9HiaSHk2219Ku+c3mmTDHtn+ZaHhnnf0
	 pHyD9nIIGw47KIAuvvD5dgFrgox6qvUfW14iJHrft42SkieqaT+RJrBnEn06/VS5zQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FxxhI5LK;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DDCB606A685
	for <linux-hyperv@vger.kernel.org>; Fri,  1 Jan 2027 21:05:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DDCB606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FxxhI5LK
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f21e863430so200062f8f.2
        for <linux-hyperv@vger.kernel.org>; Fri, 01 Jan 2027 13:05:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798837501; x=1799442301; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4ge0gOck7XnMy9eRacN1KIgQ2mG0usH9K7ic2mqcKWw=;
        b=FxxhI5LKYiGSS9lqwrDAifDElQUooHAla+2GWjjejPZKCrQ/HobZWZXmALWfCrvcEH
         y/Hwnfj9tTlEyVIfek9tmO1ZgXlRtUjqQsiugqCP4n6uB9yFRbEIdN4R4QgBu2LYVW/k
         maw/9Be8mR+z9jb56gFJoJdDUZLA/dOdnqQXWXBKuHpa/Ofx2UGRWrxDe3W4QrCugkPm
         aE35u+6tibn6XyxxAbvZ0NsR7RLrnjIT+tiD9iOgyUwsFepd698/37a1OPUgMVrXkDrb
         3c+wW2EvKg6NrqCcNDvOmkWipuQAVb8MvwNvQH7hNcMboqgUAxA1M5jHpGjAvwhc9H4m
         oGcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798837501; x=1799442301;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4ge0gOck7XnMy9eRacN1KIgQ2mG0usH9K7ic2mqcKWw=;
        b=LZ+cRNuAYpquxEgCx+ekVE8EgK6jqKx1zYSllRXtxp4I2dXhcqusLOzP/kOABo9J8O
         vDYQpLQgT/a+WzpqlYUZvcl8+ext+sHOgQcMRKZ/FnagCM/4W+Ckm72vrS/ugi4FEsuF
         xXAtbTKlM7/+FrK6WCoGUF0LK9N06qSGbZOkh/GMZkWR+z+hFPfPg7gvqrtO3XU2c8g1
         cMSLYCFZ5utkmLkVRkkUPJalgKcscybk5+YdtsQKel33UMDiTxVOsnZlNZlYM4Bini3u
         13xw7c3RTVwuA/TjfmUVHj8pmMj7U7g1HooUSjZp57gob5WsdkC3fnk14WnASFBBRiz0
         AcbA==
X-Forwarded-Encrypted: i=1; AL+hErFVJ+9ZBxgtMru7ozhwVIxmS6FsBxzhAr6gLtSrZPt1lXdrrGYFS+8BiSZPnZnsqoyO6G3m0yjF3HCP114=@vger.kernel.org
X-Gm-Message-State: AB4q+uFb0NPeCp5mruOUCNfHZg05SzG47FovPJ+puyas8KAEzf14zCVA
	pZRk7KqPOjwB2tNh4HUHdM3AMat1FId0HoIA3VMsYt3Uo4SFIeK4/sc=
X-Gm-Gg: AZFdTZeB3fg4lSP55zWOZtb6GIsANyEoGKSVX+dAk0mkJxU5Z3/C6zjG3jEoiz2wv5O
	4oH5E4Nl//lO0D2btYDHyJXBStZfMhXC6b5I4n00WsWhYEO/3YOoljC+NIjj2dIJFcbvOKTs9/Z
	srd7GbqQ3SZgb4Yd/CipiscA1Q5Sd7i5c1KBhdb+jofTBUs99TigWPr7qKxw77pM/lKjHdnFq1w
	RV0ehqrf2AjHqcOq3pdFMgdWuRUI91Fx1rD7LqiT1mUVoJL0GonuOTIT7GFuqdE8QqW9syUIM3g
	4lDi8TaqomalXGsJeftBwWptzobCyF/07v2FaYcm0l10ezKpsUg3pFP0eOX6+Hp5V9CRRGHRQbr
	0k0rox6p3KYzUQzBBLNneyr5MInULgW9YpsUkTogzl3hBV3wu7ujOm1/WAV2lCNfn6exqW21hTy
	GeoqDOTQaxtacd+61tkfctDhkeoxAFU79QK6xLeagahFI7OWcb43wM7BsqpJ0MN03OL0+Fr1A1O
	CC52qvKSEWfRwFqCZ4C+fJvq0QsOCmO8mxSgh808hbHEA4mRmQ94epi/M/dUwTCiLQeox19ZhRA
	+vEshzHTNB9K0psKmZ/VToz57jTRvLvknfDB
X-Received: by 2002:a05:600c:3ba8:b0:4bd:d10f:ff01 with SMTP id 5b1f17b1804b1-4bdd110009emr539243465e9.31.1798837500808;
        Fri, 01 Jan 2027 13:05:00 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad9a82sm673083765e9.3.2027.01.01.13.05.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 13:05:00 -0800 (PST)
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
Subject: [PATCH v4 1/2] Drivers: hv: hv_balloon: validate the length of unballoon requests
Date: Fri,  1 Jan 2027 21:04:50 +0000
Message-ID: <20270101210451.2817335-2-tristmd@gmail.com>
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
then, so that the last message does not confirm the transaction. A
message that is too short to tell whether more will follow ends the
transaction, so that the failure does not affect the next one.

Fixes: 9aa8b50b2b3d ("Drivers: hv: Add Hyper-V balloon driver")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
Changes in v4:
- Let a request that is too short end the transaction, so that the next
  one is confirmed again.

Changes in v3:
- Do not confirm an unballoon transaction when any of its messages was
  rejected, and not only the last one.

Changes in v2:
- Split out of the v1 patch.
- Bound range_count by the received length and not by
  sizeof(recv_buffer), and reject a packet that is shorter than the
  fixed part of the request.
- Keep range_count unsigned and ratelimit the warnings.

 drivers/hv/hv_balloon.c | 48 ++++++++++++++++++++++++++++++++++++-----
 1 file changed, 43 insertions(+), 5 deletions(-)

diff --git a/drivers/hv/hv_balloon.c b/drivers/hv/hv_balloon.c
index 39c1b793a8934..5856def2d6b7d 100644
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
@@ -1340,14 +1346,34 @@ static void balloon_up(struct work_struct *dummy)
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
 
+	dm->state = DM_BALLOON_DOWN;
+
+	/*
+	 * The range array ends where the received packet ends. Fields that
+	 * were not received read as zero, so a request that is cut off before
+	 * more_pages ends the transaction.
+	 */
+	range_count = req->range_count;
+	if (recvlen < sizeof(*req)) {
+		pr_warn_ratelimited("Unballoon request too short: %u bytes\n",
+				    recvlen);
+		dm->unballoon_failed = true;
+		range_count = 0;
+	} else if (range_count > (recvlen - sizeof(*req)) / sizeof(*range_array)) {
+		pr_warn_ratelimited("Unballoon request with %u ranges in %u bytes\n",
+				    range_count, recvlen);
+		dm->unballoon_failed = true;
+		range_count = 0;
+	}
+
 	for (i = 0; i < range_count; i++) {
 		free_balloon_pages(dm, &range_array[i]);
 		complete(&dm_device.config_event);
@@ -1359,6 +1385,16 @@ static void balloon_down(struct hv_dynmem_device *dm,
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
@@ -1517,9 +1553,9 @@ static void balloon_onchannelcallback(void *context)
 				break;
 			}
 
-			dm->state = DM_BALLOON_DOWN;
 			balloon_down(dm,
-				     (struct dm_unballoon_request *)recv_buffer);
+				     (struct dm_unballoon_request *)recv_buffer,
+				     recvlen);
 			break;
 
 		case DM_MEM_HOT_ADD_REQUEST:
@@ -1720,6 +1756,8 @@ static int balloon_connect_vsp(struct hv_device *dev)
 	 */
 	dev->channel->max_pkt_size = HV_HYP_PAGE_SIZE * 2;
 
+	dm_device.unballoon_failed = false;
+
 	ret = vmbus_open(dev->channel, dm_ring_size, dm_ring_size, NULL, 0,
 			 balloon_onchannelcallback, dev);
 	if (ret)
-- 
2.47.3

