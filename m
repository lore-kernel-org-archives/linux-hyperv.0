Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944367;
	b=wighCYS1UwoKSpkbisi0vixNNYMWjqFH9UJMyVJ8OTd/pqWSZGC1WAPuMRKRc05v0fUf
	 mm/2WlLWiAtkvSQdQkF1Dz4AiMHCe+hiwXXnKebJ7g5B1nFepC85qT3SkVh/U8uYgRLVW
	 ZeFwwFsXRLrJZydB19aRJu2SgO/45hSom6D9SflWAcXdm8QJSbeT4BP6/9zs+UvGhx5L+
	 jGcQnhGPMOpZrRnCR00GAmvhKbLdgyIcTo9a5evGsFOphl7fqC13uVGiDmfiMYfi0ylDV
	 R5qHdFiCPPIxeSXOi3yBXKTRvN9B0RyAfmW7Nk7dPPMuUP5ta/tAZp784A2F1XLoszg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944367;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4FCi/Zmcb4RtEiLObacYPiW2zEvWno3PtKn+r/zYwqc=;
	b=zqnihnJjBB/BxDEy+3yXDUT84mhEKDx5yDU9mbTD5K83RW/Fh0PYV01O4a5okWaQwlGf
	 +hNPxWH5PLRsmwirOsLU+Rkq/QmfT1DT4Tt1yLinnj1l/ZaGVlUfxlbXSx9aTLVgoHzz2
	 7JzlTmSBRDwpmjT6xrfENm9xlJwaiBWynjWpbUjo/64f0FyrwgR3B90Y58YJ3ObPemoOR
	 hZ/xoGeAV4ufaQGScnF4Pz0V7ACudva5zyYevjuYqZ2r8UGyF2aG1cX+Tpel3k/v6GwWq
	 Tkjkez5+N5NnE3ZXkLThWjL9BbEQHCvFxJj+O2wPu8kcCA/7zC4UUbls8GKvlnAfnpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b="CylLp/fj";
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6F5E9606A6A6;
	Tue, 22 Dec 2026 12:59:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F5E9606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=CylLp/fj
Received: by linux.microsoft.com (Postfix, from userid 1173)
	id 133FE20B7185; Tue, 22 Dec 2026 04:59:26 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 133FE20B7185
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797944367;
	bh=4FCi/Zmcb4RtEiLObacYPiW2zEvWno3PtKn+r/zYwqc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=CylLp/fjWGnL/7dgH7MFll5PH/4A882LsKx6TE/cWeqK6cGnKZ3fy2JUqyZiV14j8
	 klQ8WdL7BB9eTP9KZShyX4o9PzMfHGuC3qP2pgG2WLqxRYNEz1KFKFHa3NnHLQ7hi9
	 qrxLTTkxD7YG/SqNaoiDyconRluWAGlxRLSo0UFQ=
From: Erni Sri Satya Vennela <ernis@linux.microsoft.com>
To: linux-hyperv@vger.kernel.org,
	netdev@vger.kernel.org,
	haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	juvazq@linux.microsoft.com,
	linmq006@gmail.com,
	gregkh@linuxfoundation.org,
	kys@microsoft.com,
	stephen@networkplumber.org,
	mikelley@microsoft.com,
	shradhagupta@linux.microsoft.com,
	parri.andrea@gmail.com
Cc: julius@bairaktaris.de,
	Erni Sri Satya Vennela <ernis@linux.microsoft.com>
Subject: [PATCH v2 6/9] net: hv_netvsc: give up sub channel setup when no sub channel opened
Date: Tue, 22 Dec 2026 04:58:57 -0800
Message-ID: <20261222125904.95118-7-ernis@linux.microsoft.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261222125904.95118-1-ernis@linux.microsoft.com>
References: <20261222125904.95118-1-ernis@linux.microsoft.com>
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

Failed OPEN attempts count toward subchannel setup completion. If all
OPENs fail, setup can still try to program RSS and wait for a host
response while holding RTNL.

Count successful OPENs separately and return -ENODEV before programming
RSS if the host granted subchannels but none opened.

Share primary-only cleanup between the setup worker and synchronous
attach. Drain the creation callback and clean up all registered child
NAPIs, including those for channels the host did not grant. On
synchronous fallback, publish one RX and one TX queue.

Signed-off-by: Erni Sri Satya Vennela <ernis@linux.microsoft.com>
---
Changes in v2:
- Share primary-only cleanup between the subchannel worker and
  synchronous attach, and use num_napi to clean up every child NAPI.
