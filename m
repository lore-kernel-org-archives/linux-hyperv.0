Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796521364;
	b=Syb1Hl0imGvVZ3TG3XsbvRhBn+Pvv//t91grk1Yi/mJRq2pk2CsuPektIhgvQdi99/Cq
	 6iYmNQNwi4m83djNjm2xzLR9IfkM8qnhbHJObI5dyR/FDSCtcnb3wrgitxtnMoEWxV+ES
	 AnJklFbHGjjDKEotr3/CXSC4w/p4TIE/qkbhp101OXbfZ7NGE7D3+xpLrYwUNbdop8GbW
	 +DDa9q8F6qufWT6z8jduf8GVTixV5s/8ABfmX/vR1u38c8jYOVGir3VH/8pf/x1CjISZG
	 v4nXyWesWgj2R4gF6fmZidXkw5LgRqLCkFaGwCIjmiU7CWJUuT9+zyfBL/pyOidSv6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796521364;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=+ZLDqulUhVA9vB9AF5ODfdEo+LknxK9PhFY/ZX9ygxc=;
	b=Xu0XjWQclQS5a/V47vef/OhAobfzb2LtyRh00O94Jpg0zj6kgeu0wKHqJtVx1s0fbUhj
	 dzOUJLXtiDTJD25JycQFf9tBhzaqxjYBvTMDTK34q2wi4MEFOVizN+pmPV7YMInNLenEg
	 NPB8fI2f/3X4DIt9fTgbNQlLAPWAnW4N/EtIy6MlMDEDRGgkvs1e4IDjr06DjOhQ/2xB+
	 eo8Dn4nOaMb+91SA0MEwxdU+AUoEaq33Tv6CQ5njQRARF6DINLFpiajHqc5Il3aRr2m1a
	 6R5oiDowVmUonjwyON6V9t8eui/OZycPaamKYw0rI2H09YDR0xlwfD1ku/kuE2t87eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=StRefwrS;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AE5A606A322;
	Sun,  6 Dec 2026 01:42:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AE5A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=StRefwrS
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 6fdb36b5f;
	Sun, 6 Dec 2026 09:42:40 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: haiyangz@microsoft.com
Cc: wei.liu@kernel.org,
	decui@microsoft.com,
	lpieralisi@kernel.org,
	kwilczynski@kernel.org,
	mani@kernel.org,
	robh@kernel.org,
	bhelgaas@google.com,
	jakeo@microsoft.com,
	linux-hyperv@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] PCI: hv: Fix potential MMIO leak on bridge window allocation failure
Date: Sun,  6 Dec 2026 09:42:39 +0800
Message-Id: <20261206014239.3413261-1-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-HM-Tid: 0aa249047be303a2kunmf18ed43698ac2
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaGkMeVkpPQx5MTUtKSE8dTVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlLVUtVS1VLWQ
	Y+
DKIM-Signature: a=rsa-sha256;
	b=StRefwrSSz+Xr9WD8gwb0NUfDKx1Do8Y7TT61CEmcb1GZtl3SMzbL/15/zAtc7KNSoP5y9Pkgvh1n0c2nNYqz05uwKsax625VlJNBDpm/ZerHRXqYp23BXQ4JCiUJRG7assdp5DocLaKlcd/0JR5dwJlowhPZRVvFX2un3sDKkM=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=+ZLDqulUhVA9vB9AF5ODfdEo+LknxK9PhFY/ZX9ygxc=;
	h=date:mime-version:subject:message-id:from;

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

The low MMIO resource has IORESOURCE_BUSY cleared when it becomes a
bridge window. If high MMIO allocation then fails, vmbus_free_mmio()
cannot release that resource because release_mem_region() requires
the busy flag.

Restore the flag before rollback, as the normal teardown does.

This issue was found by our static analysis tool under development.

Fixes: 4daace0d8ce8 ("PCI: hv: Add paravirtual PCI front-end for Microsoft Hyper-V VMs")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/pci/controller/pci-hyperv.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pci/controller/pci-hyperv.c b/drivers/pci/controller/pci-hyperv.c
index 89816a2..5344e4a 100644
--- a/drivers/pci/controller/pci-hyperv.c
+++ b/drivers/pci/controller/pci-hyperv.c
@@ -3390,6 +3390,7 @@ static int hv_pci_allocate_bridge_windows(struct hv_pcibus_device *hbus)
 
 release_low_mmio:
 	if (hbus->low_mmio_res) {
+		hbus->low_mmio_res->flags |= IORESOURCE_BUSY;
 		vmbus_free_mmio(hbus->low_mmio_res->start,
 				resource_size(hbus->low_mmio_res));
 	}

base-commit: 24a19b953e2a3d0ea5a8c4951a0ab8f32720c907
-- 
2.53.0

