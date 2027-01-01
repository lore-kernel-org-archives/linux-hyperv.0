Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798799047;
	b=UX+LxEQK0e7yhjKHN5XdJqfAXPGnUtanXdh5+RLdGj8zr73yNmLHSfPcQqPDhVpojFOA
	 agpJ5I8ubrlJjUQJPHlvRDibsBAtVT+kzp57Jl6KOoUSsVianSmquPbQK10cRlORejXvu
	 Zg6mUbVds4K9ZU8OFhb2TkekTGNb2TIyfj9qUK6QsmQYLV8NvsP6uvMOv0YhZgd77fEES
	 Z5GJCeZEHsN+AtYvp6+oMV2RFebl6eyPDTHcl/McrW/+4cdbgmMpmvaYf4Im4OWXImcw+
	 N0tF1sUEeOhbURqNrJOEkayv3GmkFcya284jYxIF5UrM+sdMjuMN1d1BzO5WyXYzZMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798799047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Gvt3SNPf98kcCgyyl4WtkLhXUo9eTbUZon74sVv5d3k=;
	b=fA1hlyaTS9C1+H0Wgcyq8YxB0kw5CvxLS0zVtp2sa3vd6DXdpk4FjuDmZAzInS6jYesx
	 GghIBlqzwCC8TZBhTqcCoRjc1+RepBwue852sX9fidk/ux39djWXzF/eamqknrIAaLi5p
	 zB7hDlmyzXA/CDDMMdr4IgBYVq2x10vkCkLHMPsxCq+RtDoci+PV7fIomp3o43BOL1dS2
	 5gi64m/Nek4X9jqB4BcINHYMNMXDIl21PxQVAhQyDbrkAxe2EjzADfezXh2ZwpeHN0iOc
	 XvyYjlZyGnLMk4m5rY7HYe088/7r+cJCBNC+5gDoEdD/DP8KsLmPxK54KFhfRfVrMLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CHEcRLhr;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47F8B606A683
	for <linux-hyperv@vger.kernel.org>; Fri,  1 Jan 2027 10:24:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47F8B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CHEcRLhr
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4f16b711e33so2974001f8f.2
        for <linux-hyperv@vger.kernel.org>; Fri, 01 Jan 2027 02:24:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798799045; x=1799403845; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gvt3SNPf98kcCgyyl4WtkLhXUo9eTbUZon74sVv5d3k=;
        b=CHEcRLhrMQYSj+Lhy/Mh0/oGvu8gG6sGGHkhUsLwG7ORkYhGzpbXlwJWrYWPH90T+c
         Jp0/010FGXYSedsA8ZdRCVlUtkeSNLEwZNwnyFyOwN60lGn2JO5ENKK+RYwTkbChNyFN
         Xz4lnGo7SxWbDFX4DTIpMfrbDY10j2pWVdvWuuxsS7qV7Zwd7s9leLOPrj6GjG0FlLqQ
         PqB+q8xwnSTY2k2WbSB9f8NdhKqHusZiLcLSWC3E2KHXSU83rCUZ9vFQa1FWn1xx1ZT0
         iq2Cs9ejigM7jOfD+OB8+GzCVCymAEaCeZh4w09CP9Bx2eQK5/0TOazxn22rjy2Ud3lS
         FANA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798799045; x=1799403845;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gvt3SNPf98kcCgyyl4WtkLhXUo9eTbUZon74sVv5d3k=;
        b=1k2AQmXmqlNv/idVh4IiWmXub2gEfB0QQav3qnwGOky/UNd5bH0ts/pCj665pu/dnC
         OdnEZ+T4LIR+L+RdaDykDsjDt9tnFOPFTy+dLJ3784Tmg5m2gS5wiw/nkAdUkmFcVUTz
         F8xF/so0K5Q3OAi6/akF4X3Nsiyq1KX7crmv1ucOT8r0W1vrVV5w2gzgw085U4oS2M0B
         3BmLA456QNzQJXPldtUbDdpaz6QGiCHkDkbLq+QDdX+UDqszVncFUHE0ed+Qxv2JbxS7
         O9/1jikwmYBMJd970U0YjuzsUGz0q5A63AM4/E1PiN0wn75SAQCWPej5PMiiwwkqwyB3
         jb2g==
