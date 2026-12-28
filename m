Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798449191;
	b=tTAL6pmc+SrJKV2MgsagpCpwBACXczPzP20S8jVFXJkO++gynuyCHWjCEw/SL8OvXjLl
	 2GIv181N0qmRKj/jD9Oa6FTBE7RHfEoc0hgVnAYC/Iljr4bLeQEeOcZJmiTyWvy05ubwm
	 no1PobtiKiHolcEkr9z8A1iS8fLlNGNBWkit+7Kq69W/X1G37YVM3FbCCFx1FEb1xirPY
	 D6vQc3SwHYRELUbBK884HaMGOYIAGB4NHOXmypihXyYXMDkQFcuBQ6goLB9aFqTul/bnE
	 btaj3jG9kOwT/lF76L2PGfvH2JAtPw2YXaTiz7WpAWfptfmsIdpWf5+NzoXEfSUgNJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798449191;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-CM-DELIVERINFO:X-Coremail-Antispam;
	bh=I0ZHEbE8ESCFRv3gw7dh+6XhDVfQLdyKCRH2txWTT8c=;
	b=3EThjPDLh9h39aB3QurUrHL8F3GsNwYmwz2WttxoGXdUBOSGAbIEmX8rBo/SozWh9HlY
	 NgQYPin15WerQ6sOODXbzzoTPlrq0RjnEyju2qvdroIe38BVE/w1L/HZmg11kIFkiE3J0
	 q26ndzSC30FVvUSRKhCrukRmKXM8qVgaNNUJsic/BHeX8VAnd9zIS1y+r2JX5TBYXwbQS
	 LyVQoXREG88/QwAIJ/Mj9wwNhWbBt5iUY2jHrG4GRbLObyWJYHxFzBYwuRRIFosePFBT5
	 VB5Riy3W0qVE2RsyidTbdLiqRPNIezXjC6i192NNGUh6SzgQiCJz5/Y4vxJD7iu7tLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=zju.edu.cn;
	spf=pass smtp.mailfrom=zju.edu.cn;
	dkim=pass header.d=zju.edu.cn header.i=@zju.edu.cn header.a=rsa-sha256 header.s=gw2610 header.b=WTvNHqGE;
	dkim=pass header.d=zju.edu.cn header.i=@zju.edu.cn header.a=rsa-sha256 header.s=cm2610 header.b=WiOQdDfv;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3B125606A31F;
	Mon, 28 Dec 2026 09:13:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B125606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=zju.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zju.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=zju.edu.cn header.i=@zju.edu.cn header.a=rsa-sha256 header.s=gw2610 header.b=WTvNHqGE;
	dkim=pass (2048-bit key, unprotected) header.d=zju.edu.cn header.i=@zju.edu.cn header.a=rsa-sha256 header.s=cm2610 header.b=WiOQdDfv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=zju.edu.cn; s=gw2610; h=Received:DKIM-Signature:Received:From:
	To:Cc:Subject:Date:Message-ID:MIME-Version:
	Content-Transfer-Encoding; bh=I0ZHEbE8ESCFRv3gw7dh+6XhDVfQLdyKCR
	H2txWTT8c=; b=WTvNHqGEkUiTItQcvXN3/bFUgh/X1vw+RJY1SVdLz2ummHjTzH
	Fcx5l0E91Kl+Mh75IcgEmbOeQdM05sQgj7OSsxd+nQrGLf0PVzdXGqIh0lEV2acX
	HRdYnxRjw4jpkerpNXDn+ay82nJg7HLil7rL7vhtt4GJ6L8KjxV1l/djo=
Received: from zju.edu.cn (unknown [10.98.66.117])
	by mtasvr (Coremail) with SMTP id _____wCXQz0WKDJrWUaRAg--.61S3;
	Mon, 28 Dec 2026 17:12:55 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=zju.edu.cn; s=cm2610; h=From:To:Subject:Date:Message-ID; bh=I0
	ZHEbE8ESCFRv3gw7dh+6XhDVfQLdyKCRH2txWTT8c=; b=WiOQdDfvNWvkYcKp81
	kuHbOQQJfGVV2Ce1dQxOFcn6mwL4rX+3q6DonCVECaRP+7sHzVOsMgVqgg+3+346
	sfZ1m9FQIskUWJuMl7jUSxacMsc1OkNzf1C6toEptQD3O3JwmlkhJkERFxDmMX4a
	3fx2AOju7tKoeI9+dsRxLg6wepOTU4tyCgHpEkqcj3mz1rNNDpWD2wl9CDuTZGs3
	9Ooyp5/eICdmKA3e+xPAa8ovTxCfdTWwAzphsSn10H1NvLMJ1JpRcc37ygzzfGdg
	V9Yy2LQfEOjpm3xS0p8JH9xxJOFB3mcbmnJj3A5NExfzVubYRYvwzkaZTaIEW3iM
	ChUQ==
Received: from ubuntu (unknown [10.98.66.117])
	by mail-app3 (Coremail) with UTF8SMTPA id zS_KCgCXN6IUKDJr6N0kAg--.56757S2;
	Mon, 28 Dec 2026 17:12:53 +0800 (CST)
From: Fan Wu <fanwu01@zju.edu.cn>
To: netdev@vger.kernel.org
Cc: kys@microsoft.com,
	haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	longli@microsoft.com,
	ernis@linux.microsoft.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-hyperv@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	songl@zju.edu.cn,
	Fan Wu <fanwu01@zju.edu.cn>
