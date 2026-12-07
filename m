Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796623525;
	b=u5y3UiXw4qk0AeSWDKud0aHtt1BYy7rUyuTgVxgJQmNpWbUo6Vdqg8mqjMEJDI2EW0SN
	 qKzmvHoGj4vBDqjGYT5RFIPHzNPKdSaRvqNKg62kTnYtRWPOlMKWFVc9wLT+QjyF46heF
	 UF5OHXlHpz+4mr6ENxDXqxhQF5icYYWfKdGvHSi0dPe4HeBsoBB/Fz2Yxkd7RRJSguL9w
	 adZhaiZXHTNpoIaUXIWTWQ4qUZFfq0tBPjQ19bPRyicC1BW967m3VNpRITiQf7Z6o+3Qc
	 B2KGjUXd37O6/j0oiUSTBBtq4OHSONlVhvgxumnkCCJ+QsalMDa8LYTDGX8Cq1oREOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796623525;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=W6ji2Tx2r2X6P5+ztOQruMdFeUbtLfKYkJDqtXr+Z4k=;
	b=vEXR6Y833XIz9djKWpzaH48pTl/FUf9/IrDzqEQNEHam7JZNWusMxTYrdQnz2sCs/OfC
	 rU5gwBD+CwiOMu8nqK/zsffEskzdb2RKjQedRqOsjwr29xv6yLfUjweCVcUdOqQ5/9RqG
	 Du6IYw7FxbNSPIQw/XvDd/AZ5twgcentmviNVdkq3y7NjoBE/SnTwVHXKBmj9ADAO0KDa
	 UHFVDsnRRN3DMKc2J2/yfKALoQQijldNd5KJdn6NQZEhJpn5dxl+/6GjIF39cPYQXnEOm
	 Fn1rZviypslYF4ACp7AUaVAb91YZG00ldsuLdK6hy5DdlFqmd8qZWYiT7gpeMm/P/Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=BddFhddI;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 704ED606A68C;
	Mon,  7 Dec 2026 06:05:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 704ED606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=BddFhddI
Received: by linux.microsoft.com (Postfix, from userid 1173)
	id A1E2220B7193; Sun,  6 Dec 2026 22:05:17 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com A1E2220B7193
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796623517;
	bh=W6ji2Tx2r2X6P5+ztOQruMdFeUbtLfKYkJDqtXr+Z4k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=BddFhddIPSPoph2Pmlk1ujvVy5hB0OA8/i5V0UwdBkeZyQBq5qnS8GXif9rgfc2g1
	 G/gjXTw8RrGTFn4fWtaN8KD+Tqv4WEmZ+0tBQ67LzVR69aUALsJwcRUZEp8HVPd0tD
	 5P9oqNMSovenrF5w7yn64wE0Kms4QGBuB2z+41io=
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
Subject: [PATCH 7/9] net: hv_netvsc: do not touch queue/NAPI association outside sub channel setup
Date: Sun,  6 Dec 2026 22:05:07 -0800
Message-ID: <20261207060510.511998-8-ernis@linux.microsoft.com>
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

Subchannel OPEN callbacks can outlive setup when it returns early on
rescind. A callback can leave queue-to-NAPI pointers behind if setup
ends between installing the pointers and handling an OPEN failure.

Publish queue-to-NAPI links under RTNL after OPEN attempts complete
and only for successful channels. At teardown, clear links for every
registered NAPI before deleting it.

Signed-off-by: Erni Sri Satya Vennela <ernis@linux.microsoft.com>
---
 drivers/net/hyperv/netvsc.c       | 16 ++--------------
 drivers/net/hyperv/rndis_filter.c | 19 +++++++++++--------
 2 files changed, 13 insertions(+), 22 deletions(-)

diff --git a/drivers/net/hyperv/netvsc.c b/drivers/net/hyperv/netvsc.c
index 4bdbbf778..a8f119734 100644
--- a/drivers/net/hyperv/netvsc.c
+++ b/drivers/net/hyperv/netvsc.c
@@ -746,20 +746,8 @@ void netvsc_device_remove(struct hv_device *device)
 	for (i = 0; i < net_device->num_napi; i++) {
 		struct netvsc_channel *nvchan = &net_device->chan_table[i];
 
-		/* See also vmbus_reset_channel_cb(). */
-		/*
-		 * netvsc_sc_open() already disables the NAPI of a sub channel
-		 * whose vmbus_open() failed, so only disable it if it is still
-		 * enabled.
-		 */
-		if (i < ndev->real_num_rx_queues &&
-		    atomic_read(&nvchan->napi_enabled)) {
-			netif_queue_set_napi(ndev, i, NETDEV_QUEUE_TYPE_TX,
-					     NULL);
-			netif_queue_set_napi(ndev, i, NETDEV_QUEUE_TYPE_RX,
-					     NULL);
-		}
-
+		netif_queue_set_napi(ndev, i, NETDEV_QUEUE_TYPE_TX, NULL);
+		netif_queue_set_napi(ndev, i, NETDEV_QUEUE_TYPE_RX, NULL);
 		netvsc_napi_disable(nvchan);
 		netif_napi_del(&nvchan->napi);
 	}
diff --git a/drivers/net/hyperv/rndis_filter.c b/drivers/net/hyperv/rndis_filter.c
index 615c0e440..d4e0bc5b9 100644
--- a/drivers/net/hyperv/rndis_filter.c
+++ b/drivers/net/hyperv/rndis_filter.c
@@ -1258,20 +1258,12 @@ static void netvsc_sc_open(struct vmbus_channel *new_sc)
 	 */
 	napi_enable(&nvchan->napi);
 	atomic_set(&nvchan->napi_enabled, 1);
-	netif_queue_set_napi(ndev, chn_index, NETDEV_QUEUE_TYPE_RX,
-			     &nvchan->napi);
-	netif_queue_set_napi(ndev, chn_index, NETDEV_QUEUE_TYPE_TX,
-			     &nvchan->napi);
 
 	ret = vmbus_open(new_sc, netvsc_ring_bytes,
 			 netvsc_ring_bytes, NULL, 0,
 			 netvsc_channel_cb, nvchan);
 	if (ret != 0) {
 		netdev_notice(ndev, "sub channel open failed: %d\n", ret);
-		netif_queue_set_napi(ndev, chn_index, NETDEV_QUEUE_TYPE_TX,
-				     NULL);
-		netif_queue_set_napi(ndev, chn_index, NETDEV_QUEUE_TYPE_RX,
-				     NULL);
 		netvsc_napi_disable(nvchan);
 	} else {
 		atomic_inc(&nvscdev->open_chn_ok);
@@ -1344,6 +1336,17 @@ int rndis_set_subchannel(struct net_device *ndev,
 		return -ENODEV;
 	}
 
+	for (i = 1; i < nvdev->num_chn; i++) {
+		struct netvsc_channel *nvchan = &nvdev->chan_table[i];
+
+		if (!atomic_read(&nvchan->napi_enabled))
+			continue;
+		netif_queue_set_napi(ndev, i, NETDEV_QUEUE_TYPE_RX,
+				     &nvchan->napi);
+		netif_queue_set_napi(ndev, i, NETDEV_QUEUE_TYPE_TX,
+				     &nvchan->napi);
+	}
+
 	for (i = 0; i < VRSS_SEND_TAB_SIZE; i++)
 		ndev_ctx->tx_table[i] = i % nvdev->num_chn;
 
-- 
2.34.1

