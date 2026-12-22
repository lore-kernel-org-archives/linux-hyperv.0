Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944366;
	b=FcrK6LcPjVNVJQWyMi/pAL0JB30j4H2FN96LbD7qmuBQc675UM7imlcaUMg9QpnCkEQ+
	 LtidNvevFTUFR6emXfDXHBNyn146Mz2ddoEXDc2jmMIdtgPA44AML7CIIoHIIOk3ouxmD
	 noMiAz0h+HQzV5NpTGUXgATyo69xtszPpBPPk5TtWJWioggmOgwWkabW1ytqpFDk/bA8d
	 SRo9tuvj5AMrYDKkmShPQ93EatEJtcgrTrBfLXd9gNzc80Ou3ivQIhGu7bpqITI2M6XY1
	 C5bXjSCeJ9equw0a2ZS3MPomHpUqkvRztBkGvt8Z3WIsC3rhdCeVkQE7zW2O/SBS/5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944366;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gXzPhko1Ck3Mfx9keW5rT0fsrRgikmrWoTQRxp4yEtA=;
	b=n4hs2ynzACNpqTfaJSFzcrgzjcFmpFiKFjq1spb8JF942OxtWdBDEE1QtnclgjxQxivD
	 CBMCFyXhTyGDkKYrBjo360Pd58H6ZE0KcXL98ZlH5JT8x24QLCXn5FjefpJJ0vPkexQUr
	 nSvmiuVuEal2k0SLXiVaLLVsTX+LbXr89SHZs4oZra2COWORDg78ARSEBZedb14IR8zTF
	 LTqCVDaJG2L9TY1AyOkZfaDc1reMMqbv6zHtFCV1cQ6jt1wOVImygU3hw3iRcdl0M0ph5
	 /WO6OERmFR3b+a9ahBuqi48r6I1kznDvN7hC7BHI+ShgiXj3SnoQQ2cAxSFPTmikP3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=mxD2j3Ww;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 55026606A681;
	Tue, 22 Dec 2026 12:59:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55026606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=mxD2j3Ww
Received: by linux.microsoft.com (Postfix, from userid 1173)
	id EA26D20B716B; Tue, 22 Dec 2026 04:59:25 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com EA26D20B716B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797944365;
	bh=gXzPhko1Ck3Mfx9keW5rT0fsrRgikmrWoTQRxp4yEtA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=mxD2j3WwgewDENrkPXWSSqfPfQQJR8ja9tDiVwpTHGDi2jbsjUVZyhO+/iBZiSfqU
	 fSUjc6HADk++1cPdarOot86uHU2kTzZFD6FZvlrpLxiFzW8zRns1QLNv0qqXIbjBd6
	 nawTMyx6YvT8NV0tSD4D90KkB74bUXTD/sgxGuDE=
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
Subject: [PATCH v2 5/9] net: hv_netvsc: disable a sub channel NAPI exactly once
Date: Tue, 22 Dec 2026 04:58:56 -0800
Message-ID: <20261222125904.95118-6-ernis@linux.microsoft.com>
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

A failed subchannel OPEN disables NAPI. If device removal disables it
again, napi_disable() can hang. Primary-only fallback has the opposite
problem: it can delete a child NAPI that is still enabled.

Clear and drain the subchannel creation callback before fallback or
removal tears down NAPI. Track whether each NAPI is enabled so teardown
disables it once before deleting it.

Fixes: ac5047671758 ("hv_netvsc: Disable NAPI before closing the VMBus channel")
Signed-off-by: Erni Sri Satya Vennela <ernis@linux.microsoft.com>
---
Changes in v2:
- Clear and drain the subchannel creation callback before fallback or
  device removal tears down NAPI.
- Use a bool for napi_enabled now that the callback is drained.
- Add a Fixes tag.
---
 drivers/net/hyperv/hyperv_net.h   | 14 ++++++++++++++
 drivers/net/hyperv/netvsc.c       | 24 +++++++++++++++++-------
 drivers/net/hyperv/netvsc_drv.c   |  1 +
 drivers/net/hyperv/rndis_filter.c |  3 ++-
 4 files changed, 34 insertions(+), 8 deletions(-)

