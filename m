Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796623524;
	b=Qsnluhr+EHCSHWJSEaJiDvfJqWQKFek0QRIHG5EwYGhJBYV2MZ+HlsQ3sKmo/A169Qks
	 5mGh/L+foNUdryg4pojeQdXsku4tRST15p0zCZq9wDg1rjw63H0FyutAErpEwrolkiMGA
	 d+n9uHhP/lkoxv/l/AkmzM59Yw/marjownrfz/jeuqNetxnTRBQq4xA5fn3AggUqmycwI
	 80+lxyo3oGC66Pf7uDpFwcYT+ffPlndA6uCdQb69gbLoIxgHqCzrcB5DNYYe6NzIrlXGf
	 95JpHvMgkw4b/oPW6WBn4m9y4ty4qp6oSUa0lgI8h2QrTbASLEHXNkp1nKnqA2Emn/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796623524;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+xMRh8eGuyqkMx1tXkIcJVED09Nr0OgUI+Pfj6gmD94=;
	b=bShz311B0Ub4y1TlCKgtfguaXO9iU5JDEyet74gMFmlJ1q9UtJVyuEsuz144L279qN6J
	 6UTiD81MQDUIOMtZbUy+3WusyhfMHKMFZL9n2qLzWzDKTsxPkzMFPo9ttRnTSuMPbMcG4
	 yqjNzBwDd9lq6YRR0RZWlkuO4Ot23YiKzepye7BkUAMyW9KRbmlMX449juUH0D1JpFxNn
	 wA5TWs0HXY2DZWPL+3skrCYXxxd9J+N+JfDf46Te+DQCavgGQpj0bWOYoHiIRyRtfiG5K
	 aVlg5noUL6qyVwDYsQd0+jjn0xXPraeBHh/jNO56DzF5cyzaRUERRlhOALWU4kmspHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=aJqZMIaU;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8B60160A2600;
	Mon,  7 Dec 2026 06:05:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B60160A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=aJqZMIaU
Received: by linux.microsoft.com (Postfix, from userid 1173)
	id BA3AB20B7179; Sun,  6 Dec 2026 22:05:16 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com BA3AB20B7179
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796623516;
	bh=+xMRh8eGuyqkMx1tXkIcJVED09Nr0OgUI+Pfj6gmD94=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=aJqZMIaU3nxykACeeZdaTQrMdwKwR7z8ouoErviQJb0k1ZPgWM8tEH6sixIL4SCVA
	 qgH1OORrTj3gBrvs/N7nG18W0PqLjWxVnR9RuDQhF44rzMptWBGbHRvEfRAG0Kcze2
	 hcvotUEO4JzSCLTK+6FDn1t/214kcOk9AKa8fwAY=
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
	kys@microsoft.com
Cc: Erni Sri Satya Vennela <ernis@linux.microsoft.com>
Subject: [PATCH 6/9] net: hv_netvsc: give up sub channel setup when no sub channel opened
Date: Sun,  6 Dec 2026 22:05:06 -0800
Message-ID: <20261207060510.511998-7-ernis@linux.microsoft.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261207060510.511998-1-ernis@linux.microsoft.com>
References: <20261207060510.511998-1-ernis@linux.microsoft.com>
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

The subchannel completion count includes failed OPEN attempts.
Consequently, setup can continue to RSS programming even when no child
opened, potentially waiting for a host response during removal while
holding RTNL.

Count successful opens separately. When additional channels were
requested but none opened, return -ENODEV before programming RSS. The
existing error path can fall back to the primary channel instead.

NAPI registrations outlive the active channel count on fallback. Track
registered entries separately so teardown deletes them all, and publish
one RX and one TX queue on synchronous fallback.

Signed-off-by: Erni Sri Satya Vennela <ernis@linux.microsoft.com>
---
 drivers/net/hyperv/hyperv_net.h   |  2 ++
 drivers/net/hyperv/netvsc.c       |  8 +++++---
 drivers/net/hyperv/netvsc_drv.c   |  6 ++++++
 drivers/net/hyperv/rndis_filter.c | 16 ++++++++++++++++
 4 files changed, 29 insertions(+), 3 deletions(-)