X-Forwarded-Encrypted: i=1; AL+hErG/U9Fa2HBgkRtC8cd76mSRdBs7tMxaN+c2M2gfLBrnRh/+2n6B3WAI4vbH6O+vDU/1SBv+e+ElR/eDG0k=@vger.kernel.org
X-Gm-Message-State: AB4q+uENfJ1KoSPOga6D8jCzBPVmhN67+iENSA/vus4ghTFiAQLzHSLC
	pF6r1siJC2d8wzupe/Zs1X6Ag6uxysvHnVI9wYcYAWlvwRwqUkMvQ1B8r23H
X-Gm-Gg: AZFdTZetEZJ6UuR3v1QnhbH+izXfEx/c99+9Ye9KblGkOwAeWmxpU5sG+JGOKNq4V03
	NzDRaJmxtFCcE+KgRh1SpKMHKuqftKEh9XkVC2pFco+pnlseqtCo60YBgwG8iGeqjIM2avLYgWf
	eZwsbg6G1FxtLId7I7anjAwWuvT3o52ud9w3zObdNrlWiOT9dX88aMaS/yJcj/SENX9r1fFWnMD
	LsznkX7qgA+dZl3EBBApL7+fcFs84Ga/LVsuJKotHw27Vp3pRezOR6LKgsnZTx7fR6GbPvZrH+J
	cQE55NutFgKXZUFUKHwlSb9AflMq539KR0ynpon1pEw0z6Z8MvoL0sxfmj7vYervoVwbVxebq7D
	NApO3upFAl+0N85v+iqGEdwd+hFEo8T9BhICqmqtJKK6x85c98nQIvqR13RzNd9/l9qu3y4QwQ8
	chOJU4QfBkC+jmUPcdgonit4ND+KNcMNooh3cUKHyHU1sdJ9tp3AsaWeuoi51uDUH4hZyPBh5e2
	fUUWxEuQjRD9+MGnykwsoISSsBhaet4i4dYGot2csJT50NUixv+uw5ndSELquN6G6/PRaORKVUt
	D5t326UQLk2zaUTOTicrFe1X0TMycSH8tA/lb22IY9HosoePnZTGIR4GsA==
X-Received: by 2002:a05:600c:800e:b0:4bc:3ac9:31f1 with SMTP id 5b1f17b1804b1-4bdcf8ecfb2mr427345925e9.33.1798799044567;
        Fri, 01 Jan 2027 02:24:04 -0800 (PST)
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
Subject: [PATCH v2 0/2] Drivers: hv: hv_balloon: validate unballoon requests
Date: Fri,  1 Jan 2027 10:23:53 +0000
Message-ID: <20270101102355.1971008-1-tristmd@gmail.com>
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

The v1 patch added pfn_valid() and PageOffline() checks to
free_balloon_pages() and a range_count bound to balloon_down(). The
automated review of v1 showed that neither was sufficient, so this
version reworks both and splits them in two patches.

Patch 1 bounds range_count by the length of the received packet and
drops a request that does not fit, instead of walking range_array
beyond what was received.

Patch 2 makes free_balloon_pages() free only pages that
alloc_balloon_pages() handed to the host. Ballooned pages get a tag in
page->private at inflate time; on unballoon the page is looked up with
pfn_to_online_page() and is freed only if it is PageOffline and has the
tag, with the test and the update done under ha_lock. Processing stops
at the first page that does not qualify.

balloon_down() runs in the channel tasklet and cannot take
mem_hotplug_lock, which is why the lookup uses pfn_to_online_page()
and not more than that.

A request that fails either check is dropped without a
DM_UNBALLOON_RESPONSE, since the response has no status field. I would
appreciate feedback on whether this is the preferred behavior.

Testing: both patches were backported to 6.12.117 and run in a Debian
guest on Windows Server 2025 Hyper-V with Dynamic Memory enabled. Two
balloon/unballoon cycles driven by memory demand in the guest,
including a memory hot-add, returned 687104 pages over 12 unballoon
requests with no request rejected. The rejection paths were exercised
with a debugfs hook that is not part of this series and that passes a
synthetic request to balloon_down(): short packet, range_count larger
than the packet, PFN of a page in use, PFN without a memmap, and a
range with the maximum page count. All were dropped and no page was
freed. On current mainline the series is compile-tested on x86_64 and
i386 with W=1.

v1: https://lore.kernel.org/linux-hyperv/20261231184334.4043747-1-tristmd@gmail.com/

Tristan Madani (2):
  Drivers: hv: hv_balloon: validate the length of unballoon requests
  Drivers: hv: hv_balloon: only free ballooned pages on unballoon

 drivers/hv/hv_balloon.c | 109 ++++++++++++++++++++++++++++++++++------
 1 file changed, 93 insertions(+), 16 deletions(-)


base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
-- 
2.47.3