diff --git a/drivers/net/hyperv/hyperv_net.h b/drivers/net/hyperv/hyperv_net.h
index 4841367fd..c5528f71b 100644
--- a/drivers/net/hyperv/hyperv_net.h
+++ b/drivers/net/hyperv/hyperv_net.h
@@ -1136,6 +1136,7 @@ struct netvsc_channel {
 	void *recv_buf; /* buffer to copy packets out from the receive buffer */
 	const struct vmpacket_descriptor *desc;
 	struct napi_struct napi;
+	bool napi_enabled;
 	struct multi_send_data msd;
 	struct multi_recv_comp mrc;
 	atomic_t queue_sends;
@@ -1149,6 +1150,19 @@ struct netvsc_channel {
 	struct netvsc_stats_rx rx_stats;
 };
 
+/*
+ * Disable a channel NAPI once.  Callers either run inside netvsc_sc_open() or
+ * after vmbus_set_sc_create_callback(..., NULL) has drained it.
+ */
+static inline void netvsc_napi_disable(struct netvsc_channel *nvchan)
+{
+	if (!nvchan->napi_enabled)
+		return;
+
+	nvchan->napi_enabled = false;
+	napi_disable(&nvchan->napi);
+}
+
 /* Per netvsc device */
 struct netvsc_device {
 	u32 nvsp_version;
diff --git a/drivers/net/hyperv/netvsc.c b/drivers/net/hyperv/netvsc.c
index fc6548b16..8d49930e9 100644
--- a/drivers/net/hyperv/netvsc.c
+++ b/drivers/net/hyperv/netvsc.c
@@ -117,8 +117,15 @@ static void netvsc_subchan_work(struct work_struct *w)
 			netif_device_attach(rdev->ndev);
 		} else {
 			/* fallback to only primary channel */
-			for (i = 1; i < nvdev->num_chn; i++)
-				netif_napi_del(&nvdev->chan_table[i].napi);
+			vmbus_set_sc_create_callback(nvdev->chan_table[0].channel,
+						     NULL);
+			for (i = 1; i < nvdev->num_chn; i++) {
+				struct netvsc_channel *nvchan =
+					&nvdev->chan_table[i];
+
+				netvsc_napi_disable(nvchan);
+				netif_napi_del(&nvchan->napi);
+			}
 
 			nvdev->max_chn = 1;
 			nvdev->num_chn = 1;
@@ -729,20 +736,22 @@ void netvsc_device_remove(struct hv_device *device)
 	netvsc_revoke_send_buf(device, net_device, ndev);
 
 	RCU_INIT_POINTER(net_device_ctx->nvdev, NULL);
+	vmbus_set_sc_create_callback(device->channel, NULL);
 
 	/* Disable NAPI and disassociate its context from the device. */
 	for (i = 0; i < net_device->num_chn; i++) {
+		struct netvsc_channel *nvchan = &net_device->chan_table[i];
+
 		/* See also vmbus_reset_channel_cb(). */
-		/* only disable enabled NAPI channel */
-		if (i < ndev->real_num_rx_queues) {
+		if (i < ndev->real_num_rx_queues && nvchan->napi_enabled) {
 			netif_queue_set_napi(ndev, i, NETDEV_QUEUE_TYPE_TX,
 					     NULL);
 			netif_queue_set_napi(ndev, i, NETDEV_QUEUE_TYPE_RX,
 					     NULL);
-			napi_disable(&net_device->chan_table[i].napi);
+			netvsc_napi_disable(nvchan);
 		}
 
-		netif_napi_del(&net_device->chan_table[i].napi);
+		netif_napi_del(&nvchan->napi);
 	}
 
 	/*
@@ -1836,6 +1845,7 @@ struct netvsc_device *netvsc_device_add(struct hv_device *device,
 	/* Enable NAPI handler before init callbacks */
 	netif_napi_add(ndev, &net_device->chan_table[0].napi, netvsc_poll);
 	napi_enable(&net_device->chan_table[0].napi);
+	net_device->chan_table[0].napi_enabled = true;
 	netif_queue_set_napi(ndev, 0, NETDEV_QUEUE_TYPE_RX,
 			     &net_device->chan_table[0].napi);
 	netif_queue_set_napi(ndev, 0, NETDEV_QUEUE_TYPE_TX,
@@ -1883,7 +1893,7 @@ struct netvsc_device *netvsc_device_add(struct hv_device *device,
 cleanup:
 	netif_queue_set_napi(ndev, 0, NETDEV_QUEUE_TYPE_TX, NULL);
 	netif_queue_set_napi(ndev, 0, NETDEV_QUEUE_TYPE_RX, NULL);
-	napi_disable(&net_device->chan_table[0].napi);
+	netvsc_napi_disable(&net_device->chan_table[0]);
 	netif_napi_del(&net_device->chan_table[0].napi);
 
 cleanup2:
diff --git a/drivers/net/hyperv/netvsc_drv.c b/drivers/net/hyperv/netvsc_drv.c
index 1d43c73fd..b6a099ee7 100644
--- a/drivers/net/hyperv/netvsc_drv.c
+++ b/drivers/net/hyperv/netvsc_drv.c
@@ -1034,6 +1034,7 @@ static int netvsc_attach(struct net_device *ndev,
 
 		/* if unavailable, just proceed with one queue */
 		if (ret) {
+			vmbus_set_sc_create_callback(hdev->channel, NULL);
 			nvdev->max_chn = 1;
 			nvdev->num_chn = 1;
 		}
diff --git a/drivers/net/hyperv/rndis_filter.c b/drivers/net/hyperv/rndis_filter.c
index 9b6c44979..2bafd9b31 100644
--- a/drivers/net/hyperv/rndis_filter.c
+++ b/drivers/net/hyperv/rndis_filter.c
@@ -1257,6 +1257,7 @@ static void netvsc_sc_open(struct vmbus_channel *new_sc)
 	 * out if napi was not enabled.
 	 */
 	napi_enable(&nvchan->napi);
+	nvchan->napi_enabled = true;
 	netif_queue_set_napi(ndev, chn_index, NETDEV_QUEUE_TYPE_RX,
 			     &nvchan->napi);
 	netif_queue_set_napi(ndev, chn_index, NETDEV_QUEUE_TYPE_TX,
@@ -1271,7 +1272,7 @@ static void netvsc_sc_open(struct vmbus_channel *new_sc)
 				     NULL);
 		netif_queue_set_napi(ndev, chn_index, NETDEV_QUEUE_TYPE_RX,
 				     NULL);
-		napi_disable(&nvchan->napi);
+		netvsc_napi_disable(nvchan);
 	}
 
 	if (atomic_inc_return(&nvscdev->open_chn) == nvscdev->num_chn)
-- 
2.34.1