diff --git a/drivers/net/hyperv/hyperv_net.h b/drivers/net/hyperv/hyperv_net.h
index 503f844fe..59b8a23ec 100644
--- a/drivers/net/hyperv/hyperv_net.h
+++ b/drivers/net/hyperv/hyperv_net.h
@@ -1203,10 +1203,12 @@ struct netvsc_device {
 
 	u32 max_chn;
 	u32 num_chn;
+	u32 num_napi;	/* Registered NAPI entries, including the primary. */
 
 	u32 netvsc_gso_max_size;
 
 	atomic_t open_chn;
+	atomic_t open_chn_ok;
 	struct work_struct subchan_work;
 	wait_queue_head_t subchan_open;
 
diff --git a/drivers/net/hyperv/netvsc.c b/drivers/net/hyperv/netvsc.c
index 0a7040d3c..4bdbbf778 100644
--- a/drivers/net/hyperv/netvsc.c
+++ b/drivers/net/hyperv/netvsc.c
@@ -117,7 +117,7 @@ static void netvsc_subchan_work(struct work_struct *w)
 			netif_device_attach(rdev->ndev);
 		} else {
 			/* fallback to only primary channel */
-			for (i = 1; i < nvdev->num_chn; i++) {
+			for (i = 1; i < nvdev->num_napi; i++) {
 				struct netvsc_channel *nvchan =
 					&nvdev->chan_table[i];
 
@@ -131,6 +131,7 @@ static void netvsc_subchan_work(struct work_struct *w)
 				netif_napi_del(&nvchan->napi);
 			}
 
+			nvdev->num_napi = 1;
 			nvdev->max_chn = 1;
 			nvdev->num_chn = 1;
 		}
@@ -742,7 +743,7 @@ void netvsc_device_remove(struct hv_device *device)
 	RCU_INIT_POINTER(net_device_ctx->nvdev, NULL);
 
 	/* Disable NAPI and disassociate its context from the device. */
-	for (i = 0; i < net_device->num_chn; i++) {
+	for (i = 0; i < net_device->num_napi; i++) {
 		struct netvsc_channel *nvchan = &net_device->chan_table[i];
 
 		/* See also vmbus_reset_channel_cb(). */
@@ -757,9 +758,9 @@ void netvsc_device_remove(struct hv_device *device)
 					     NULL);
 			netif_queue_set_napi(ndev, i, NETDEV_QUEUE_TYPE_RX,
 					     NULL);
-			netvsc_napi_disable(nvchan);
 		}
 
+		netvsc_napi_disable(nvchan);
 		netif_napi_del(&nvchan->napi);
 	}
 
@@ -1853,6 +1854,7 @@ struct netvsc_device *netvsc_device_add(struct hv_device *device,
 
 	/* Enable NAPI handler before init callbacks */
 	netif_napi_add(ndev, &net_device->chan_table[0].napi, netvsc_poll);
+	net_device->num_napi = 1;
 	napi_enable(&net_device->chan_table[0].napi);
 	atomic_set(&net_device->chan_table[0].napi_enabled, 1);
 	netif_queue_set_napi(ndev, 0, NETDEV_QUEUE_TYPE_RX,
diff --git a/drivers/net/hyperv/netvsc_drv.c b/drivers/net/hyperv/netvsc_drv.c
index 1d43c73fd..3db5703d1 100644
--- a/drivers/net/hyperv/netvsc_drv.c
+++ b/drivers/net/hyperv/netvsc_drv.c
@@ -1036,6 +1036,12 @@ static int netvsc_attach(struct net_device *ndev,
 		if (ret) {
 			nvdev->max_chn = 1;
 			nvdev->num_chn = 1;
+			ret = netif_set_real_num_queues(ndev, 1, 1);
+			if (ret) {
+				netdev_err(ndev, "failed to set fallback queue counts: %d\n",
+					   ret);
+				goto err1;
+			}
 		}
 	}
 
diff --git a/drivers/net/hyperv/rndis_filter.c b/drivers/net/hyperv/rndis_filter.c
index 3a4972186..615c0e440 100644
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
@@ -1330,6 +1332,18 @@ int rndis_set_subchannel(struct net_device *ndev,
 	wait_event(nvdev->subchan_open,
 		   atomic_read(&nvdev->open_chn) == nvdev->num_chn);
 
+	/* Read OPEN results after observing the completion count. */
+	smp_rmb();
+
+	/*
+	 * open_chn counts the sub channels netvsc_sc_open() was called for,
+	 * not the ones that opened.  If none opened, the device is gone.
+	 */
+	if (nvdev->num_chn > 1 && !atomic_read(&nvdev->open_chn_ok)) {
+		netdev_err(ndev, "no sub channel could be opened, device is gone\n");
+		return -ENODEV;
+	}
+
 	for (i = 0; i < VRSS_SEND_TAB_SIZE; i++)
 		ndev_ctx->tx_table[i] = i % nvdev->num_chn;
 
@@ -1578,6 +1592,7 @@ struct netvsc_device *rndis_filter_device_add(struct hv_device *dev,
 	}
 
 	atomic_set(&net_device->open_chn, 1);
+	atomic_set(&net_device->open_chn_ok, 0);
 	vmbus_set_sc_create_callback(dev->channel, netvsc_sc_open);
 
 	for (i = 1; i < net_device->num_chn; i++) {
@@ -1592,6 +1607,7 @@ struct netvsc_device *rndis_filter_device_add(struct hv_device *dev,
 	for (i = 1; i < net_device->num_chn; i++)
 		netif_napi_add(net, &net_device->chan_table[i].napi,
 			       netvsc_poll);
+	net_device->num_napi = net_device->num_chn;
 
 	return net_device;
 
-- 
2.34.1