- Use an acquire read of open_chn before checking the OPEN results.
---
 drivers/net/hyperv/hyperv_net.h   |  4 +++
 drivers/net/hyperv/netvsc.c       | 46 ++++++++++++++++++-------------
 drivers/net/hyperv/netvsc_drv.c   | 10 +++++--
 drivers/net/hyperv/rndis_filter.c | 13 +++++++--
 4 files changed, 49 insertions(+), 24 deletions(-)

diff --git a/drivers/net/hyperv/hyperv_net.h b/drivers/net/hyperv/hyperv_net.h
index c5528f71b..65baac451 100644
--- a/drivers/net/hyperv/hyperv_net.h
+++ b/drivers/net/hyperv/hyperv_net.h
@@ -226,6 +226,8 @@ struct netvsc_device *netvsc_device_add(struct hv_device *device,
 					const struct netvsc_device_info *info);
 int netvsc_alloc_recv_comp_ring(struct netvsc_device *net_device, u32 q_idx);
 void netvsc_device_remove(struct hv_device *device);
+void netvsc_subchannel_fallback(struct net_device *ndev,
+				struct netvsc_device *nvdev);
 int netvsc_send(struct net_device *net,
 		struct hv_netvsc_packet *packet,
 		struct rndis_message *rndis_msg,
@@ -1199,10 +1201,12 @@ struct netvsc_device {
 
 	u32 max_chn;
 	u32 num_chn;
+	u32 num_napi;	/* Registered NAPI entries, including the primary. */
 
 	u32 netvsc_gso_max_size;
 
 	atomic_t open_chn;
+	atomic_t open_chn_ok;
 	struct work_struct subchan_work;
 	wait_queue_head_t subchan_open;
 
diff --git a/drivers/net/hyperv/netvsc.c b/drivers/net/hyperv/netvsc.c
index 8d49930e9..624a73e01 100644
--- a/drivers/net/hyperv/netvsc.c
+++ b/drivers/net/hyperv/netvsc.c
@@ -93,6 +93,26 @@ int netvsc_switch_datapath(struct net_device *ndev, bool vf)
 	return 0;
 }
 
+void netvsc_subchannel_fallback(struct net_device *ndev,
+				struct netvsc_device *nvdev)
+{
+	int i;
+
+	vmbus_set_sc_create_callback(nvdev->chan_table[0].channel, NULL);
+	for (i = 1; i < nvdev->num_napi; i++) {
+		struct netvsc_channel *nvchan = &nvdev->chan_table[i];
+
+		netif_queue_set_napi(ndev, i, NETDEV_QUEUE_TYPE_TX, NULL);
+		netif_queue_set_napi(ndev, i, NETDEV_QUEUE_TYPE_RX, NULL);
+		netvsc_napi_disable(nvchan);
+		netif_napi_del(&nvchan->napi);
+	}
+
+	nvdev->num_napi = 1;
+	nvdev->max_chn = 1;
+	nvdev->num_chn = 1;
+}
+
 /* Worker to setup sub channels on initial setup
  * Initial hotplug event occurs in softirq context
  * and can't wait for channels.
@@ -102,7 +122,7 @@ static void netvsc_subchan_work(struct work_struct *w)
 	struct netvsc_device *nvdev =
 		container_of(w, struct netvsc_device, subchan_work);
 	struct rndis_device *rdev;
-	int i, ret;
+	int ret;
 
 	/* Avoid deadlock with device removal already under RTNL */
 	if (!rtnl_trylock()) {
@@ -113,23 +133,10 @@ static void netvsc_subchan_work(struct work_struct *w)
 	rdev = nvdev->extension;
 	if (rdev) {
 		ret = rndis_set_subchannel(rdev->ndev, nvdev, NULL);
-		if (ret == 0) {
+		if (!ret)
 			netif_device_attach(rdev->ndev);
-		} else {
-			/* fallback to only primary channel */
-			vmbus_set_sc_create_callback(nvdev->chan_table[0].channel,
-						     NULL);
-			for (i = 1; i < nvdev->num_chn; i++) {
-				struct netvsc_channel *nvchan =
-					&nvdev->chan_table[i];
-
-				netvsc_napi_disable(nvchan);
-				netif_napi_del(&nvchan->napi);
-			}
-
-			nvdev->max_chn = 1;
-			nvdev->num_chn = 1;
-		}
+		else
+			netvsc_subchannel_fallback(rdev->ndev, nvdev);
 	}
 
 	rtnl_unlock();
@@ -739,7 +746,7 @@ void netvsc_device_remove(struct hv_device *device)
 	vmbus_set_sc_create_callback(device->channel, NULL);
 
 	/* Disable NAPI and disassociate its context from the device. */
-	for (i = 0; i < net_device->num_chn; i++) {
+	for (i = 0; i < net_device->num_napi; i++) {
 		struct netvsc_channel *nvchan = &net_device->chan_table[i];
 
 		/* See also vmbus_reset_channel_cb(). */
@@ -748,9 +755,9 @@ void netvsc_device_remove(struct hv_device *device)
 					     NULL);
 			netif_queue_set_napi(ndev, i, NETDEV_QUEUE_TYPE_RX,
 					     NULL);
-			netvsc_napi_disable(nvchan);
 		}
 
+		netvsc_napi_disable(nvchan);
 		netif_napi_del(&nvchan->napi);
 	}
 
@@ -1844,6 +1851,7 @@ struct netvsc_device *netvsc_device_add(struct hv_device *device,
 
 	/* Enable NAPI handler before init callbacks */
 	netif_napi_add(ndev, &net_device->chan_table[0].napi, netvsc_poll);
+	net_device->num_napi = 1;
 	napi_enable(&net_device->chan_table[0].napi);
 	net_device->chan_table[0].napi_enabled = true;
 	netif_queue_set_napi(ndev, 0, NETDEV_QUEUE_TYPE_RX,
diff --git a/drivers/net/hyperv/netvsc_drv.c b/drivers/net/hyperv/netvsc_drv.c
index b6a099ee7..229ad7cb4 100644
--- a/drivers/net/hyperv/netvsc_drv.c
+++ b/drivers/net/hyperv/netvsc_drv.c
@@ -1034,9 +1034,13 @@ static int netvsc_attach(struct net_device *ndev,
 
 		/* if unavailable, just proceed with one queue */
 		if (ret) {
-			vmbus_set_sc_create_callback(hdev->channel, NULL);
-			nvdev->max_chn = 1;
-			nvdev->num_chn = 1;
+			netvsc_subchannel_fallback(ndev, nvdev);
+			ret = netif_set_real_num_queues(ndev, 1, 1);
+			if (ret) {
+				netdev_err(ndev, "failed to set fallback queue counts: %d\n",
+					   ret);
+				goto err1;
+			}
 		}
 	}
 
diff --git a/drivers/net/hyperv/rndis_filter.c b/drivers/net/hyperv/rndis_filter.c
index 2bafd9b31..09e4a0284 100644
--- a/drivers/net/hyperv/rndis_filter.c
+++ b/drivers/net/hyperv/rndis_filter.c
@@ -1273,6 +1273,8 @@ static void netvsc_sc_open(struct vmbus_channel *new_sc)
 		netif_queue_set_napi(ndev, chn_index, NETDEV_QUEUE_TYPE_RX,
 				     NULL);
 		netvsc_napi_disable(nvchan);
+	} else {
+		atomic_inc(&nvscdev->open_chn_ok);
 	}
 
 	if (atomic_inc_return(&nvscdev->open_chn) == nvscdev->num_chn)
@@ -1326,9 +1328,14 @@ int rndis_set_subchannel(struct net_device *ndev,
 	nvdev->num_chn = 1 +
 		init_packet->msg.v5_msg.subchn_comp.num_subchannels;
 
-	/* wait for all sub channels to open */
+	/* Read OPEN results after observing all completion updates. */
 	wait_event(nvdev->subchan_open,
-		   atomic_read(&nvdev->open_chn) == nvdev->num_chn);
+		   atomic_read_acquire(&nvdev->open_chn) == nvdev->num_chn);
+
+	if (nvdev->num_chn > 1 && !atomic_read(&nvdev->open_chn_ok)) {
+		netdev_err(ndev, "no sub channel could be opened\n");
+		return -ENODEV;
+	}
 
 	for (i = 0; i < VRSS_SEND_TAB_SIZE; i++)
 		ndev_ctx->tx_table[i] = i % nvdev->num_chn;
@@ -1578,6 +1585,7 @@ struct netvsc_device *rndis_filter_device_add(struct hv_device *dev,
 	}
 
 	atomic_set(&net_device->open_chn, 1);
+	atomic_set(&net_device->open_chn_ok, 0);
 	vmbus_set_sc_create_callback(dev->channel, netvsc_sc_open);
 
 	for (i = 1; i < net_device->num_chn; i++) {
@@ -1592,6 +1600,7 @@ struct netvsc_device *rndis_filter_device_add(struct hv_device *dev,
 	for (i = 1; i < net_device->num_chn; i++)
 		netif_napi_add(net, &net_device->chan_table[i].napi,
 			       netvsc_poll);
+	net_device->num_napi = net_device->num_chn;
 
 	return net_device;
 
-- 
2.34.1

