Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609023;
	b=bALWUqaCT3krrdUXjJbTqoJGgtvi1QQuvyFAy5XHX4PPlYYrnm9krJiBUbKjdcqqVps3
	 MrUNWpWr0xYxgpE7Itz3gl8RU6RroGyopjx63mvRq31vJpz2YsW+PtKM3Y8RPyMvWRdvp
	 wu52DVsHj+q2czYWd8dSDLCOZMJIl/5yeUMPcW2ow/3Y0bTgETOS5k8o8fn95v/FkvCuP
	 j+8lSo98FhjsCIlnQgzV3Yu5qEPa9cZn5Iex4KhJp4HRES59D4/vRaR4WmpivKe8X5QNg
	 8ofAr3ceSPcfJn3aYaRRJgKndFtdKCL+wCyzU6FgOCjdpVIuiVx8hl37FyKmGM2CJwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=U2vmL4fxIZ52iCYJmAkg8x8QJvxaLfYTvtaJCaKBe7E=;
	b=PDQgfk1oODJOn+i7UQmcboAAdqLjJ5Xny1lpcZqxFJeQ99QpEUCHvGI5JA2qyyUd+RPT
	 ZvEMFJyYIDYI49G4BaRgRaDL7cjYmep8MlrHC17b1/axCNc+XKcPX38reMtroB5QAJUcm
	 OYfuKJRKDGAjFzCTH4GAl1WKvsqqryhur0G36k78C2fFD9bpRyeTiECkBJXr46PWuaFpZ
	 lt6yhum3jzBsA2F/IHNGRBEZmRjn2emj+NKLaXp+UHBiitPerJIXM7q4FrRRyV3v0qdCa
	 MPS9B/NVwr43/xmfMfwnDrh54gB6rXbbWSWrkY07R0uYS/SdPRej7Bx9wMaQjZ3cryw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=o4fJUJGX;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAA23606A338
	for <linux-hyperv@vger.kernel.org>; Fri, 18 Dec 2026 15:50:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAA23606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=o4fJUJGX
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5588e01920so146842666b.0
        for <linux-hyperv@vger.kernel.org>; Fri, 18 Dec 2026 07:50:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797609021; x=1798213821; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U2vmL4fxIZ52iCYJmAkg8x8QJvxaLfYTvtaJCaKBe7E=;
        b=o4fJUJGXX7wGpr/ZJB55PrKvsJbiyyDubMm1aT0wN5ZC7BbWwJHo9QHm6XM8hraPNJ
         rqvlhfQUWBk1uEGgN4xoRrmabAzwTY5zqhVNmiEVZGdproZ5nl21Tv+v01EbAlFTPcM6
         6iQBx5O0RNuAm/1L4Yeb3xXgdJrWjQNN5FuvlSwAcJOCWkkJrRtOrv/r2D6unXAmQee+
         xyuh1B2vgs6zbbcc8T/ZCabzMdijRZbpNA59tUQGwRJGgQ6QTiSgn5Zi7W1rvf8yYOtn
         v3k5SB/gP4MKd/IbrSESHJLMD+PpyVtddQxd1l3U8AD43OliCktohLl7TrxOgFmAvrQF
         w7Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797609021; x=1798213821;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=U2vmL4fxIZ52iCYJmAkg8x8QJvxaLfYTvtaJCaKBe7E=;
        b=T8XEWxf8zla9qnzM2gvf1kHWg+CJ5HU8yprljoJBHOo8I2lMTenekczs+r7qO/TIml
         Csv+3PFyxEZjCwSdjECzaEF6IjwqWIHYsmiXqksZ+65BLspJbRY3Ol7cSQts2ULuDbL3
         Qlf/UbBezNQSY4CsAMLtp61RLNGtCgVHnpmwQezMrdtVEelIRoX2TqEEKaBn166IiEuw
         uyAuXtRAtsN1D261BDdaGsmXdBC0EjbiD064YXIlyT3wvWc2jDojSCwfeIwtnvECunDq
         hnm1mIWGn4aRk4RHQGHGtQupFZZ/OEehzKt8Xegi2Sk6mZgjDBWW/TRnv+/8qhkRXBpC
         Br1w==
