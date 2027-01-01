Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798799047;
	b=VJJ7vlFqSJa/Dvdow0WOizuPoniYsKXhWuVUnvRQ19+lYcdnvg/3nxs+p4peZp4w1yDI
	 BP28d7lJSA9TdqSVoMA754kU+hTAZHsyOgNUvbZpL6J7P1UqXYQpvz/EKZC/rA58z4tjR
	 9dZI4vZJBZeu5QWYwofqhoIKKLJ2Gh5WXze2jlhdb5uik047lcKG4h6UZ+VY9rMbf9cwi
	 /+qeEoEZJu7jIbg21BJyG2TIzthu+muhGmlb1OohbhupkkIEhDmZyGmf+Pf7iUjGJm3B7
	 bKI0sQoO/PdcGOENk2tTkw1FLgt4H0a7s763r1F+fNulfeu1kexCvuenqQdct/5Y3lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798799047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JFDI9iOPK0hoM5XKP3dzndze112/SE7t/4xIYewYfkQ=;
	b=OzBniT/5gUHg/Gwxio6VOYxkZn97DTFHKFEu3f8Wa6z9mwCh89jUnBt1AhUlcWoSwAjI
	 7P87CL01wbou5CM2U5pPhg7wcwM0RM/X05BfdF8grFV8/ur7GhfkEJCBEK6NRsTVSXD2M
	 Lbw8gXpnMCjstHOm6QuWC6/I308wYQka+aRVkxGOHaranq2iw5cjPnlv5jJM+tHs2+0Zy
	 sm/Pfztrlw0PWy3r0JBtqQiU5XnPhMGGxcXuIlTTbj42JcP+Ngq6B+igxLuHnpJ70D4PM
	 YQs/vDvG6eFppqK+2AfJDW0ifLb9ePP4z7ZbCuI9y7Q4pI7ieDZunbVN/3+iaLJPqjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hCTuqRS8;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E5DB606A684
	for <linux-hyperv@vger.kernel.org>; Fri,  1 Jan 2027 10:24:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E5DB606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hCTuqRS8
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so77333135e9.0
        for <linux-hyperv@vger.kernel.org>; Fri, 01 Jan 2027 02:24:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798799045; x=1799403845; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JFDI9iOPK0hoM5XKP3dzndze112/SE7t/4xIYewYfkQ=;
        b=hCTuqRS8ranbm8A+G9XFyyPPaNW1kVBxUo4y9WXR7lT/1pSVzjnpO6RWBLNS8VjDns
         jpsr5wjWQ+CsE6Di6Qwzn76Ve5dDbs3CUe3uxfPGjqMegOGyOD+Y3x4f+Htcn5t5gxNt
         QoYEFUd/cSC0SMBrrcmWBHZmhgABPkrHjLOL0y8yTf59va2FvKx1gDxOst+TUCOFLRg7
         VAt9OwERLMxlxH49DjE+KFQ54Giay6vmvlacpP8lQuOTm7OhwM2QA31DyHLtiOaWetPW
         fcZPG51JU1U8N2a6TvHJIaN0/DCpkF2BqxQl6+a+yYIfwVpeCVXFZs9Z0HvHRSOM6ErG
         3+Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798799045; x=1799403845;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JFDI9iOPK0hoM5XKP3dzndze112/SE7t/4xIYewYfkQ=;
        b=WYu+jZvl3yqh2QPNXu1+DoIFrwwddBVitgBC/fKqya1M39/6XWasWhlqL+id5J6pIY
         R4PtOwUEbpI1oLbngTJeAwGLraXS9UXSthxlN6OEjJZ/FQYVedmI1d+vUhZ0n3jwWMJn
         m49e3vN8cT5Feq0DdcgS9McI/FJUDBzWal53Q93nqKuoPdFsuIYDq94FE2klE69B2/A+
         Dx6eQF5yq0Pr5FucZ1WzxAd/6ixsMVbWnYbonEg19fhP9mg+aclUaEPFzFVV8HRqwQs5
         apDVYu2A5QES7iJaTeQFMKcyCGeNqCyGlm0qOEIqP79YWHh0cp3nwEaFbzGg4pXXkXks
         zqeg==
X-Forwarded-Encrypted: i=1; AL+hErElvLGR4OfL7qdJa3aiZGIo04/kvQEyLqTVcPj8AX3BpbuZJMkwIqEzA8t1qrfhlltfnAejRbdJmRsk3rg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdQG2bJ3ji3ZwkheK1P1mU6UlWyxdnoauNOweIKX5j5+cQ3bW3
	y5t1qWffgKlfRQ0uUxHZyBl6VYF3lI5OuWlAhLDOx6+PVordNx535Ms=