Subject: [PATCH net v6] net: mana: fix reset work race with device removal
Date: Mon, 28 Dec 2026 09:12:31 +0000
Message-ID: <20261228091231.186408-1-fanwu01@zju.edu.cn>
X-Mailer: git-send-email 2.56.0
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
X-CM-TRANSID:zS_KCgCXN6IUKDJr6N0kAg--.56757S2
X-CM-SenderInfo: qrstjiaswqq6lmxovvfxof0/
X-CM-DELIVERINFO: =?B?n4yFKwXKKxbFmtjJiESix3B1w3vZ3A9ovKVTomAyoQazvoRs/NHSP8GI2EvgeEEW7R
	sfnbfYAegEspJ+qccDMUwRutszkDrAFGPw+scUK2PgIVhSVIK2+i7Od2JpLpG6+pwmTyxs
	Mh4eFnJAYDyB6DTb6Cyp9E6mavGmQbzmcFsnzP86
X-Coremail-Antispam: 1Uk129KBj9fXoWfWrykJryftF15CF18CryUArc_yoW5Xw1fAo
	WfXrsxXw48J34UC3yxtry8JFW3XFWv9asYgF1F9FsrZF1kX3WY934UGw13A3WrWr1Fk342
	v34fXwn7uFWDtrnrl-sFpf9Il3svdjkaLaAFLSUrUUUUUb8apTn2vfkv8UJUUUU8wcxFpf
	9Il3svdxBIdaVrn0xqx4xG64xvF2IEw4CE5I8CrVC2j2Jv73VFW2AGmfu7bjvjm3AaLaJ3
	UjIYCTnIWjp_UUUOj7kC6x804xWl14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI
	8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC6xCI17AI4xWl84x0c7CEw4AK67xG
	Y2AK021l84ACjcxK6xIIjxv20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14
	v26r4UJVWxJr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAF
	wI0_GcCE3s1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjx
	CEc2xF0cIa020Ex4CE44I27wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAF
	wI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0x
	vY0x0EwIxGrwACjcxG0xvY0x0EwIxGrVCF72vEw4AK0wACI402YVCY1x02628vn2kIc2xK
	xwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r
	1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_GFv_WrylIxkGc2Ij
	64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr
	0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF
	0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07jbo7NUUUUU=

Reset work can outlive the GDMA context when a MANA device is removed.
Ejecting an Azure MANA Direct device during reset also lets remove and
reset tear down the same hardware channel. This caused a NULL pointer
dereference in mana_gd_destroy_queue().

Hold a reference to the context for each queued reset. Block new service
work and drain the active reset before tearing down the device.

If recovery needs a PCI rescan, check the binding and call kill_device()
under the device lock. Detach before taking the rescan lock because
SR-IOV teardown can take that lock. If VFs are active, resume removal
when they are disabled. Limit FPGA recovery to the affected function.

Fixes: fbe346ce9d62 ("net: mana: Handle Reset Request from MANA NIC")
Cc: stable@vger.kernel.org
Assisted-by: Codex:gpt-6.2
Co-developed-by: Song Li <songl@zju.edu.cn>
Signed-off-by: Song Li <songl@zju.edu.cn>
Signed-off-by: Fan Wu <fanwu01@zju.edu.cn>
---
Changes in v6:
- Hold a GDMA context reference across service work and drain it on teardown.
- Recheck the PCI binding before removal, including after probe failure.
- Resume deferred PCI removal when VFs are disabled.
- Handle resets received during probe on PCI and CDX.

Link: https://lore.kernel.org/netdev/20260927105243.592348-1-fanwu01@zju.edu.cn/
 .../net/ethernet/microsoft/mana/gdma_cdx.c    |  18 +-
 .../net/ethernet/microsoft/mana/gdma_main.c   |  92 ++++-
 .../net/ethernet/microsoft/mana/gdma_pci.c    | 362 +++++++++++++++---
 drivers/net/ethernet/microsoft/mana/mana_en.c |  20 +-
 include/net/mana/gdma.h                       |  47 ++-
 5 files changed, 450 insertions(+), 89 deletions(-)

diff --git a/drivers/net/ethernet/microsoft/mana/gdma_cdx.c b/drivers/net/ethernet/microsoft/mana/gdma_cdx.c
index 0d01e3d2f..e6e29697a 100644
--- a/drivers/net/ethernet/microsoft/mana/gdma_cdx.c
+++ b/drivers/net/ethernet/microsoft/mana/gdma_cdx.c
@@ -221,6 +221,10 @@ static int mana_cdx_gd_probe(struct cdx_device *cdx_dev)
 
 	mutex_init(&gc->eq_test_event_mutex);
 	mutex_init(&gc->gic_mutex);
+	kref_init(&gc->kref);
+	spin_lock_init(&gc->serv_lock);
+	init_waitqueue_head(&gc->serv_waitq);
+	gc->serv_state = MANA_SERV_PROBING;
 	dev_set_drvdata(&cdx_dev->dev, gc);
 	gc->bar0_pa = cdx_resource_start(cdx_dev, 0);
 	gc->bar0_size = cdx_resource_len(cdx_dev, 0);
@@ -259,10 +263,14 @@ static int mana_cdx_gd_probe(struct cdx_device *cdx_dev)
 	if (err)
 		goto remove_mana;
 
