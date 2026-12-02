Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796180775;
	b=JECvb63FB88G3eXpMyhohyH2HE7LfkWhrKzOWDKxSgYOimXOfO6XR6diuAvUTziMGCHb
	 9BsyJeduikl3aXh854hR3JnicNe8Rp5wO2iou446jBQvmSfi+76NPac07SD/4XIhsw+PR
	 v2tYzY4DpUT3zUVCpnaTOoCpWs8N4avbBXAAd2a3fSYQukkvtP5mnJYnhfM68E4jYj3Pg
	 oM1qJpmId77/JjjQE1eU4VhzfuCgfOpLnlIjLNFSadpL9PkJgYRhx3g80Ov/kK2fpNg1K
	 fL5dufLPC7vsn6h6O+gG8Ex8Y0uf9aGHhflWScgJxdQ9a2rmMV2izQEn/ZLCj6r6h5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796180775;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=yoXkvewR6wF3wWk00FH5I99N1F3vP1+dgla+YRagYr8=;
	b=mbhYRyBP6B+Rp84vzt6Hk8egKekYO4o/myzxoX3D/c6LHIoafGrNWwgav7J4FjGfF01Q
	 A5ixEqFoGDWwNMpX3QWXE2b9ADTCjy//gctP70Vn/02SE+hfnvUBigDWxAZLxAAK/ZieE
	 E6ZLX0vUa+7JQSRIE3HbI64+ySoIjQiL1mNhUW8CT+CVMSEgWAd5+04oGPjCCFCnkzHCO
	 MB9i9cVtHBM/uMIHJEHP7paSpRl45729RNjJOSugbbcG1TSUojKq4Yo1pfQOo9ve8brdV
	 7G4AuaBMxp3+3zBDr/yK479Lvwg01qqrIfFbD65f77KhKlWwg2+NigfYW4qUdofnwjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AABYhDtR;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACA08606A329
	for <linux-hyperv@vger.kernel.org>; Wed,  2 Dec 2026 03:06:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACA08606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AABYhDtR
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so7410833f8f.3
        for <linux-hyperv@vger.kernel.org>; Tue, 01 Dec 2026 19:06:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796180773; x=1796785573; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yoXkvewR6wF3wWk00FH5I99N1F3vP1+dgla+YRagYr8=;
        b=AABYhDtRGHurJ72WUSHAqYVyXcnOzvdkHsKZlDW6WhjZsMV3rZDHBbE06rbFBMMFnw
         mDRBKfFKw/Dcjrm7vuiJa0JxIsYCdvFEcY/0l06b2+zpeP9Eex58izyFDykiqTuSD3fN
         t4k8/caOXKwwIQjpdoB0Azz318um38mgKdodJFEM7BSAxs08R6KTfcmnHbHq78popn1B
         b4UpKgTp8dQeWCaZIbAFap0ImmydQR2mxrdKACL6XljaBqF5C4mdHCWU5AH/M+zpsnwp
         QmTYQGP14G/jgIBMF8ApbJt0MsvAY+LHToJ/8sMIsE1XdQXMrzQTgGIQ/7sABYwWAafh
         qcrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796180773; x=1796785573;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yoXkvewR6wF3wWk00FH5I99N1F3vP1+dgla+YRagYr8=;
        b=uvpx36CrsdyCZu/m6bXNZbxMGfbZNEGuGJKCe4QEvRyGMo2nW/CfG/dduZb681QDGu
         D0QtpgR4vLCXJIhhyGbIDGuYvVm8rrdesJqoEoG0D/o1ukN2Cmd1MKv92Yt7JKospjKN
         haBsMs495aEbJZ+NgxvkXBPtEK7lDqY3ln2wZEgDgv1b0+HiAdJlyB+Fb2BZXDz6UWgE
         i4KE1Wlp/JJWFGsV1F1JGE56QjXVpsnDpLLV8MvbEQqIkVsHoUgbPhE+gKMCF7HGk+Tu
         lHJeeUBdUKyM+3P8Y5WW2N5W5cIIdi087X7BKcPdWeVYMxAeSnQ/6svbHoDNQhUW7E/H
         KbGQ==
X-Gm-Message-State: APuU4Z/AxX4nvVugBjkOp88fdJWYqveHh5v/L+zELqssJb9OxyH+oRCr
	mlRep333DqY8BwF2luyxDMyvKz9eLKp/JeDCi+Zr3la4YGUlKGpacmIJ
