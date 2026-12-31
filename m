Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798694819;
	b=HAwyEnm/Uclgrg7c/Y8M+b2d1uKNva+T8/NohJ28BQnoHioZp5A6vqugIoDyOAdywyAS
	 nvC4b9DHg/dT3hECn+XoyiCZZhTrho91fKPPRI7ho2nA3ayyavJX4koDHO3kfQZXYcKY0
	 gO8recdUxEq3Kf0GEdEiqwfyw0kW20saQHc7CnmuDrqmAGbkHIKAW1Y8Yu3KWaLHUTt8F
	 wKc0UWFGXo3kUGUZ2wyjXkAaMbHBr8P+RURZoQ0Ry+VfyS8wES9UDaBim7qgpNDANni8B
	 5QFzeFEc4DD7+Kx+a6t8R3jVLmsiD6uh3Je2fW9nZ0Qd4twMxJ/gQnpnCe7G1XEn5xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798694819;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=D2OKQf4urA2Z2Whb3JG+bddCc4CjoXLNqqEJZ5a078o=;
	b=mpn+OV592dPHtfQJrm1HB1wNZw4GFCctPHojIQkUzt+6eiHOEwB+FbShnuRg2JfBjx/M
	 /5CyR7Ath5FGMvotFW6IOletxnVGZthxWAlOXZ2X5tal3KpzCvrISA5Z4TmESztAkdhHD
	 lH274Lguuae1FJSvK6Z9ruRJ+sMFDAxCA9oQs9UfDh+qQE37DJOHU1ms2NFAgu6aLDjRI
	 o1Us1/F6ztunuKDnRU9uXeMWxrc8PbETl4R3DNsNkcsGYejS23ChpuM1nz2pNBloZa6Ql
	 zfVsavisECQP+6hU2SPxHVEprGYLF9MAvR6Wt7AhngTR9ygR67uFqUDiws1iUUCL6ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=d2AiSH2i;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E211E606A31F;
	Thu, 31 Dec 2026 05:26:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E211E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=d2AiSH2i
Received: by linux.microsoft.com (Postfix, from userid 1231)
	id 7C0BA20B7167; Wed, 30 Dec 2026 21:26:53 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 7C0BA20B7167
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1798694813;
	bh=D2OKQf4urA2Z2Whb3JG+bddCc4CjoXLNqqEJZ5a078o=;
	h=From:To:Cc:Subject:Date:From;
	b=d2AiSH2i3+WHhuVoQlKhHNbfLUVswA6YYZhxUpL0nkIZtASGikEv7R6AbyI0YAO1P
	 jkD2jjO+YTbPXFKJMbRXgyYkwB16/40ts2N4L6YuAskCv5RU7SV0FqIHKInFmEzxqm
	 WHSP407YGDdOOuV8wm8JQgiDvNpUNqLtsw81+5zc=
From: Aditya Garg <gargaditya@linux.microsoft.com>
To: haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	shradhagupta@linux.microsoft.com,
	horms@kernel.org,
	linux-hyperv@vger.kernel.org,
	netdev@vger.kernel.org,
	gargaditya@microsoft.com,
	gargaditya@linux.microsoft.com,
	ssengar@linux.microsoft.com
Cc: Amir Boussejra <amir@boussejra.com>,
	Sahil Chandna <sahilchandna@linux.microsoft.com>
Subject: [PATCH net v5] net: hv_netvsc: Preserve RSS indirection table across device recreation
Date: Wed, 30 Dec 2026 21:26:30 -0800
Message-ID: <20261231052638.1594501-1-gargaditya@linux.microsoft.com>
X-Mailer: git-send-email 2.43.7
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

Changing the MTU, channel count or ring sizes, as well as suspend/resume,
recreates the RNDIS device and frees the RSS indirection table. The
replacement is zeroed, but the user-configured flag survives and prevents
default initialization, directing all RX traffic to queue 0.

Save the custom table before teardown. If the host reports a different
table size, fold or unfold the saved table with
ethtool_rxfh_indir_can_resize() and ethtool_rxfh_indir_resize(). Restore
it after host queue negotiation if it could be resized and its queue
indices remain valid. Otherwise use defaults and report the lost
configuration only after attachment succeeds. Preserve the cached RSS key
across successful recreation.

If subchannel setup or RSS programming fails, keep the device usable but
clear the active table and key caches and report the custom table lost
after attachment succeeds. This prevents nonzero netlink retries from
being skipped because they match settings that were not restored.

