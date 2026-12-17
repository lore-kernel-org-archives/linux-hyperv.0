Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797488946;
	b=1pH+G2d4CalkEJhP1/YoS+DNd3QNLPsx4ZxprlqlFMIyqTSzX2aRFzvDvjNWDEffnDYH
	 Hx7eI8urv+rk1d4Q6c1RXDQTeSGhL2tRWDjxNKZdXMNA3zujeTrmOQibYFn2jqrDyDKbv
	 l9h9rhYhO9mVNojz8gYCQUGjwzREHIseJDyeg7LnOVMpWEs2yt4frLrxhcYGdQjmR8w74
	 g4mO2FCfvKFeVSD0S5Iw1KOjN59SMfB6mCshBzJfv8tQkEKQrCdyLtfio84nYnrGD5igp
	 dhxai7ShH7wieUoX4nFjRP6Ehio1Pc5CbXmH6WYi69ROsAej6hjqVCMHHNl+AmJ+COQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797488946;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=j6d0h3TcSIMybQMI4rX38s4pD2YoyiJlb8ukipzIwsI=;
	b=ICF2bIqn9t0f8ygjggThToIR4kkZbP8HROEQz1iH4mCA0RMODiZ00oYeGsNKsCrbmCtK
	 L0STkEyAz6Ox2Ka0SjONARPs9if5aMUAIAh19bzaxpFjLBmherhissxWjJlP2gTMWPlEH
	 EsO34Lab0n8rsV0RShBuAsoRqx1vFi1DkpOP9/8xyrQSES0v8zapB+Gu1341QV4BczifZ
	 +XuUH2orffoGBlxWBgy2LfL0RHq1F/xlkArc1fvKahODSvFkCNt55FVEf9kd3r8HrSVIJ
	 opwWnLN2nyQIrm8SwWzEBbJBdRfiLLm86Oz+zATmYKptH4RMtTnbDE049A2tHB5WMrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=nLm1Im96;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E15CC606A31D;
	Thu, 17 Dec 2026 06:29:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E15CC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=nLm1Im96
Received: by linux.microsoft.com (Postfix, from userid 1231)
	id C799D20B7169; Wed, 16 Dec 2026 22:29:04 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com C799D20B7169
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797488944;
	bh=j6d0h3TcSIMybQMI4rX38s4pD2YoyiJlb8ukipzIwsI=;
	h=From:To:Cc:Subject:Date:From;
	b=nLm1Im96Kz1M7+OT10fjHZ6/WUa2nr2iDPqGfoJhcuVAbKZyb4241J5SU7JVz8O4N
	 8CukLjtRsZ7YcWAZd4Vi81bhlXMgPD24HrJEno161/XtjBVdXatJ85MzPIWAhGwK8C
	 p3WlALiRTfr0B15A1N3cWvmvVRdfj7cKJzGXzLh8=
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
Subject: [PATCH net v4] net: hv_netvsc: Preserve RSS indirection table across device recreation
Date: Wed, 16 Dec 2026 22:28:29 -0800
Message-ID: <20261217062839.273246-1-gargaditya@linux.microsoft.com>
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

Save the custom table before teardown and restore it after host queue
negotiation if its size and queue indices remain valid. Otherwise use
defaults and report the lost configuration only after attachment succeeds.
Preserve the cached RSS key across successful recreation.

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
size").
Backports to trees without that commit must adapt the user-configured
state handling to the older IFF_RXFH_CONFIGURED mechanism.

Fixes: 4cab498f33f7 ("hv_netvsc: Allocate rx indirection table size dynamically")
Reported-by: Amir Boussejra <amir@boussejra.com>
Closes: https://lore.kernel.org/all/40fb2352-4859-4334-849b-f6a4229605a1@boussejra.com/
Signed-off-by: Aditya Garg <gargaditya@linux.microsoft.com>
Reviewed-by: Sahil Chandna <sahilchandna@linux.microsoft.com>
---
Changes in v4:
- Make cosmetic changes to follow netdev conventions for reverse xmas tree
  order and wrapping new code lines to 80 columns.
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

v3: https://lore.kernel.org/all/20261208111811.795852-1-gargaditya@linux.microsoft.com/
v2: https://lore.kernel.org/all/20261203071129.396360-1-gargaditya@linux.microsoft.com/
v1: https://lore.kernel.org/all/20261125065620.1604647-1-gargaditya@linux.microsoft.com/

 drivers/net/hyperv/hyperv_net.h   |  2 ++
 drivers/net/hyperv/netvsc_drv.c   | 47 ++++++++++++++++++++++++++++++-
 drivers/net/hyperv/rndis_filter.c | 41 +++++++++++++++++++++------
 3 files changed, 80 insertions(+), 10 deletions(-)