X-Forwarded-Encrypted: i=1; AL+hErGtFX2qtDOoueG/Nw39u4p0TS5KxMbHRNFGr1i933IG8J1V3rloHuhYk5LbOtqnNWj/WQ0vEiXsTCOQDUY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMJcOZqSrA9Nzksad4EJ8a6vbrKBgNKtf+dOiXJAMdajd0Sk2u
	Xsed+UoX2p6Ks9vAZ2ENzjeY7W61WziQqbKuQ1mX9JQ2gH33eh2PGFeaiw3GO8KN2g==
X-Gm-Gg: AZFdTZdJO6MDXtAmCMKISAc+dTDRzZtkAs3ENkG05l59K2y3B/FRZeW788RhJUYXP5A
	uTw0UhNEE0C/0+ESJtEDS1SIfzItUQWSjV9nk6y3eMqwmNv/xeLQACiYprh6Mj81DUxdHZF2r39
	xfRmL/nQc3DibC0PNFBluXEMn8yrI5YDFPe9t7VO+IW5YpC2Ozb0Sy9stQAJiAL/QCRKzT8GFCq
	wi0BStYCQb7Gzc8S+wDExpcpzFs45+Xz6y3vkU//MAysTWGG/eO3ko4rH748B9Jh4WRNE3D1xRB
	UiC3YeUjsNz/sYziT7GIqLjhWeI2/PGqfQEYDJny5Q55Gu/8w/tRzwvWobZ/0lES/x/yZD0To9i
	3OMobEaY+DofEqZRPFpvifYCyLoxBkqCh5kSBL7ayaOIfqEWIFLx3z4nbbPyIHEM+ZaMVrVSCL5
	O15y5oluj1u33m1on+A595f8/IhzR1oMml1aRnjZsoF4/jQPdjvmTM8pgVS3/fK8Ph/BRPRsvvW
	lw9jXy55xylEka41erE45gbwtLrvGzn0Oqlv3a6gpUKbYjnGx7JxkkV/a6qM8IkmLRkSHNtZAMn
	gWGSfpDlTOjJf2HDwYuX6oeslFaazb+L3TJAm0rq8vmEptQ8JJ58Iz9NVSZTaZ8kZb5VsNGoCJH
	RqoDYbiij3ELHXEmA/gyiv1rWZeOB4+84VdWY1Gxi2698S93EL4qM77KB7qRpFb27SjQCOiguCe
	bmTMnexGkkjvVFljBG8QBcjP3mv/9H5Z3sls0+jf5FAXnLfCaNy8MuAeskbsu7BgX0MrnvZq44T
	js7WE0Vof4PZHnH8xr2FAxgcU+ROeqGIltNbcX2lTnHWuas3nPbDrlXTa7o/We8vIlpjSnixYZM
	VypQjePHr+cHBAZ7zEagJRfEldszzyBnxsxw1h+fmVHiynHqpZlz6+/K
X-Received: by 2002:a17:907:3c86:b0:c52:5ee1:f2c with SMTP id a640c23a62f3a-c59914bd0demr24233966b.26.1797609021125;
        Fri, 18 Dec 2026 07:50:21 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.144.124])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8fe82325asm3317506a12.13.2026.12.18.07.50.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:50:20 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev@vger.kernel.org,
	linux-hyperv@vger.kernel.org
Cc: haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	ernis@linux.microsoft.com,
	stephen@networkplumber.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v2 1/2] hv_netvsc: delete the NAPIs of the channels a lower count drops
Date: Fri, 18 Dec 2026 16:50:17 +0100
Message-ID: <20261218155018.993217-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218155018.993217-1-julius@bairaktaris.de>
References: <20261218155018.993217-1-julius@bairaktaris.de>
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

rndis_filter_device_add() adds a NAPI for every channel it asks the host
for and fills the RSS indirection table for that count. The count is
lowered afterwards in three places, and none of them deletes the NAPIs
above the new count:

- rndis_set_subchannel() takes the number of sub channels the host
  granted, which can be lower than the number requested;
- netvsc_detach() sets it to 1 when it cancels a pending subchan_work;
- the fallback in netvsc_attach() sets it to 1.