Also free the saved device information if detach fails during suspend,
releasing the RSS snapshot and any retained BPF program reference.

Use GFP_KERNEL for the saved device information and RSS table allocations,
as all callers run in sleepable context.

The lost-table notification uses ethtool_rxfh_indir_lost(), introduced by
commit 0475f9e779b456 ("ethtool: Track user-provided RSS indirection table
size"), and the resizing uses helpers introduced by commit 02bcb20083b278
("ethtool: Add RSS indirection table resize helpers").
Backports to trees without these commits must adapt the user-configured
state handling to the older IFF_RXFH_CONFIGURED mechanism and restore the
saved table only when its size matches.

Fixes: 4cab498f33f7 ("hv_netvsc: Allocate rx indirection table size dynamically")
Reported-by: Amir Boussejra <amir@boussejra.com>
Closes: https://lore.kernel.org/all/40fb2352-4859-4334-849b-f6a4229605a1@boussejra.com/
Signed-off-by: Aditya Garg <gargaditya@linux.microsoft.com>
Reviewed-by: Sahil Chandna <sahilchandna@linux.microsoft.com>
---
Changes in v5:
- Use ethtool_rxfh_indir_can_resize() and ethtool_rxfh_indir_resize() to
  fit the saved indirection table to the host table size, instead of
  dropping it on any size mismatch (Jakub).
- Save the table as u32 to match the ethtool resize helpers.
- Update commit message.

Changes in v4:
- Make cosmetic changes to follow netdev conventions for reverse xmas tree
  order and wrapping new code lines to 80 columns (Simon).
- Add Reviewed-by from Sahil Chandna.

Changes in v3:
- Clear the cached RSS hash key in rndis_filter_device_add()'s single-channel
  fallback, matching the subchannel failure path in netvsc_attach().
- Log guidance to reconfigure both the RSS hash key and indirection table
  after RSS restoration failure or fallback with an RSS table.
- Update commit message.

Changes in v2:
- Use GFP_KERNEL for the RSS table snapshot and the existing device-info
  allocation.
- Update the commit message to cover all recreation triggers, failed-suspend
  cleanup, and the lost-table notification dependency for older backports.

v4: https://lore.kernel.org/all/20261217062839.273246-1-gargaditya@linux.microsoft.com/
v3: https://lore.kernel.org/all/20261208111811.795852-1-gargaditya@linux.microsoft.com/
v2: https://lore.kernel.org/all/20261203071129.396360-1-gargaditya@linux.microsoft.com/
v1: https://lore.kernel.org/all/20261125065620.1604647-1-gargaditya@linux.microsoft.com/

 drivers/net/hyperv/hyperv_net.h   |  2 ++
 drivers/net/hyperv/netvsc_drv.c   | 54 ++++++++++++++++++++++++++++-
 drivers/net/hyperv/rndis_filter.c | 56 ++++++++++++++++++++++++++-----
 3 files changed, 102 insertions(+), 10 deletions(-)

diff --git a/drivers/net/hyperv/hyperv_net.h b/drivers/net/hyperv/hyperv_net.h
index 4841367fdab2..99f60b31a479 100644
--- a/drivers/net/hyperv/hyperv_net.h
+++ b/drivers/net/hyperv/hyperv_net.h
@@ -182,6 +182,8 @@ struct netvsc_device_info {
 	struct bpf_prog *bprog;
 
 	u8 rss_key[NETVSC_HASH_KEYLEN];
+	u32 *rss_indir_table;
+	u32 rss_indir_size;
 };
 
 enum rndis_device_state {
diff --git a/drivers/net/hyperv/netvsc_drv.c b/drivers/net/hyperv/netvsc_drv.c
index 6fb5c21b88dc..68a202ff6df6 100644
--- a/drivers/net/hyperv/netvsc_drv.c
+++ b/drivers/net/hyperv/netvsc_drv.c
@@ -929,9 +929,11 @@ static
 struct netvsc_device_info *netvsc_devinfo_get(struct netvsc_device *nvdev)
 {
 	struct netvsc_device_info *dev_info;
+	struct net_device_context *ndc;
 	struct bpf_prog *prog;
+	u32 i;
 
-	dev_info = kzalloc_obj(*dev_info, GFP_ATOMIC);
+	dev_info = kzalloc_obj(*dev_info);
 
 	if (!dev_info)
 		return NULL;
@@ -939,6 +941,22 @@ struct netvsc_device_info *netvsc_devinfo_get(struct netvsc_device *nvdev)
 	if (nvdev) {
 		ASSERT_RTNL();
 
+		ndc = netdev_priv(nvdev->extension->ndev);
+		if (netif_is_rxfh_configured(nvdev->extension->ndev) &&
+		    ndc->rx_table_sz) {
+			/* Leave room to resize to any host table size. */
+			dev_info->rss_indir_table =
+				kmalloc_objs(u32, ITAB_NUM_MAX);
+			if (!dev_info->rss_indir_table) {
+				kfree(dev_info);
+				return NULL;
+			}
+
+			for (i = 0; i < ndc->rx_table_sz; i++)
+				dev_info->rss_indir_table[i] = ndc->rx_table[i];
+			dev_info->rss_indir_size = ndc->rx_table_sz;
+		}
+
 		dev_info->num_chn = nvdev->num_chn;
 		dev_info->send_sections = nvdev->send_section_cnt;
 		dev_info->send_section_size = nvdev->send_section_size;
@@ -973,6 +991,7 @@ static void netvsc_devinfo_put(struct netvsc_device_info *dev_info)
 		bpf_prog_put(dev_info->bprog);
 	}
 
+	kfree(dev_info->rss_indir_table);
 	kfree(dev_info);
 }
 
@@ -1022,8 +1041,10 @@ static int netvsc_attach(struct net_device *ndev,
 	struct hv_device *hdev = ndev_ctx->device_ctx;
 	struct netvsc_device *nvdev;
 	struct rndis_device *rdev;
+	bool rss_failed = false;
 	struct bpf_prog *prog;
 	int ret = 0;
+	u32 i;
 
 	nvdev = rndis_filter_device_add(hdev, dev_info);
 	if (IS_ERR(nvdev))
@@ -1036,6 +1057,21 @@ static int netvsc_attach(struct net_device *ndev,
 		if (ret) {
 			nvdev->max_chn = 1;
 			nvdev->num_chn = 1;
+		} else {
+			ret = rndis_filter_set_rss_param(nvdev->extension,
+							 dev_info->rss_key);
+		}
+
+		if (ret) {
+			netdev_err(ndev,
+				   "unable to restore RSS parameters (ret %d); reconfigure both RSS hash key and indirection table.\n",
+				   ret);
+			/* Do not report the saved parameters as restored. */
+			memset(ndev_ctx->rx_table, 0, ndev_ctx->rx_table_sz *
+			       sizeof(*ndev_ctx->rx_table));
+			memset(nvdev->extension->rss_key, 0,
+			       NETVSC_HASH_KEYLEN);
+			rss_failed = true;
 		}
 	}
 
@@ -1066,6 +1102,17 @@ static int netvsc_attach(struct net_device *ndev,
 			netif_carrier_on(ndev);
 	}
 
+	/* Notify ethtool if the custom RSS table was not restored. */
+	if (netif_is_rxfh_configured(ndev)) {
+		if (!ndev_ctx->rx_table_sz || !dev_info->rss_indir_table)
+			rss_failed = true;
+		for (i = 0; !rss_failed && i < ndev_ctx->rx_table_sz; i++)
+			rss_failed = ndev_ctx->rx_table[i] !=
+				     dev_info->rss_indir_table[i];
+		if (rss_failed)
+			ethtool_rxfh_indir_lost(ndev);
+	}
+
 	return 0;
 
 err2:
@@ -2761,6 +2808,11 @@ static int netvsc_suspend(struct hv_device *dev)
 		goto out;
 	}
 	ret = netvsc_detach(net, nvdev);
+	if (ret) {
+		netvsc_devinfo_put(ndev_ctx->saved_netvsc_dev_info);
+		ndev_ctx->saved_netvsc_dev_info = NULL;
+	}
+
 out:
 	rtnl_unlock();
 
diff --git a/drivers/net/hyperv/rndis_filter.c b/drivers/net/hyperv/rndis_filter.c
index 962251327506..a61be874a57f 100644
--- a/drivers/net/hyperv/rndis_filter.c
+++ b/drivers/net/hyperv/rndis_filter.c
@@ -1290,6 +1290,7 @@ int rndis_set_subchannel(struct net_device *ndev,
 	struct net_device_context *ndev_ctx = netdev_priv(ndev);
 	struct hv_device *hv_dev = ndev_ctx->device_ctx;
 	struct rndis_device *rdev = nvdev->extension;
+	bool restore_rss_table;
 	int i, ret;
 
 	ASSERT_RTNL();
@@ -1332,11 +1333,26 @@ int rndis_set_subchannel(struct net_device *ndev,
 	for (i = 0; i < VRSS_SEND_TAB_SIZE; i++)
 		ndev_ctx->tx_table[i] = i % nvdev->num_chn;
 
-	/* ignore failures from setting rss parameters, still have channels */
-	if (dev_info)
-		rndis_filter_set_rss_param(rdev, dev_info->rss_key);
-	else
+	if (dev_info) {
+		/* Validate the saved table against the granted channels. */
+		restore_rss_table = !!dev_info->rss_indir_table;
+		for (i = 0; restore_rss_table && i < ndev_ctx->rx_table_sz;
+		     i++) {
+			if (dev_info->rss_indir_table[i] >= nvdev->num_chn)
+				restore_rss_table = false;
+		}
+
+		/* Restore the saved table if valid, otherwise use defaults. */
+		for (i = 0; i < ndev_ctx->rx_table_sz; i++)
+			ndev_ctx->rx_table[i] = restore_rss_table ?
+				dev_info->rss_indir_table[i] :
+				ethtool_rxfh_indir_default(i, nvdev->num_chn);
+	} else {
+		/* Set initial RSS parameters; ignore failures to keep
+		 * the channels.
+		 */
 		rndis_filter_set_rss_param(rdev, netvsc_hash_key);
+	}
 
 	netif_set_real_num_tx_queues(ndev, nvdev->num_chn);
 	netif_set_real_num_rx_queues(ndev, nvdev->num_chn);
@@ -1500,6 +1516,8 @@ struct netvsc_device *rndis_filter_device_add(struct hv_device *dev,
 
 	net_device->extension = rndis_device;
 	rndis_device->ndev = net;
+	memcpy(rndis_device->rss_key, device_info->rss_key,
+	       NETVSC_HASH_KEYLEN);
 
 	/* Send the rndis initialization message */
 	ret = rndis_filter_init_device(rndis_device, net_device);
@@ -1561,6 +1579,21 @@ struct netvsc_device *rndis_filter_device_add(struct hv_device *dev,
 		goto err_dev_remv;
 	}
 
+	/* Fit the saved table to the host table size, or drop it. */
+	if (device_info->rss_indir_table && netif_is_rxfh_configured(net) &&
+	    ethtool_rxfh_indir_can_resize(net, device_info->rss_indir_table,
+					  device_info->rss_indir_size,
+					  ndc->rx_table_sz)) {
+		ethtool_rxfh_indir_resize(net, device_info->rss_indir_table,
+					  device_info->rss_indir_size,
+					  ndc->rx_table_sz);
+		device_info->rss_indir_size = ndc->rx_table_sz;
+	} else {
+		kfree(device_info->rss_indir_table);
+		device_info->rss_indir_table = NULL;
+		device_info->rss_indir_size = 0;
+	}
+
 	/* This guarantees that num_possible_rss_qs <= num_online_cpus */
 	num_possible_rss_qs = min_t(u32, num_online_cpus(),
 				    rsscap.num_recv_que);
@@ -1570,11 +1603,9 @@ struct netvsc_device *rndis_filter_device_add(struct hv_device *dev,
 	/* We will use the given number of channels if available. */
 	net_device->num_chn = min(net_device->max_chn, device_info->num_chn);
 
-	if (!netif_is_rxfh_configured(net)) {
-		for (i = 0; i < ndc->rx_table_sz; i++)
-			ndc->rx_table[i] = ethtool_rxfh_indir_default(
-						i, net_device->num_chn);
-	}
+	for (i = 0; i < ndc->rx_table_sz; i++)
+		ndc->rx_table[i] =
+			ethtool_rxfh_indir_default(i, net_device->num_chn);
 
 	atomic_set(&net_device->open_chn, 1);
 	vmbus_set_sc_create_callback(dev->channel, netvsc_sc_open);
@@ -1598,6 +1629,13 @@ struct netvsc_device *rndis_filter_device_add(struct hv_device *dev,
 	/* setting up multiple channels failed */
 	net_device->max_chn = 1;
 	net_device->num_chn = 1;
+	if (ndc->rx_table_sz)
+		memset(ndc->rx_table, 0,
+		       ndc->rx_table_sz * sizeof(*ndc->rx_table));
+	memset(rndis_device->rss_key, 0, NETVSC_HASH_KEYLEN);
+	if (ndc->rx_table_sz || device_info->rss_indir_size)
+		netdev_warn(net,
+			    "RSS unavailable; reconfigure both RSS hash key and indirection table when available.\n");
 	return net_device;
 
 err_dev_remv:
-- 
2.43.0