diff --git a/drivers/net/hyperv/hyperv_net.h b/drivers/net/hyperv/hyperv_net.h
index 4841367fdab2..aef30cb52010 100644
--- a/drivers/net/hyperv/hyperv_net.h
+++ b/drivers/net/hyperv/hyperv_net.h
@@ -182,6 +182,8 @@ struct netvsc_device_info {
 	struct bpf_prog *bprog;
 
 	u8 rss_key[NETVSC_HASH_KEYLEN];
+	u16 *rss_indir_table;
+	u32 rss_indir_size;
 };
 
 enum rndis_device_state {
diff --git a/drivers/net/hyperv/netvsc_drv.c b/drivers/net/hyperv/netvsc_drv.c
index 1d43c73fd73f..4c80d03df297 100644
--- a/drivers/net/hyperv/netvsc_drv.c
+++ b/drivers/net/hyperv/netvsc_drv.c
@@ -929,9 +929,10 @@ static
 struct netvsc_device_info *netvsc_devinfo_get(struct netvsc_device *nvdev)
 {
 	struct netvsc_device_info *dev_info;
+	struct net_device_context *ndc;
 	struct bpf_prog *prog;
 
-	dev_info = kzalloc_obj(*dev_info, GFP_ATOMIC);
+	dev_info = kzalloc_obj(*dev_info);
 
 	if (!dev_info)
 		return NULL;
@@ -939,6 +940,20 @@ struct netvsc_device_info *netvsc_devinfo_get(struct netvsc_device *nvdev)
 	if (nvdev) {
 		ASSERT_RTNL();
 
+		ndc = netdev_priv(nvdev->extension->ndev);
+		if (netif_is_rxfh_configured(nvdev->extension->ndev) &&
+		    ndc->rx_table_sz) {
+			dev_info->rss_indir_table =
+				kmemdup(ndc->rx_table, ndc->rx_table_sz *
+					sizeof(*ndc->rx_table), GFP_KERNEL);
+			if (!dev_info->rss_indir_table) {
+				kfree(dev_info);
+				return NULL;
+			}
+
+			dev_info->rss_indir_size = ndc->rx_table_sz;
+		}
+
 		dev_info->num_chn = nvdev->num_chn;
 		dev_info->send_sections = nvdev->send_section_cnt;
 		dev_info->send_section_size = nvdev->send_section_size;
@@ -973,6 +988,7 @@ static void netvsc_devinfo_put(struct netvsc_device_info *dev_info)
 		bpf_prog_put(dev_info->bprog);
 	}
 
+	kfree(dev_info->rss_indir_table);
 	kfree(dev_info);
 }
 
@@ -1022,6 +1038,7 @@ static int netvsc_attach(struct net_device *ndev,
 	struct hv_device *hdev = ndev_ctx->device_ctx;
 	struct netvsc_device *nvdev;
 	struct rndis_device *rdev;
+	bool rss_failed = false;
 	struct bpf_prog *prog;
 	int ret = 0;
 
@@ -1036,6 +1053,21 @@ static int netvsc_attach(struct net_device *ndev,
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
 
@@ -1066,6 +1098,14 @@ static int netvsc_attach(struct net_device *ndev,
 			netif_carrier_on(ndev);
 	}
 
+	/* Check whether the custom RSS table was lost and notify ethtool. */
+	if (netif_is_rxfh_configured(ndev) &&
+	    (rss_failed || !ndev_ctx->rx_table_sz ||
+	     ndev_ctx->rx_table_sz != dev_info->rss_indir_size ||
+	     memcmp(ndev_ctx->rx_table, dev_info->rss_indir_table,
+		    dev_info->rss_indir_size * sizeof(*ndev_ctx->rx_table))))
+		ethtool_rxfh_indir_lost(ndev);
+
 	return 0;
 
 err2:
@@ -2719,6 +2759,11 @@ static int netvsc_suspend(struct hv_device *dev)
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
index 962251327506..01f3858e212d 100644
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
+		restore_rss_table = netif_is_rxfh_configured(ndev) &&
+				    dev_info->rss_indir_size ==
+				    ndev_ctx->rx_table_sz;
+		for (i = 0; restore_rss_table && i < ndev_ctx->rx_table_sz; i++)
+			if (dev_info->rss_indir_table[i] >= nvdev->num_chn)
+				restore_rss_table = false;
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
@@ -1570,11 +1588,9 @@ struct netvsc_device *rndis_filter_device_add(struct hv_device *dev,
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
@@ -1598,6 +1614,13 @@ struct netvsc_device *rndis_filter_device_add(struct hv_device *dev,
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

