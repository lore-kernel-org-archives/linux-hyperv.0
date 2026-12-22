Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944368;
	b=JRe3vYlrXazSenMvPSoXeWwo2Wx/Oz0JY0xYcBPV3miHi+ahPKeqRUpnepkST6h0b5aN
	 Vvo162gjJ04SUKa4Cbv/4IEvsit45mh+MqSfqzPOROzzi/5Zz8jhrt6PYvsEllNLq3YAf
	 ndJwjPOnM8WxIbNV/AmjSZZVb2FLO75ZE+iYIxPpYYXXvWdwWdUIIQadqjhMMGVtXrYx8
	 2wwavFExsx9fG7DRjEwris6qjQKqNASuVEZqa3krANtYPeZpRCWMj03953cVa2LlM5YUD
	 cxUyzKqjqK3tKLjS5pzed8LIHmD8HPwNQlbfN7Dq+AmI0pn0o4P5xWr+4ARrcxEOYqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944368;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SNPBWL6tfpP1JBG5h7MZxLdPoh6CEsc6OSGwAJGLln0=;
	b=WT3MJthTtmJ9su6ArbiyEjDCrx6s1FRkcrA7+oe1KbrSnoLg7pyxgE2OWPfI8JQYBgRb
	 YnvgHPgwQY+okW9B+7wBCpKVkZFtn6ufWQGpwzg721+G4IR4t93Z/4vhjIFHNvQGC6+xn
	 3Ot5/Lin6chADoAqbwaEDqDVloTyOxx1sx8DNbSm4edZFcsA0Xmu1bR2cosbBFqWZIVSY
	 ySu7esjD2W0nZO2JsKeJDwD4mQ9Ekk2jotBK50f5O0oTzSdzOkeXzQ0ZSnOMeBvhI9irv
	 g18WTvjZQ+bAP/XklOxe4Bv5ibGpecafc8BYRcdDqAVeHUzrJATVsoY4BagFeDjs8Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=M3aCPoOJ;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 655B9606A681;
	Tue, 22 Dec 2026 12:59:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 655B9606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=M3aCPoOJ
Received: by linux.microsoft.com (Postfix, from userid 1173)
	id E663920B716F; Tue, 22 Dec 2026 04:59:27 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com E663920B716F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797944367;
	bh=SNPBWL6tfpP1JBG5h7MZxLdPoh6CEsc6OSGwAJGLln0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=M3aCPoOJqDOSTcT4ZiwazfBV6SQ9KTOlrFyvJ1yJeRJNpKfs2E93PHuAGtIO2oCLi
	 Za+3W0Hutxzxwtm6CszR3+cGEJcRny8TpzoJxQDZY3uuht0wotHxBp+h21uzUgQTN8
	 CGLvKFEkBFYF3zgTzyE0s1PqoDdBp389SIOqaa9Y=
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
Subject: [PATCH v2 7/9] net: hv_netvsc: do not touch queue/NAPI association outside sub channel setup
Date: Tue, 22 Dec 2026 04:58:58 -0800
Message-ID: <20261222125904.95118-8-ernis@linux.microsoft.com>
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

The subchannel OPEN callback sets queue-to-NAPI links outside RTNL and
before it knows whether the channel opened.

Set the links under RTNL after the OPEN attempts, and only for channels
that opened. During removal, clear the links for all registered NAPIs
before deleting them.

Signed-off-by: Erni Sri Satya Vennela <ernis@linux.microsoft.com>
---
Changes in v2:
- Use the bool napi_enabled from patch 5 when publishing queue-to-NAPI
  links, and keep the callback drain ahead of removal cleanup.
---
 drivers/net/hyperv/netvsc.c       | 10 ++--------
 drivers/net/hyperv/rndis_filter.c | 19 +++++++++++--------
 2 files changed, 13 insertions(+), 16 deletions(-)

diff --git a/drivers/net/hyperv/netvsc.c b/drivers/net/hyperv/netvsc.c
index 624a73e01..d1534a16c 100644
--- a/drivers/net/hyperv/netvsc.c
+++ b/drivers/net/hyperv/netvsc.c
@@ -749,14 +749,8 @@ void netvsc_device_remove(struct hv_device *device)
 	for (i = 0; i < net_device->num_napi; i++) {
 		struct netvsc_channel *nvchan = &net_device->chan_table[i];
 
-		/* See also vmbus_reset_channel_cb(). */
-		if (i < ndev->real_num_rx_queues && nvchan->napi_enabled) {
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
index 09e4a0284..ecd33ccc5 100644
--- a/drivers/net/hyperv/rndis_filter.c
+++ b/drivers/net/hyperv/rndis_filter.c
@@ -1258,20 +1258,12 @@ static void netvsc_sc_open(struct vmbus_channel *new_sc)
 	 */
 	napi_enable(&nvchan->napi);
 	nvchan->napi_enabled = true;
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
@@ -1337,6 +1329,17 @@ int rndis_set_subchannel(struct net_device *ndev,
 		return -ENODEV;
 	}
 
+	for (i = 1; i < nvdev->num_chn; i++) {
+		struct netvsc_channel *nvchan = &nvdev->chan_table[i];
+
+		if (!nvchan->napi_enabled)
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