X-Gm-Gg: AZFdTZfWncnEozQpS6nnuQ5fI48wHNIPVwcLkRys+H+hL3te2d6GHWRZRbCJEWua4w5
	jrJ7GOSupxL1WNELPxpIhkfQceESm1sL58I1LrzYwVWqUZa/OanuhzPcOIU55xmGSa9yjtTLgX8
	FvkPxCgO47wLXti2OQc1DQWhV+5Qi7IhBKGybxgzTNQCyvgegNuTtGd0+COAqV0xeM8aHx+TU/0
	BLNSCb/bqVNa2tuD7Vq5Zj/6/mRGwb0Jve/HjEzbUQyA/nVaneC6y/4TY4h/gDWbXWmSe2QutcD
	jBraRbONOw5bOONJoB132jClwsZjlzdXLfHLiZXvKUTGYWLfmvP0yPIy14AfrL7qKGFlnuYH67k
	EH5/RWkPv/jKpAJOOHCf0VuiD1PMs/tr3Z36Mh8O/wiOyj2oz5dFI73ilReS8YYs9CvDyfp1+Cf
	RxbEkKIpCYbcDjPPdZSB1teQONwk5mylkwpCkjtSkfMgdk+MFlhhjdew713pAU3mgJQBHTz+p73
	0AkNOCs3rTxb24eHhVFnshB0rxiuy50goExA/Mekd9/OmtzSaOQYYSxOt7aiEuYZ1fq6B7gN0F/
	Yaoit5tR47nQKtFej1Ic2+kOSUIDlcECKODwdMcGdkrQCkyiwkIoYi1pJA==
X-Received: by 2002:a05:600c:4e54:b0:4bd:c354:387f with SMTP id 5b1f17b1804b1-4bdcf8be555mr483550875e9.27.1798799045034;
        Fri, 01 Jan 2027 02:24:05 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm1033035045e9.6.2027.01.01.02.24.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 02:24:04 -0800 (PST)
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
Subject: [PATCH v2 1/2] Drivers: hv: hv_balloon: validate the length of unballoon requests
Date: Fri,  1 Jan 2027 10:23:54 +0000
Message-ID: <20270101102355.1971008-2-tristmd@gmail.com>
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

balloon_down() walks req->range_array for range_count entries, but
range_count is taken from the message and is never compared with the
number of bytes that were received. Entries past the end of a short
message read as zero because recv_buffer is cleared before each
receive, but once range_count exceeds the 510 ranges that fit in
recv_buffer the loop reads past the buffer and hands whatever it finds
there to free_balloon_pages() as page ranges.

Pass the received length to balloon_down() and drop a request that is
shorter than its fixed part, or whose range_count does not fit in the
bytes that were received. A dropped request is not acted upon and is
not answered, and the device state is left unchanged, as for any other
message the driver does not handle.

Fixes: 9aa8b50b2b3d ("Drivers: hv: Add Hyper-V balloon driver")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
Changes in v2:
- Split out of the v1 patch.
- Bound range_count by the received length and not by
  sizeof(recv_buffer), and reject a packet that is shorter than the
  fixed part of the request.
- Drop an invalid request without a response, instead of handling it
  as a request with no ranges.
- Keep range_count unsigned and ratelimit the warnings.

 drivers/hv/hv_balloon.c | 30 +++++++++++++++++++++++++-----
 1 file changed, 25 insertions(+), 5 deletions(-)

diff --git a/drivers/hv/hv_balloon.c b/drivers/hv/hv_balloon.c
index 39c1b793a8934..0ae00e784bab6 100644
--- a/drivers/hv/hv_balloon.c
+++ b/drivers/hv/hv_balloon.c
@@ -1340,14 +1340,34 @@ static void balloon_up(struct work_struct *dummy)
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
 
+	/*
+	 * The range array ends where the received packet ends. Drop a
+	 * request that is truncated or that claims more ranges than it
+	 * carries, without acting on any part of it.
+	 */
+	if (recvlen < sizeof(*req)) {
+		pr_warn_ratelimited("Unballoon request too short: %u bytes\n",
+				    recvlen);
+		return;
+	}
+
+	range_count = req->range_count;
+	if (range_count > (recvlen - sizeof(*req)) / sizeof(*range_array)) {
+		pr_warn_ratelimited("Unballoon request with %u ranges in %u bytes\n",
+				    range_count, recvlen);
+		return;
+	}
+
+	dm->state = DM_BALLOON_DOWN;
+
 	for (i = 0; i < range_count; i++) {
 		free_balloon_pages(dm, &range_array[i]);
 		complete(&dm_device.config_event);
@@ -1517,9 +1537,9 @@ static void balloon_onchannelcallback(void *context)
 				break;
 			}
 
-			dm->state = DM_BALLOON_DOWN;
 			balloon_down(dm,
-				     (struct dm_unballoon_request *)recv_buffer);
+				     (struct dm_unballoon_request *)recv_buffer,
+				     recvlen);
 			break;
 
 		case DM_MEM_HOT_ADD_REQUEST:
-- 
2.47.3

