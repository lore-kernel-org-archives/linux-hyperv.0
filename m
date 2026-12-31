Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798742625;
	b=CWTkBZ1wf+/vI+vOVpBkGe5ikFBdL4eVeyEyprbf0Dm8wDDsznBkZ/AgNPELs338qR9m
	 wZDjQf8a2/Fcd2qKhK4d2wmzXgnqlGOIrMgmO/9DPc7mfRjfgm1Q+S8IRmAOwsNOc9+3C
	 ukP7MvIInrd34lnuomKpuIQ/UgcvqB4ZJPBZuYq5d6hUqzGd8Ze5wYNhYGiaB4BaK5n0y
	 tYyAJHgnz5R1FK2Rvhv3DaG4xIhZZpTeGjA/IufxgWPlk6X0zBgodCStQ+R0rgXTjBkGA
	 wzHPxPJGQjUiMD69uMHOHHJaWHBSJEbbahAj9nCaUzNFilbcD8Eweno74bl5WuAmB/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798742625;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wPezw126E3Hvr6q02iS8uPMs9+B9dTMfJ/vJRUOrBUs=;
	b=vzXPj/SPDh97j1kKYI+3C8o3nSdV6H7pjqhpfFOSJo3dUt19pShPjti1nFvd8FL9wSap
	 0LtAsP2AzO1LjcfgGNAxkc/UBn7R3PkQhIFZdDMrAKLMosLUDGRdUxt7Wzh/aVxVziq6f
	 Sy24p6+lAHE+Sveyq12LAkCUulED62y1YbvfGU1lK3DQzIUlspRuxnyVjTcAUGKw4t9AA
	 7jegl9BMriQup8Y4kSeQPABXULJCipSr7HBEwbLFG+T/8UQ0Ge4nIsjBAxl5NCmyjgJDw
	 3ph9buRrGgSpZGCauaxCboNr0FEoJX8OhXnWYMhukEYRQmLSf++2vF0EpMF1SX1Ug3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SIWTiqqO;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7F3E606A683
	for <linux-hyperv@vger.kernel.org>; Thu, 31 Dec 2026 18:43:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7F3E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SIWTiqqO
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bf4c07bef1so384945e9.3
        for <linux-hyperv@vger.kernel.org>; Thu, 31 Dec 2026 10:43:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798742623; x=1799347423; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wPezw126E3Hvr6q02iS8uPMs9+B9dTMfJ/vJRUOrBUs=;
        b=SIWTiqqOEYdET2PMzp+P9R9zpcF8k8UqnNB4N9BXLsexcYgELmG18wyPo+1HMORvs7
         er8NpCYzoZzSu1PRi+Z4SLSxbfzqjOfLzIr1XGoOdBziGEs9BLN7HILD+5tcOawuWc8j
         z1ArdwWVdkvFcYCJoPITwBrEHccX+/eIXPGTlCPgT/LCyaqAwTbLl8xuCyBx3dbLSeE0
         jUWg9ZjcVncJhvf08GG/lV3ua8i3brdT4gQXo7avIXtfJlE/jAzOmGJ+yvD+/0Qa9tCG
         4btaJYNlmOGgWfSTXoEtuNLbO+PXBo2s7Oa63P/d7q7aazlFabq/ct8PC09hIA1yvgAM
         ISCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798742623; x=1799347423;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wPezw126E3Hvr6q02iS8uPMs9+B9dTMfJ/vJRUOrBUs=;
        b=DZHfD3gB8UQ8/ZmvcHNP4hWHow3XjqV1ihnrDcJh0mWIPShAxZzU+V8/ZS1DyT5EL5
         9/E9dPflcbf4Nk/aiFo7jygZQybTPkU/8RSehwLBZRwKaGwwRhqzDQlmRzZ9uW8ki45b
         FUPtSZ0z77dSqG0n1mKLZ1KKigM1HmicYmh7jct5MDZIpIhy83H+hTYnlO27FYVHu47i
         zpdByzJ9YYtPRorVWjHeDz+GGab3BCKDRkqbWOSx8vT4ixJ2fTEQskYeyzhTjP3LC11P
         HxkLBUwEL4VmHAjwsBPdzh9yNidN8ipHDolh5gg3EigOEL+IPfU42dkLzoGnouRDn1cv
         CE3Q==
X-Forwarded-Encrypted: i=1; AL+hErGoiwQWX97IR96Tzow7DoXwr09yTDY0iyb1CCkbkAfOMZWUl77j9mm58iqJLdNVS3Dx9o5C7QrLdCvlLow=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoO8XRcL427t+/sAEeEB162iJegXlOswvAAFqlu7HfnzVHC8ZL
	mGFcIwa52q9A4ZLPfXYzKyM7GC3VREkZltn68hGorMGEC/JGc2V0ScTRAtJo