netvsc_device_remove() deletes only num_chn NAPIs, so the others stay on
the napi_list of the net_device after the netvsc_device that holds them
is freed. The next netif_napi_add() for the device walks that list.

When the host grants fewer sub channels, the indirection table also keeps
entries for queues that do not exist, and rndis_set_subchannel() sends it
to the host.

Add netvsc_drop_channels(), which lowers num_chn and deletes the NAPIs
above the new count, and use it wherever num_chn is lowered, so that
num_chn is the number of NAPIs added on every path. Fill the indirection
table in rndis_set_subchannel() once the count is final; until then it
is all zeros, which points every entry at the primary channel.

Fixes: 8195b1396ec8 ("hv_netvsc: fix deadlock on hotplug")
Fixes: 3ffe64f1a641 ("hv_netvsc: split sub-channel setup into async and sync")
Fixes: 7b2ee50c0cd5 ("hv_netvsc: common detach logic")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: new (Sashiko on v1: NAPIs above the granted count never deleted).

 drivers/net/hyperv/hyperv_net.h   |  1 +
 drivers/net/hyperv/netvsc.c       | 26 +++++++++++++++++++++-----
 drivers/net/hyperv/netvsc_drv.c   |  4 ++--
 drivers/net/hyperv/rndis_filter.c | 19 ++++++++++---------
 4 files changed, 34 insertions(+), 16 deletions(-)

diff --git a/drivers/net/hyperv/hyperv_net.h b/drivers/net/hyperv/hyperv_net.h
index 4841367fdab2f..c6033c4a8fb64 100644
--- a/drivers/net/hyperv/hyperv_net.h
+++ b/drivers/net/hyperv/hyperv_net.h
@@ -226,6 +226,7 @@ struct netvsc_device *netvsc_device_add(struct hv_device *device,
 					const struct netvsc_device_info *info);
 int netvsc_alloc_recv_comp_ring(struct netvsc_device *net_device, u32 q_idx);
 void netvsc_device_remove(struct hv_device *device);
+void netvsc_drop_channels(struct netvsc_device *nvdev, u32 num_chn);
 int netvsc_send(struct net_device *net,
 		struct hv_netvsc_packet *packet,
 		struct rndis_message *rndis_msg,
diff --git a/drivers/net/hyperv/netvsc.c b/drivers/net/hyperv/netvsc.c
index fc6548b16c91e..a9d7afce4a753 100644
--- a/drivers/net/hyperv/netvsc.c
+++ b/drivers/net/hyperv/netvsc.c
@@ -93,6 +93,25 @@ int netvsc_switch_datapath(struct net_device *ndev, bool vf)
 	return 0;
 }
 
+/**
+ * netvsc_drop_channels - lower the channel count of a netvsc device
+ * @nvdev: the netvsc device
+ * @num_chn: the new channel count, at most @nvdev->num_chn
+ *
+ * rndis_filter_device_add() added a NAPI for every channel it asked the host
+ * for, and netvsc_device_remove() deletes only num_chn of them, so delete the
+ * NAPIs of the channels dropped here. They must not be enabled.
+ */
+void netvsc_drop_channels(struct netvsc_device *nvdev, u32 num_chn)
+{
+	u32 i;
+
+	for (i = num_chn; i < nvdev->num_chn; i++)
+		netif_napi_del(&nvdev->chan_table[i].napi);
+
+	nvdev->num_chn = num_chn;
+}
+
 /* Worker to setup sub channels on initial setup
  * Initial hotplug event occurs in softirq context
  * and can't wait for channels.
@@ -102,7 +121,7 @@ static void netvsc_subchan_work(struct work_struct *w)
 	struct netvsc_device *nvdev =
 		container_of(w, struct netvsc_device, subchan_work);
 	struct rndis_device *rdev;
-	int i, ret;
+	int ret;
 
 	/* Avoid deadlock with device removal already under RTNL */
 	if (!rtnl_trylock()) {
@@ -117,11 +136,8 @@ static void netvsc_subchan_work(struct work_struct *w)
 			netif_device_attach(rdev->ndev);
 		} else {
 			/* fallback to only primary channel */
-			for (i = 1; i < nvdev->num_chn; i++)
-				netif_napi_del(&nvdev->chan_table[i].napi);
-
+			netvsc_drop_channels(nvdev, 1);
 			nvdev->max_chn = 1;
-			nvdev->num_chn = 1;
 		}
 	}
 