-	/* If a hardware reset event arrived over HWC during probe, roll back:
-	 * the device state the rest of probe observed is no longer valid.
+	/* If a hardware reset event arrived over HWC during probe, roll
+	 * back: the device state the rest of probe observed is no longer
+	 * valid.  The probe tail publishes the admission outcome (or the
+	 * terminal rollback state) in the same serv_lock section that
+	 * read the latch.  This bus provides no service path, so a
+	 * latched event here only forces the rollback.
 	 */
-	if (test_and_set_bit(GC_PROBE_SUCCEEDED, &gc->flags)) {
+	if (mana_service_probe_complete(gc)) {
 		err = -EPROTO;
 		goto remove_rdma;
 	}
@@ -279,7 +287,7 @@ static int mana_cdx_gd_probe(struct cdx_device *cdx_dev)
 	iounmap(bar0_va);
 free_gc:
 	dev_set_drvdata(&cdx_dev->dev, NULL);
-	vfree(gc);
+	mana_service_put(gc);
 clear_master:
 	cdx_clear_master(cdx_dev);
 	return err;
@@ -298,7 +306,7 @@ static int mana_cdx_gd_remove(struct cdx_device *cdx_dev)
 	iounmap(gc->bar0_va);
 
 	dev_set_drvdata(&cdx_dev->dev, NULL);
-	vfree(gc);
+	mana_service_put(gc);
 	return 0;
 }
 
diff --git a/drivers/net/ethernet/microsoft/mana/gdma_main.c b/drivers/net/ethernet/microsoft/mana/gdma_main.c
index 0e352d63d..56a63c914 100644
--- a/drivers/net/ethernet/microsoft/mana/gdma_main.c
+++ b/drivers/net/ethernet/microsoft/mana/gdma_main.c
@@ -676,6 +676,85 @@ int mana_schedule_serv_work(struct gdma_context *gc, enum gdma_eqe_type type)
 
 	return gc->bus_ops->schedule_serv_work(gc, type);
 }
+EXPORT_SYMBOL_NS(mana_schedule_serv_work, "NET_MANA");
+
+static void mana_gd_release_gc(struct kref *kref)
+{
+	vfree(container_of(kref, struct gdma_context, kref));
+}
+
+/*
+ * mana_service_put - drop a gc service reference.  Only the teardown
+ * owner (after drvdata is NULL) and the worker's epilogue (as its last
+ * gc access) may drop the final reference.
+ */
+void mana_service_put(struct gdma_context *gc)
+{
+	kref_put(&gc->kref, mana_gd_release_gc);
+}
+EXPORT_SYMBOL_NS(mana_service_put, "NET_MANA");
+
+/*
+ * mana_service_probe_complete - publish the probe's admission outcome
+ * from the transport probe tail: LIVE, or the terminal DEAD when an
+ * EQE latched PROBE_LATCHED, in the same serv_lock section that read
+ * the latch.  Returns true when the probe must roll back.
+ */
+bool mana_service_probe_complete(struct gdma_context *gc)
+{
+	unsigned long flags;
+	bool rollback;
+
+	spin_lock_irqsave(&gc->serv_lock, flags);
+	rollback = gc->serv_state == MANA_SERV_PROBE_LATCHED;
+	gc->serv_state = rollback ? MANA_SERV_DEAD : MANA_SERV_LIVE;
+	spin_unlock_irqrestore(&gc->serv_lock, flags);
+
+	return rollback;
+}
+EXPORT_SYMBOL_NS(mana_service_probe_complete, "NET_MANA");
+
+/*
+ * mana_service_active - true while driver-level recovery actions must
+ * hold off: a cycle is in flight, owns its PCI tail, or the gc is not
+ * fully probed and living.
+ */
+bool mana_service_active(struct gdma_context *gc)
+{
+	unsigned long flags;
+	bool active;
+
+	spin_lock_irqsave(&gc->serv_lock, flags);
+	active = gc->serv_state != MANA_SERV_LIVE || gc->serv_in_flight ||
+		 gc->serv_pci_owner != MANA_SERV_PCI_NONE;
+	spin_unlock_irqrestore(&gc->serv_lock, flags);
+
+	return active;
+}
+
+/* An event during probe latches PROBE_LATCHED; the probe tail
+ * decides its fate in the same lock section.
+ */
+static void mana_service_eqe_event(struct gdma_context *gc,
+				   enum gdma_eqe_type type)
+{
+	unsigned long flags;
+	bool latched = false;
+
+	spin_lock_irqsave(&gc->serv_lock, flags);
+	if (gc->serv_state == MANA_SERV_PROBING) {
+		gc->serv_state = MANA_SERV_PROBE_LATCHED;
+		latched = true;
+	}
+	spin_unlock_irqrestore(&gc->serv_lock, flags);
+
+	if (latched) {
+		dev_info(gc->dev, "Service is to be processed in probe\n");
+		return;
+	}
+
+	mana_schedule_serv_work(gc, type);
+}
 
 /* The servicing workqueue is owned by the GDMA core because the queueing
  * sites live here and in mana_en.c, which every transport shares. Each bus
@@ -843,18 +922,7 @@ static void mana_gd_process_eqe(struct gdma_queue *eq)
 	case GDMA_EQE_HWC_FPGA_RECONFIG:
 	case GDMA_EQE_HWC_RESET_REQUEST:
 		dev_info(gc->dev, "Recv MANA service type:%d\n", type);
-
-		if (!test_and_set_bit(GC_PROBE_SUCCEEDED, &gc->flags)) {
-			/*
-			 * Device is in probe and we received a hardware reset
-			 * event, the probe function will detect that the flag
-			 * has changed and perform service procedure.
-			 */
-			dev_info(gc->dev,
-				 "Service is to be processed in probe\n");
-			break;
-		}
-		mana_schedule_serv_work(gc, type);
+		mana_service_eqe_event(gc, type);
 		break;
 
 	default:
diff --git a/drivers/net/ethernet/microsoft/mana/gdma_pci.c b/drivers/net/ethernet/microsoft/mana/gdma_pci.c
index d74293e8b..bf5ff1c80 100644
--- a/drivers/net/ethernet/microsoft/mana/gdma_pci.c
+++ b/drivers/net/ethernet/microsoft/mana/gdma_pci.c
@@ -33,69 +33,145 @@ static struct mana_dev_recovery_work {
 
 static int mana_gd_suspend(struct pci_dev *pdev, pm_message_t state);
 static int mana_gd_resume(struct pci_dev *pdev);
+static struct pci_driver mana_driver;
 
 #define MANA_SERVICE_PERIOD 10
 
-static void mana_serv_rescan(struct pci_dev *pdev)
+/* Retire a non-removing exit.  Wake under the lock: the waitqueue head
+ * lives in gc.
+ */
+static void mana_service_cycle_gc_done(struct gdma_context *gc)
 {
-	struct pci_bus *parent;
+	unsigned long flags;
 
-	pci_lock_rescan_remove();
+	spin_lock_irqsave(&gc->serv_lock, flags);
+	gc->serv_in_flight = false;
+	wake_up(&gc->serv_waitq);
+	spin_unlock_irqrestore(&gc->serv_lock, flags);
+}
 
-	parent = pdev->bus;
-	if (!parent) {
-		dev_err(&pdev->dev, "MANA service: no parent bus\n");
-		goto out;
-	}
+/* Close admission and drain an in-flight cycle.  A SERVICE claim is
+ * kept only when this task is the executing cycle (gc->serv_worker);
+ * any other task is an external teardown and revokes it.
+ */
+static void mana_service_quiesce(struct gdma_context *gc)
+{
+	unsigned long flags;
 
-	pci_stop_and_remove_bus_device(pdev);
-	pci_rescan_bus(parent);
+	spin_lock_irqsave(&gc->serv_lock, flags);
+	gc->serv_state = MANA_SERV_DEAD;
 
-out:
-	pci_unlock_rescan_remove();
-}
+	if (gc->serv_pci_owner != MANA_SERV_PCI_SERVICE ||
+	    current != gc->serv_worker)
+		WRITE_ONCE(gc->serv_pci_owner, MANA_SERV_PCI_ABORTED);
 
-static void mana_serv_fpga(struct pci_dev *pdev)
-{
-	struct pci_bus *bus, *parent;
+	spin_unlock_irqrestore(&gc->serv_lock, flags);
 
-	pci_lock_rescan_remove();
+	wait_event(gc->serv_waitq, !READ_ONCE(gc->serv_in_flight));
+}
 
-	bus = pdev->bus;
-	if (!bus) {
-		dev_err(&pdev->dev, "MANA service: no bus\n");
-		goto out;
+/* Retire the cycle and claim the PCI tail in one serv_lock section (a
+ * second cycle admitted in between would race this tail's teardown).
+ * Only serv_lock: a teardown waiting for the retire may already hold
+ * the device lock.
+ */
+static bool mana_service_claim_pci_tail(struct gdma_context *gc)
+{
+	unsigned long flags;
+	bool claimed = false;
+
+	/* Skip the lock if teardown already revoked the claim. */
+	if (smp_load_acquire(&gc->serv_pci_owner) != MANA_SERV_PCI_NONE)
+		return false;
+
+	spin_lock_irqsave(&gc->serv_lock, flags);
+	if (gc->serv_state == MANA_SERV_LIVE &&
+	    gc->serv_pci_owner == MANA_SERV_PCI_NONE) {
+		WRITE_ONCE(gc->serv_pci_owner, MANA_SERV_PCI_SERVICE);
+		gc->serv_in_flight = false;
+		wake_up(&gc->serv_waitq);
+		claimed = true;
 	}
+	spin_unlock_irqrestore(&gc->serv_lock, flags);
 
-	parent = bus->parent;
-	if (!parent) {
-		dev_err(&pdev->dev, "MANA service: no parent bus\n");
-		goto out;
-	}
+	return claimed;
+}
 
-	pci_stop_and_remove_bus_device(bus->self);
+static bool mana_serv_claim_driverless_device(struct pci_dev *pdev)
+{
+	bool claimed = false;
 
-	msleep(MANA_SERVICE_PERIOD * 1000);
+	device_lock(&pdev->dev);
+	if (device_is_registered(&pdev->dev) && !pdev->driver &&
+	    !pci_get_drvdata(pdev) && pdev->bus)
+		claimed = kill_device(&pdev->dev);
+	device_unlock(&pdev->dev);
 
-	pci_rescan_bus(parent);
+	return claimed;
+}
 
-out:
+/* Detach before taking the rescan lock: MANA remove disables SR-IOV,
+ * which takes that lock itself.  Nothing can rebind after kill_device().
+ */
+static void mana_serv_rescan(struct pci_dev *pdev, struct gdma_context *gc,
+			     bool fpga)
+{
+	struct pci_bus *bus;
+	unsigned long flags;
+	bool claimed = false;
+
+	device_lock(&pdev->dev);
+	spin_lock_irqsave(&gc->serv_lock, flags);
+	if (gc->serv_pci_owner != MANA_SERV_PCI_SERVICE)
+		goto unlock;
+
+	if (!device_is_registered(&pdev->dev) || pdev->driver != &mana_driver ||
+	    pci_get_drvdata(pdev) != gc || !pdev->bus) {
+		gc->serv_pci_owner = MANA_SERV_PCI_NONE;
+	} else if (pci_num_vf(pdev)) {
+		/* The VF-disable callback holds this same device lock. */
+		gc->serv_tail_fpga = fpga;
+		gc->serv_pci_owner = MANA_SERV_PCI_WAIT_VFS;
+	} else if (kill_device(&pdev->dev)) {
+		gc->serv_worker = current;
+		claimed = true;
+	} else {
+		gc->serv_pci_owner = MANA_SERV_PCI_ABORTED;
+	}
+unlock:
+	spin_unlock_irqrestore(&gc->serv_lock, flags);
+	device_unlock(&pdev->dev);
+	if (!claimed)
+		return;
+
+	device_release_driver(&pdev->dev);
+	pci_lock_rescan_remove();
+	if (device_is_registered(&pdev->dev)) {
+		bus = pdev->bus;
+		pci_stop_and_remove_bus_device(pdev);
+		if (fpga)
+			msleep(MANA_SERVICE_PERIOD * 1000);
+		if (READ_ONCE(gc->serv_pci_owner) == MANA_SERV_PCI_SERVICE &&
+		    system_state == SYSTEM_RUNNING)
+			pci_rescan_bus(bus);
+	}
 	pci_unlock_rescan_remove();
 }
 
-static void mana_serv_reset(struct pci_dev *pdev)
+static void mana_serv_remove_function(struct pci_dev *pdev,
+				      struct gdma_context *gc, bool fpga)
+{
+	if (mana_service_claim_pci_tail(gc))
+		mana_serv_rescan(pdev, gc, fpga);
+	else
+		mana_service_cycle_gc_done(gc);
+}
+
+static void mana_serv_reset(struct pci_dev *pdev, struct gdma_context *gc)
 {
-	struct gdma_context *gc = pci_get_drvdata(pdev);
 	struct hw_channel_context *hwc;
 	int ret;
 
-	if (!gc) {
-		/* Perform PCI rescan on device if GC is not set up */
-		dev_err(&pdev->dev, "MANA service: GC not setup, rescanning\n");
-		mana_serv_rescan(pdev);
-		return;
-	}
-
 	hwc = gc->hwc.driver_data;
 	if (!hwc) {
 		dev_err(&pdev->dev, "MANA service: no HWC\n");
@@ -113,9 +189,11 @@ static void mana_serv_reset(struct pci_dev *pdev)
 
 	ret = mana_gd_resume(pdev);
 	if (ret == -ETIMEDOUT || ret == -EPROTO) {
-		/* Perform PCI rescan on device if we failed on HWC */
+		/* A rejected claim must still retire, or the teardown
+		 * would wait for this cycle forever.
+		 */
 		dev_err(&pdev->dev, "MANA service: resume failed, rescanning\n");
-		mana_serv_rescan(pdev);
+		mana_serv_remove_function(pdev, gc, false);
 		return;
 	}
 
@@ -125,26 +203,78 @@ static void mana_serv_reset(struct pci_dev *pdev)
 		dev_info(&pdev->dev, "MANA reset cycle completed\n");
 
 out:
-	clear_bit(GC_IN_SERVICE, &gc->flags);
+	mana_service_cycle_gc_done(gc);
 }
 
-static void mana_do_service(enum gdma_eqe_type type, struct pci_dev *pdev)
+static void mana_do_service(enum gdma_eqe_type type, struct pci_dev *pdev,
+			    struct gdma_context *gc)
 {
 	switch (type) {
 	case GDMA_EQE_HWC_FPGA_RECONFIG:
-		mana_serv_fpga(pdev);
+		mana_serv_remove_function(pdev, gc, true);
 		break;
 
 	case GDMA_EQE_HWC_RESET_REQUEST:
-		mana_serv_reset(pdev);
+		mana_serv_reset(pdev, gc);
 		break;
 
 	default:
 		dev_err(&pdev->dev, "MANA service: unknown type %d\n", type);
+		mana_service_cycle_gc_done(gc);
 		break;
 	}
 }
 
+/* Late half of a failed probe: re-request the reset against the
+ * current device state - by admission, by claiming the driverless
+ * function, or not at all.
+ */
+static void mana_service_recovery_entry(enum gdma_eqe_type type,
+					struct pci_dev *pdev)
+{
+	struct gdma_context *gc = NULL;
+	bool registered, driverless = false;
+
+	device_lock(&pdev->dev);
+	registered = device_is_registered(&pdev->dev);
+	if (registered && pdev->driver == &mana_driver) {
+		gc = pci_get_drvdata(pdev);
+		if (gc)
+			mana_schedule_serv_work(gc, type);
+	} else if (registered && !pdev->driver) {
+		driverless = true;
+	}
+	device_unlock(&pdev->dev);
+
+	if (!registered || !driverless)
+		return;
+
+	/* Once killed, no driver-core probe may claim the old pci_dev
+	 * before the rescan creates a new one.
+	 */
+	if (!try_module_get(THIS_MODULE))
+		return;
+
+	if (mana_serv_claim_driverless_device(pdev)) {
+		struct pci_bus *bus;
+
+		pci_lock_rescan_remove();
+		if (!device_is_registered(&pdev->dev))
+			goto out_unlock;
+
+		bus = pdev->bus;
+		pci_stop_and_remove_bus_device(pdev);
+
+		if (bus && system_state == SYSTEM_RUNNING)
+			pci_rescan_bus(bus);
+
+out_unlock:
+		pci_unlock_rescan_remove();
+	}
+
+	module_put(THIS_MODULE);
+}
+
 static void mana_recovery_delayed_func(struct work_struct *w)
 {
 	struct mana_dev_recovery_work *work;
@@ -161,7 +291,7 @@ static void mana_recovery_delayed_func(struct work_struct *w)
 		list_del(&dev->list);
 		spin_unlock_irqrestore(&work->lock, flags);
 
-		mana_do_service(dev->type, dev->pdev);
+		mana_service_recovery_entry(dev->type, dev->pdev);
 		pci_dev_put(dev->pdev);
 		kfree(dev);
 
@@ -171,17 +301,50 @@ static void mana_recovery_delayed_func(struct work_struct *w)
 	spin_unlock_irqrestore(&work->lock, flags);
 }
 
+static void mana_service_tail_work(struct work_struct *work)
+{
+	struct gdma_context *gc = container_of(work, struct gdma_context,
+					       serv_tail_work);
+	struct pci_dev *pdev = to_pci_dev(gc->dev);
+
+	mana_serv_rescan(pdev, gc, gc->serv_tail_fpga);
+	mana_service_put(gc);
+	pci_dev_put(pdev);
+	module_put(THIS_MODULE);
+}
+
+/* Called with the PF device lock held after disabling its VFs. */
+static void mana_service_resume_tail(struct pci_dev *pdev,
+				     struct gdma_context *gc)
+{
+	unsigned long flags;
+
+	device_lock_assert(&pdev->dev);
+	spin_lock_irqsave(&gc->serv_lock, flags);
+	if (gc->serv_pci_owner == MANA_SERV_PCI_WAIT_VFS &&
+	    !pci_num_vf(pdev) && try_module_get(THIS_MODULE)) {
+		gc->serv_pci_owner = MANA_SERV_PCI_SERVICE;
+		kref_get(&gc->kref);
+		pci_dev_get(pdev);
+		schedule_work(&gc->serv_tail_work);
+	}
+	spin_unlock_irqrestore(&gc->serv_lock, flags);
+}
+
 static void mana_serv_func(struct work_struct *w)
 {
 	struct mana_serv_work *mns_wk;
+	struct gdma_context *gc;
 	struct pci_dev *pdev;
 
 	mns_wk = container_of(w, struct mana_serv_work, serv_work);
+	gc = mns_wk->gc;
 	pdev = mns_wk->pdev;
 
-	if (pdev)
-		mana_do_service(mns_wk->type, pdev);
+	mana_do_service(mns_wk->type, pdev, gc);
 
+	/* The admission reference is the callback's last gc access. */
+	mana_service_put(gc);
 	pci_dev_put(pdev);
 	kfree(mns_wk);
 	module_put(THIS_MODULE);
@@ -191,29 +354,65 @@ static int mana_pci_schedule_serv_work(struct gdma_context *gc,
 				       enum gdma_eqe_type type)
 {
 	struct mana_serv_work *mns_wk;
-
-	if (test_and_set_bit(GC_IN_SERVICE, &gc->flags)) {
-		dev_info(gc->dev, "Already in service\n");
+	struct device *dev = gc->dev;
+	struct pci_dev *pdev;
+	unsigned long flags;
+	bool admit = false;
+	bool dead = false;
+
+	spin_lock_irqsave(&gc->serv_lock, flags);
+	if (gc->serv_state == MANA_SERV_PROBING ||
+	    gc->serv_state == MANA_SERV_PROBE_LATCHED) {
+		spin_unlock_irqrestore(&gc->serv_lock, flags);
+		return -EAGAIN;
+	}
+	if (gc->serv_pci_owner == MANA_SERV_PCI_WAIT_VFS &&
+	    type == GDMA_EQE_HWC_FPGA_RECONFIG)
+		gc->serv_tail_fpga = true;
+	if (gc->serv_state == MANA_SERV_LIVE && !gc->serv_in_flight &&
+	    READ_ONCE(gc->serv_pci_owner) == MANA_SERV_PCI_NONE) {
+		if (kref_get_unless_zero(&gc->kref)) {
+			gc->serv_in_flight = true;
+			admit = true;
+		} else {
+			dead = true;
+		}
+	} else if (gc->serv_state == MANA_SERV_DEAD) {
+		dead = true;
+	}
+	spin_unlock_irqrestore(&gc->serv_lock, flags);
+
+	if (!admit) {
+		if (dead)
+			return -ENODEV;
+		/* A rejection holds no ref: log through the pointer
+		 * captured before the critical section.
+		 */
+		dev_info(dev, "Already in service\n");
 		return -EBUSY;
 	}
 
 	if (!try_module_get(THIS_MODULE)) {
-		dev_info(gc->dev, "Module is unloading\n");
-		clear_bit(GC_IN_SERVICE, &gc->flags);
+		dev_info(dev, "Module is unloading\n");
+		mana_service_cycle_gc_done(gc);
+		mana_service_put(gc);
 		return -ENODEV;
 	}
 
 	mns_wk = kzalloc_obj(*mns_wk, GFP_ATOMIC);
 	if (!mns_wk) {
+		mana_service_cycle_gc_done(gc);
+		mana_service_put(gc);
 		module_put(THIS_MODULE);
-		clear_bit(GC_IN_SERVICE, &gc->flags);
 		return -ENOMEM;
 	}
 
-	dev_info(gc->dev, "Start MANA service type:%d\n", type);
-	mns_wk->pdev = to_pci_dev(gc->dev);
+	pdev = to_pci_dev(dev);
+	dev_info(dev, "Start MANA service type:%d\n", type);
+	mns_wk->gc = gc;
+	mns_wk->pdev = pdev;
 	mns_wk->type = type;
-	pci_dev_get(mns_wk->pdev);
+	pci_dev_get(pdev);
 	INIT_WORK(&mns_wk->serv_work, mana_serv_func);
 	schedule_work(&mns_wk->serv_work);
 	return 0;
@@ -589,6 +788,11 @@ static int mana_gd_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 
 	mutex_init(&gc->eq_test_event_mutex);
 	mutex_init(&gc->gic_mutex);
+	kref_init(&gc->kref);
+	spin_lock_init(&gc->serv_lock);
+	init_waitqueue_head(&gc->serv_waitq);
+	INIT_WORK(&gc->serv_tail_work, mana_service_tail_work);
+	gc->serv_state = MANA_SERV_PROBING;
 	pci_set_drvdata(pdev, gc);
 	gc->bar0_pa = pci_resource_start(pdev, 0);
 	gc->bar0_size = pci_resource_len(pdev, 0);
@@ -622,7 +826,7 @@ static int mana_gd_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	 * If a hardware reset event has occurred over HWC during probe,
 	 * rollback and perform hardware reset procedure.
 	 */
-	if (test_and_set_bit(GC_PROBE_SUCCEEDED, &gc->flags)) {
+	if (mana_service_probe_complete(gc)) {
 		err = -EPROTO;
 		goto cleanup_mana_rdma;
 	}
@@ -639,8 +843,9 @@ static int mana_gd_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	xa_destroy(&gc->irq_contexts);
 	pci_iounmap(pdev, bar0_va);
 free_gc:
+	mana_service_quiesce(gc);
 	pci_set_drvdata(pdev, NULL);
-	vfree(gc);
+	mana_service_put(gc);
 release_region:
 	pci_release_regions(pdev);
 disable_dev:
@@ -682,6 +887,14 @@ static void mana_gd_remove(struct pci_dev *pdev)
 {
 	struct gdma_context *gc = pci_get_drvdata(pdev);
 
+	/* NULL: a teardown already completed; shutdown quiesced but
+	 * kept gc attached for this final cleanup.
+	 */
+	if (!gc)
+		return;
+
+	mana_service_quiesce(gc);
+
 	pci_disable_sriov(pdev);
 
 	mana_rdma_remove(&gc->mana_ib);
@@ -693,10 +906,20 @@ static void mana_gd_remove(struct pci_dev *pdev)
 
 	pci_iounmap(pdev, gc->bar0_va);
 
-	vfree(gc);
+	/* After the drain and the drvdata clear: an in-flight worker may
+	 * still hold its own reference; its epilogue is what frees gc.
+	 */
+	pci_set_drvdata(pdev, NULL);
+	mana_service_put(gc);
 
 	pci_release_regions(pdev);
-	pci_disable_device(pdev);
+
+	/* Shutdown may already have disabled the device (it keeps the gc
+	 * attached so this final cleanup still runs); disabling twice
+	 * would trip the enable_cnt warning without changing state.
+	 */
+	if (pci_is_enabled(pdev))
+		pci_disable_device(pdev);
 
 	dev_dbg(&pdev->dev, "mana gdma remove successful\n");
 }
@@ -743,8 +966,17 @@ static void mana_gd_shutdown(struct pci_dev *pdev)
 {
 	struct gdma_context *gc = pci_get_drvdata(pdev);
 
+	if (!gc)
+		return;
+
 	dev_info(&pdev->dev, "Shutdown was called\n");
 
+	/* The suspend-style teardown below keeps netdevs and mana_context
+	 * alive (both reference gc): final cleanup belongs to
+	 * mana_gd_remove(), which the core can still run later.
+	 */
+	mana_service_quiesce(gc);
+
 	mana_rdma_remove(&gc->mana_ib);
 	mana_remove(&gc->mana, true);
 
@@ -755,11 +987,17 @@ static void mana_gd_shutdown(struct pci_dev *pdev)
 
 static int mana_sriov_configure(struct pci_dev *pdev, int numvfs)
 {
+	struct gdma_context *gc = pci_get_drvdata(pdev);
 	int err = 0;
 
 	dev_info(&pdev->dev, "Requested num VFs: %d\n", numvfs);
 
 	if (numvfs > 0) {
+		/* A late VF enable would make remove re-enter the
+		 * rescan lock via sriov_del_vfs().
+		 */
+		if (gc && mana_service_active(gc))
+			return -EBUSY;
 		err = pci_enable_sriov(pdev, numvfs);
 	} else {
 		if (pci_vfs_assigned(pdev)) {
@@ -769,6 +1007,8 @@ static int mana_sriov_configure(struct pci_dev *pdev, int numvfs)
 		}
 
 		pci_disable_sriov(pdev);
+		if (gc)
+			mana_service_resume_tail(pdev, gc);
 	}
 
 	return err ? err : numvfs;
diff --git a/drivers/net/ethernet/microsoft/mana/mana_en.c b/drivers/net/ethernet/microsoft/mana/mana_en.c
index 4212bbe09..2e03c12e6 100644
--- a/drivers/net/ethernet/microsoft/mana/mana_en.c
+++ b/drivers/net/ethernet/microsoft/mana/mana_en.c
@@ -1041,8 +1041,11 @@ static void mana_tx_timeout(struct net_device *netdev, unsigned int txqueue)
 		return;
 	}
 
-	/* Already in service, hence tx queue reset is not required.*/
-	if (test_bit(GC_IN_SERVICE, &gc->flags))
+	/* Already in service, hence tx queue reset is not required.
+	 * This also holds off while the gc is not a fully probed, living
+	 * device, so a reset cannot be queued into an unwinding probe.
+	 */
+	if (mana_service_active(gc))
 		return;
 
 	if (!apc->port_is_up || txqueue >= apc->num_queues)
@@ -4281,15 +4284,18 @@ static void mana_gf_stats_work_handler(struct work_struct *work)
 
 	err = mana_query_gf_stats(ac);
 	if (err == -ETIMEDOUT) {
-		/* HWC timeout detected - reset stats and stop rescheduling */
+		/* Retry while the probe is running or on a temporary
+		 * admission failure; a running cycle re-arms on resume.
+		 */
 		ac->hwc_timeout_occurred = true;
 		memset(&ac->hc_stats, 0, sizeof(ac->hc_stats));
 		dev_warn(gc->dev,
 			 "Gf stats wk handler: gf stats query timed out.\n");
-		/* As HWC timed out, indicating a faulty HW state and needs a
-		 * reset.
-		 */
-		mana_schedule_serv_work(gc, GDMA_EQE_HWC_RESET_REQUEST);
+
+		err = mana_schedule_serv_work(gc, GDMA_EQE_HWC_RESET_REQUEST);
+		if (err == -EAGAIN || err == -ENOMEM)
+			schedule_delayed_work(&ac->gf_stats_work,
+					      MANA_GF_STATS_PERIOD);
 		return;
 	}
 	schedule_delayed_work(&ac->gf_stats_work, MANA_GF_STATS_PERIOD);
diff --git a/include/net/mana/gdma.h b/include/net/mana/gdma.h
index 7a710913c..e2161d131 100644
--- a/include/net/mana/gdma.h
+++ b/include/net/mana/gdma.h
@@ -241,6 +241,7 @@ enum gdma_page_type {
 
 struct mana_serv_work {
 	struct work_struct serv_work;
+	struct gdma_context *gc;	/* admission ref held until the epilogue */
 	struct pci_dev *pdev;
 	enum gdma_eqe_type type;
 };
@@ -438,9 +439,27 @@ struct gdma_irq_context {
 	bool dyn_msix;
 };
 
-enum gdma_context_flags {
-	GC_PROBE_SUCCEEDED	= 0,
-	GC_IN_SERVICE		= 1,
+/* Service-cycle admission state.  An EQE arriving during probe latches
+ * PROBE_LATCHED; the probe tail then publishes LIVE or the terminal DEAD
+ * from the same serv_lock section that read the latch, so admission is
+ * never open on an unwinding probe.
+ */
+enum mana_serv_state {
+	MANA_SERV_PROBING,
+	MANA_SERV_PROBE_LATCHED,
+	MANA_SERV_LIVE,
+	MANA_SERV_DEAD,
+};
+
+/* Who owns the right to stop/remove/rescan the function: the service
+ * cycle (SERVICE) or an external teardown (ABORTED, published under the
+ * device lock).
+ */
+enum mana_serv_pci_owner {
+	MANA_SERV_PCI_NONE,
+	MANA_SERV_PCI_SERVICE,
+	MANA_SERV_PCI_WAIT_VFS,
+	MANA_SERV_PCI_ABORTED,
 };
 
 struct gdma_context;
@@ -564,7 +583,23 @@ struct gdma_context {
 
 	struct workqueue_struct *service_wq;
 
-	unsigned long		flags;
+	/* Service-cycle lifetime.  serv_lock is a leaf spinlock, taken
+	 * irqsave, never held across sleep, nestable under the device
+	 * lock.  Admission takes a kref reference in the same serv_lock
+	 * section that marks the cycle in flight; the worker's epilogue
+	 * drops it as its last gc access.
+	 */
+	struct kref		kref;
+	spinlock_t		serv_lock; /* protects the service state below */
+	wait_queue_head_t	serv_waitq;
+	enum mana_serv_state	serv_state;
+	enum mana_serv_pci_owner serv_pci_owner;
+	bool			serv_in_flight;
+	bool			serv_tail_fpga;
+	struct work_struct	serv_tail_work;
+
+	/* Set under the device lock when this task commits removal. */
+	struct task_struct	*serv_worker;
 
 	/* Protect access to GIC context */
 	struct mutex		gic_mutex;
@@ -614,6 +649,10 @@ ssize_t mana_gd_read_ring(struct gdma_queue *q, char __user *buf,
 
 int mana_schedule_serv_work(struct gdma_context *gc, enum gdma_eqe_type type);
 
+bool mana_service_probe_complete(struct gdma_context *gc);
+void mana_service_put(struct gdma_context *gc);
+bool mana_service_active(struct gdma_context *gc);
+
 int mana_gd_alloc_service_wq(struct gdma_context *gc);
 
 void mana_gd_free_service_wq(struct gdma_context *gc);