X-Gm-Gg: AZFdTZcLDG7sK2sNBJ8r8gtkcBHy+iKG6JidOJYpqyVIriQOPOkY5rkUAajZ3xpOV+4
	De+1GQOqeyv3/bXF+AFQGNgpLWzyPeCaSSLq6eHVxzGBrfhCoVXCzqKfVdKIGUuH3wPwMimQlTB
	yjoWY0bBZ0OmkflwMyi9IABoJeyEPvNtZFD3zUv2ENoW0zLoGSpQaXNnXOOOoNdnw+YUjFG5AEa
	cl0t9EfEYR1Fa11xO/TcM+CP18Zke5lJBNhUph39MC3jdCCc3H0GV7vYUumP+oRv7k3UVCAsvSz
	mkoPGmKvwlvOvDtcMYRk10jufcJrhIlFCbIXNcd+x20MHAfR+o1yiH1JEf/ruJMoN8DCokPK5RY
	nf2ILha5snnGCHG0pHLn09WZYrY3O23CJyaHxufXRLUrCOzYtXYu+ZjmtDRJB3E+QyRKu2E8PiF
	sIpicy+Qtkm55DX+XDoDgjqzpNgggEgHTjlit3/8pRRGB+vGcBF4gA8MX/5bK3pJ7lHPUx0eZJE
	1aaZx8fsYtTlZd/YhweGmq9J8Cfos9/2HN+RzTpEEF77hkQCCBO9Td7owSoTwd2XvHbkDH5EHXl
	+lBYPEBcXVxuNXtIPjYC7HMiu/fYuW3ygPgQ
X-Received: by 2002:a05:600c:a00f:b0:4bf:3937:ab7 with SMTP id 5b1f17b1804b1-4bf39370c9cmr202015575e9.1.1798742623116;
        Thu, 31 Dec 2026 10:43:43 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm52434866f8f.29.2026.12.31.10.43.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 10:43:42 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>
Cc: "K . Y . Srinivasan" <kys@microsoft.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-hyperv@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH] Drivers: hv: hv_balloon: add validation for unballoon requests
Date: Thu, 31 Dec 2026 18:43:34 +0000
Message-ID: <20261231184334.4043747-1-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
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

free_balloon_pages() passes PFN values from DM_UNBALLOON_REQUEST
messages directly to pfn_to_page() without checking whether the
PFN is valid or whether the corresponding page was actually
ballooned. Add pfn_valid() and PageOffline() checks to reject
stale or out-of-range entries.

balloon_down() uses the range_count field as a loop bound without
verifying it against the receive buffer capacity. A range_count
larger than 510 (the maximum that fits in the 4096-byte static
recv_buffer) causes reads past the buffer. Cap range_count at
the receive buffer limit.

Fixes: 9aa8b50b2b3d ("Drivers: hv: Add Hyper-V balloon driver")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
 drivers/hv/hv_balloon.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/hv/hv_balloon.c b/drivers/hv/hv_balloon.c
index 39c1b793a8934..45aee7a9ad29a 100644
--- a/drivers/hv/hv_balloon.c
+++ b/drivers/hv/hv_balloon.c
@@ -1190,7 +1190,17 @@ static void free_balloon_pages(struct hv_dynmem_device *dm,
 	int i;
 
 	for (i = 0; i < num_pages; i++) {
+		if (!pfn_valid(i + start_frame)) {
+			pr_warn_once("Unballoon request contains invalid PFN: %llu\n",
+				     (unsigned long long)(i + start_frame));
+			continue;
+		}
 		pg = pfn_to_page(i + start_frame);
+		if (!PageOffline(pg)) {
+			pr_warn_once("Unballoon request for non-ballooned PFN: %llu\n",
+				     (unsigned long long)(i + start_frame));
+			continue;
+		}
 		__ClearPageOffline(pg);
 		__free_page(pg);
 		dm->num_pages_ballooned--;
@@ -1344,10 +1354,21 @@ static void balloon_down(struct hv_dynmem_device *dm,
 {
 	union dm_mem_page_range *range_array = req->range_array;
 	int range_count = req->range_count;
+	int max_ranges;
 	struct dm_unballoon_response resp;
 	int i;
 	unsigned int prev_pages_ballooned = dm->num_pages_ballooned;
 
+	max_ranges = (sizeof(recv_buffer) -
+		      sizeof(struct dm_unballoon_request)) /
+		     sizeof(union dm_mem_page_range);
+
+	if (range_count < 0 || range_count > max_ranges) {
+		pr_warn("Invalid unballoon range_count: %d (max %d)\n",
+			range_count, max_ranges);
+		range_count = 0;
+	}
+
 	for (i = 0; i < range_count; i++) {
 		free_balloon_pages(dm, &range_array[i]);
 		complete(&dm_device.config_event);
-- 
2.47.3