diff --git a/drivers/net/hyperv/netvsc_drv.c b/drivers/net/hyperv/netvsc_drv.c
index 1d43c73fd73f1..beaa67c0c9194 100644
--- a/drivers/net/hyperv/netvsc_drv.c
+++ b/drivers/net/hyperv/netvsc_drv.c
@@ -985,7 +985,7 @@ static int netvsc_detach(struct net_device *ndev,
 
 	/* Don't try continuing to try and setup sub channels */
 	if (cancel_work_sync(&nvdev->subchan_work))
-		nvdev->num_chn = 1;
+		netvsc_drop_channels(nvdev, 1);
 
 	netvsc_xdp_set(ndev, NULL, NULL, nvdev);
 
@@ -1034,8 +1034,8 @@ static int netvsc_attach(struct net_device *ndev,
 
 		/* if unavailable, just proceed with one queue */
 		if (ret) {
+			netvsc_drop_channels(nvdev, 1);
 			nvdev->max_chn = 1;
-			nvdev->num_chn = 1;
 		}
 	}
 
diff --git a/drivers/net/hyperv/rndis_filter.c b/drivers/net/hyperv/rndis_filter.c
index 9622513275069..b42eaf44188c8 100644
--- a/drivers/net/hyperv/rndis_filter.c
+++ b/drivers/net/hyperv/rndis_filter.c
@@ -1290,6 +1290,7 @@ int rndis_set_subchannel(struct net_device *ndev,
 	struct net_device_context *ndev_ctx = netdev_priv(ndev);
 	struct hv_device *hv_dev = ndev_ctx->device_ctx;
 	struct rndis_device *rdev = nvdev->extension;
+	u32 num_subchn;
 	int i, ret;
 
 	ASSERT_RTNL();
@@ -1318,12 +1319,12 @@ int rndis_set_subchannel(struct net_device *ndev,
 	}
 
 	/* Check that number of allocated sub channel is within the expected range */
-	if (init_packet->msg.v5_msg.subchn_comp.num_subchannels > nvdev->num_chn - 1) {
+	num_subchn = init_packet->msg.v5_msg.subchn_comp.num_subchannels;
+	if (num_subchn > nvdev->num_chn - 1) {
 		netdev_err(ndev, "invalid number of allocated sub channel\n");
 		return -EINVAL;
 	}
-	nvdev->num_chn = 1 +
-		init_packet->msg.v5_msg.subchn_comp.num_subchannels;
+	netvsc_drop_channels(nvdev, 1 + num_subchn);
 
 	/* wait for all sub channels to open */
 	wait_event(nvdev->subchan_open,
@@ -1332,6 +1333,12 @@ int rndis_set_subchannel(struct net_device *ndev,
 	for (i = 0; i < VRSS_SEND_TAB_SIZE; i++)
 		ndev_ctx->tx_table[i] = i % nvdev->num_chn;
 
+	if (!netif_is_rxfh_configured(ndev)) {
+		for (i = 0; i < ndev_ctx->rx_table_sz; i++)
+			ndev_ctx->rx_table[i] =
+				ethtool_rxfh_indir_default(i, nvdev->num_chn);
+	}
+
 	/* ignore failures from setting rss parameters, still have channels */
 	if (dev_info)
 		rndis_filter_set_rss_param(rdev, dev_info->rss_key);
@@ -1570,12 +1577,6 @@ struct netvsc_device *rndis_filter_device_add(struct hv_device *dev,
 	/* We will use the given number of channels if available. */
 	net_device->num_chn = min(net_device->max_chn, device_info->num_chn);
 
-	if (!netif_is_rxfh_configured(net)) {
-		for (i = 0; i < ndc->rx_table_sz; i++)
-			ndc->rx_table[i] = ethtool_rxfh_indir_default(
-						i, net_device->num_chn);
-	}
-
 	atomic_set(&net_device->open_chn, 1);
 	vmbus_set_sc_create_callback(dev->channel, netvsc_sc_open);
 
-- 
2.53.0