X-Gm-Gg: AZFdTZeSBiuCsRxRQVHPyLaerdmHdSbj+YQh5ZMB6KVosbSCvBSCkDpN1juHEj3ij0S
	vWbh3ZFMflzF+nNsdwJhys3WTBGfUYyH+PBQXs689gHxxpHMkZnBlHfHa4q6tkYrSDeCvqxZRME
	w7mrUmYMEE5JB2hLq2Any57oqmKqPI2vGw7b3LSVv8ksA0bsQMk9qwjzWClw9LsdXNe1PLEjScg
	lhUwN5aSRhC/K4ZIYI3ioFIBosc9fzvo4M2Ju08QFTsLolFcb/BXoy6I5RiCZTBERLU9J23F6MX
	/gX7clY2KCxcy1ocmnYqJDbPuCIwiKX+3BxDAGwSDHOWGwqAPR92v6SySdwoU2hKVj7assQyBbn
	ccIk+s0y24CDYxCCgxjf/krH+x/R31ViUB7QdCoa6LelsVSVJRBIyBRwWdJkbBFyKTLaBPUMEZi
	/E7+wsBzs/CgRCabCirLC+ka1yYMef68u5ZX3S99uYtJoR8KzsaCrNvQqaC8uDxbu3OdRwocOwb
	I6cAO5nuU0uvQTzDiUrv6i9TGf5L9C+n1JPTd059+9NQPEg4VYdvEebvcpRMfSrZZOzgdSF+4ay
	JpcgJk3v4ci1tgQfxsLQwdDeBDNQzNGezg==
X-Received: by 2002:a05:6000:1846:b0:4af:e519:ccce with SMTP id ffacd0b85a97d-4afe519cec9mr78142198f8f.6.1796180772930;
        Tue, 01 Dec 2026 19:06:12 -0800 (PST)
Received: from thinkpad.lan ([2a06:c701:4778:ae00:cad7:ef74:b09d:969d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6ae2dd55sm72369586f8f.30.2026.12.01.19.06.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:06:11 -0800 (PST)
From: Avi Weiss <thnkslprpt@gmail.com>
To: netdev@vger.kernel.org
Cc: linux-hyperv@vger.kernel.org,
	haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	Avi Weiss <thnkslprpt@gmail.com>
Subject: [PATCH net] net: mana: Handle CPU-less NUMA nodes when assigning IRQ affinity
Date: Wed,  2 Dec 2026 05:06:00 +0200
Message-ID: <20261202030600.416477-1-thnkslprpt@gmail.com>
X-Mailer: git-send-email 2.53.0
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

mana_irq_setup_numa_aware() uses the device NUMA node as the starting
point for for_each_numa_hop_mask(). The scheduler only builds hop
masks for nodes containing CPUs. If the device is associated with
a memory-only node, the first mask is NULL, so the loop assigns no
IRQ affinities and the function still returns success.

For such a node, use numa_nearest_node() to select the closest node
with CPUs before iterating the hop masks. Leave CPU-bearing nodes,
NUMA_NO_NODE, and invalid node values on their existing paths.

Fixes: 8afefc361209 ("net: mana: Assigning IRQ affinity on HT cores")
Signed-off-by: Avi Weiss <thnkslprpt@gmail.com>
---
 drivers/net/ethernet/microsoft/mana/gdma_pci.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/ethernet/microsoft/mana/gdma_pci.c b/drivers/net/ethernet/microsoft/mana/gdma_pci.c
index edfadfd89829..887e5db6d461 100644
--- a/drivers/net/ethernet/microsoft/mana/gdma_pci.c
+++ b/drivers/net/ethernet/microsoft/mana/gdma_pci.c
@@ -8,6 +8,7 @@
 #include <linux/list.h>
 #include <linux/module.h>
 #include <linux/msi.h>
+#include <linux/numa.h>
 #include <linux/pci.h>
 #include <linux/slab.h>
 #include <linux/topology.h>
@@ -308,6 +309,12 @@ static int mana_irq_setup_numa_aware(unsigned int *irqs, unsigned int len,
 	if (!alloc_cpumask_var(&cpus, GFP_KERNEL))
 		return -ENOMEM;
 
+#ifdef CONFIG_NUMA
+	if (node >= 0 && node < MAX_NUMNODES && node_online(node) &&
+	    !node_state(node, N_CPU))
+		node = numa_nearest_node(node, N_CPU);
+#endif
+
 	rcu_read_lock();
 	for_each_numa_hop_mask(next, node) {
 		weight = cpumask_weight_andnot(next, prev);
-- 
2.53.0

