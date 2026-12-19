Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797711426;
	b=XLGljO7RIo4uhkv6lLV/GPbOJbWRa65k8pdZwdWezI5qfXGc/Bjunn06Vu7rfKtBoqAj
	 EiFyyzS4AjONqR+6O8F7j/wIsr0wJDmVLwRxUA+JERlsvc+O4IgqSNVf/pk0D6A90ldjI
	 l43uF1OM/xLH7rptan/oz5MzgxhFQG9c1PlduGHtoYKbgEQIOh1Jr4qRNKAKPM5Mg0g6H
	 lIYbX21/KPW5vOoqPr0aTHQqmagcvjwT0sZmzSXQ947nLx760q1dHmC3vpK0NWJVHOwi8
	 1QOuAYfL8hUszyZK/m2S2P+c82el6GHaLCgWRT+Ozjfaq5z2HxhREMluGqX2vb+8rzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797711426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ekrpt/yyaq5E5ajbp3Ewht6QjNiOFPfWZ53bPTO8zj0=;
	b=zpDaZjscMknxQth38HDQa0pU5oaNAzgCW4qWJj8mdASL6yLXwpHnyOWLg5P6CqYWZ/h8
	 TXFe3ogM7IV7RzIV5hl1XI2mD2XfzLZpPTcBSb20rowdc6UK2S6fK+m+fOBI11m/LSSc9
	 h2S17KVDVeNVeroxQXMH83tQCZYH1Xa34UtGXUyHdCdKAvGa6jNOsoj/TusAwdbkI/w1Z
	 9OpxjqqLxBqPvZ/pisZTKE51CwiPbZSWbLU5VRn3iSbxRvWN35P1sGymE3NN+sETzDxaZ
	 wzGRX72lFnNw7hsujH7BkoerNZu8kxXzqTLfFsszwXVlK/AqWZdBA13iyo0TKDdBzDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=oKlosGPO;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 931D1606A68E
	for <linux-hyperv@vger.kernel.org>; Sat, 19 Dec 2026 20:17:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 931D1606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=oKlosGPO
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5690bc00e9so517322666b.3
        for <linux-hyperv@vger.kernel.org>; Sat, 19 Dec 2026 12:17:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797711424; x=1798316224; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ekrpt/yyaq5E5ajbp3Ewht6QjNiOFPfWZ53bPTO8zj0=;
        b=oKlosGPOvbDSnVXg/UZpa7D6HNSmqU1kKUgMlIukR+bse5cz0RQkPVadFn/7o7rrqB
         np4r3E7jEEDTZVijiT3erQiYPnax/b9Ntd7QMV4WKKY+S2wNFGgPWuF2vnoKIGhCAres
         g0CFN0QHyeKZdECeLCOq27pf25XNSgogFMg5Nq8jmQ2s1k8e7gcR3O/1SauY2oV7Zj1g
         6WfwXKtF2NOweTpiBVktdFdxf5mDYA827Cx1MEqTxAlwzW0T3lkp3ijgkHGzMFUtg5KN
         07m4jqGzjHikpH7fgRlyrW26pL7zGKDmKd/d40Q/jgDgVNBqBmFudlTP/BqFX0CoUoF0
         pTtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797711424; x=1798316224;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ekrpt/yyaq5E5ajbp3Ewht6QjNiOFPfWZ53bPTO8zj0=;
        b=fpLkiP/T5mu3JNexxG3OdwDhXvuHMX/vsAqU2zAD/Qgtyj/zE4ViciAUwRH4FrRvw9
         RgDG/lBsAFQ9tnm4fcM8BisZ7OnDaFCEc3Ze1+k0v0B02J4ns8TxfjPhoya/Vn/dexet
         6h9J0dNlT6OV4+7usyRltSHjmWtwRdUvWuKv6whSE7xAjexomX/uPmxdwMEtcgx2GPAd
         p4mc7KItQltZaPSHHv+6hJq9lg3QImiVw1JdL4a3x2g5UpDmpFj4BsVfio+TXfmOzNu5
         PqD5D/Sf+B9j5DeB0wQAEXX6s7W9bXXv41Go6k3VlQhbKJpfX488za0SzQRFEqQNwE92
         xIsA==
X-Forwarded-Encrypted: i=1; AL+hErFqes2SsBC2amD7ZkscKlnvvNF8SQ7B24Zl6HW7lXKEE2AVwv0LoIcYp12uSD7DcRP3ekslzf+Sqo9ayVk=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6pacdd7RJvs7eYPsG155ErRqUWPC4R7V2xfznKa3NWq5tSoD+
	BOmjB1t2SMMkSt+ggmd9aEVi9BkqIx2FEWyvtEzU0vwjQkd4Pm3VWQXn4OjD5Fik+w==
X-Gm-Gg: AZFdTZd0e4mavpMtfknzPyl6g9zlEe6Jq7oxMEica+0e8dZFqO1RZV6gdDAsfIDG55n
	qdfoHfYU1cV92g4l/wZhCWh9B8sYACownOHFhwxmFFcnrkPo6BgHClc7RrSPWljvKayoh3NwFSQ
	VZV7YXeHAXcX/nm6jr7zIO/3Wa4ULv7hGTHe9Y3dXmhKSgJ4BKtNyZzBgCmeXqkha19W93lzfee
	9tJJ3F/N/3gV7bNUxT0dl2j561xOw1bdoD8xSSWFQElWp8ZpzobL7oKN61f7Zwm5wfrei9pQ4um
	aB8LxF64N4fDmp0sUtj9TCQTR7NIx27IFus9wFumuZugTKTNjDK6JSO9SOHxqsJobtsdq3rfm7c
	NR2E+iy3jpxCzS/Z0MlAg4ENLxlvphnq1p9Kdi2qy7pLxDlgQSj5tiC/c4JFAOeqw8RAzT20QV7
	SOP8f+d5YdRpTuqqq1r7PtQoaHvFb0HJE4rTXy1DvKx/LyZayQjwh2Ih30zfxHBjEISgbLssR4r
	qz+TT+qBKbcZ3T4fSXa0uXwNwexNHwPfzFKu5vUVe8Lit8v1KVBC8U4In+79MY2IejAOmGLZCnk
	eKc3ffpHhbU/qUpMUswkqzLRSCXp/IkFBKJ+ywWDrp3VpxsU9J++6vwnZXd962wEkIMOsJwlONU
	mBHRuiHY/S0KWIv+xzg3LcR2QBU3GSdHJj2mngt+0PjgO9DILV4h/TMWWsnNphwf7guwzdt79P8
	kmja1ufpPVRGDV5oJhawSZ6DzkHzzcIt5Y0J+oomy/wYq0RSULKrVbibNsSLGKx0Edi23i3xF73
	rT5oj3BVeLa3Vs9WUy9qqf1GcoEHMHzYTLKds6wD/mvy/WVfRb+Ay9OmBwMVGM9TfeGL4lzSeg8
	cgQ4bOOg5sDqDICnCBrdjTXuCczri4h/4jI=
X-Received: by 2002:a17:907:3e0f:b0:c56:42e0:c2db with SMTP id a640c23a62f3a-c599c79c695mr132664566b.44.1797711423929;
        Sat, 19 Dec 2026 12:17:03 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a633975sm58060866b.54.2026.12.19.12.17.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:17:03 -0800 (PST)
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
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	bpf@vger.kernel.org,
	gargaditya@linux.microsoft.com,
	mhklinux@outlook.com,
	mikelley@microsoft.com,
	sashal@kernel.org,
	sashiko-reviews@lists.linux.dev,
	ernis@linux.microsoft.com,
	stephen@networkplumber.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net v3 1/3] hv_netvsc: delete the NAPIs of the channels a lower count drops
Date: Sat, 19 Dec 2026 21:16:59 +0100
Message-ID: <20261219201701.1672758-2-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219201701.1672758-1-julius@bairaktaris.de>
References: <20261219201701.1672758-1-julius@bairaktaris.de>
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
for and fills the RSS indirection table for that count. When the count
is lowered afterwards (the host grants fewer sub channels, netvsc_detach()
cancels a pending subchan_work, the fallback in netvsc_attach()), the
NAPIs above it stay: netvsc_device_remove() deletes only num_chn of
them, and the others are left on the napi_list of the net_device after
their netvsc_device is freed. The indirection table keeps entries for
queues that do not exist, and an XDP program attached while
subchan_work was pending keeps the references it took for the dropped
channels.

netvsc_detach() also misses the case where subchan_work was running and
failed rtnl_trylock() because the caller holds RTNL: the cancel drops its
requeue and cancel_work_sync() returns false, so num_chn stays at the
requested count while the sub channels never opened. If the device is
up, netvsc_wait_until_empty() then waits forever in napi_synchronize()
on a NAPI that was never enabled, with RTNL held.

Add netvsc_drop_channels(), which lowers num_chn, deletes the NAPIs
above it and puts their program references, and use it wherever num_chn
is lowered. num_chn goes down first, as netvsc_sc_open() checks offers
against it without RTNL. In netvsc_detach(), drop to one channel when
open_chn is below num_chn: setting up the sub channels, and every
fallback from it, leaves open_chn >= num_chn. Fill the indirection table
in rndis_set_subchannel() once the count is final; until then it is all
zeros, which points every entry at the primary channel.

Fixes: 8195b1396ec8 ("hv_netvsc: fix deadlock on hotplug")
Fixes: 3ffe64f1a641 ("hv_netvsc: split sub-channel setup into async and sync")
Fixes: 7b2ee50c0cd5 ("hv_netvsc: common detach logic")
Fixes: 351e1581395f ("hv_netvsc: Add XDP support")
Reported-by: Aditya Garg <gargaditya@linux.microsoft.com>
Closes: https://lore.kernel.org/netdev/93b9f942-2d5b-414b-82ed-973cbebce681@linux.microsoft.com/
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v3:
- drop to one channel in netvsc_detach() when open_chn is below num_chn,
  not only when cancel_work_sync() returned true, which it does not when
  the work was running and failed rtnl_trylock() (Aditya Garg)
- netvsc_drop_channels() also puts the XDP program references of the
  channels it drops, so no path that lowers num_chn leaks them (Aditya
  Garg)
- netvsc_drop_channels() lowers num_chn before the NAPI deletes and
  waits for one RCU grace period for all of them (Sashiko)
v2: https://lore.kernel.org/netdev/20261218155018.993217-2-julius@bairaktaris.de/

 drivers/net/hyperv/hyperv_net.h   |  1 +
 drivers/net/hyperv/netvsc.c       | 41 +++++++++++++++++++++++++++----
 drivers/net/hyperv/netvsc_drv.c   | 14 ++++++++---
 drivers/net/hyperv/rndis_filter.c | 24 +++++++++---------
 4 files changed, 61 insertions(+), 19 deletions(-)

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
index fc6548b16c91e..2e247c505d73b 100644
--- a/drivers/net/hyperv/netvsc.c
+++ b/drivers/net/hyperv/netvsc.c
@@ -93,6 +93,40 @@ int netvsc_switch_datapath(struct net_device *ndev, bool vf)
 	return 0;
 }
 
+/**
+ * netvsc_drop_channels - lower the channel count of a netvsc device
+ * @nvdev: the netvsc device
+ * @num_chn: the new channel count, at most @nvdev->num_chn
+ *
+ * Deletes the NAPIs of the dropped channels, which must not be enabled, and
+ * puts their XDP program references.
+ *
+ * Context: RTNL held.
+ */
+void netvsc_drop_channels(struct netvsc_device *nvdev, u32 num_chn)
+{
+	u32 i, old_num_chn = nvdev->num_chn;
+	struct bpf_prog *prog;
+
+	if (num_chn >= old_num_chn)
+		return;
+
+	/* netvsc_sc_open() checks the channel index against it */
+	WRITE_ONCE(nvdev->num_chn, num_chn);
+
+	for (i = num_chn; i < old_num_chn; i++) {
+		prog = rtnl_dereference(nvdev->chan_table[i].bpf_prog);
+		if (prog) {
+			RCU_INIT_POINTER(nvdev->chan_table[i].bpf_prog, NULL);
+			bpf_prog_put(prog);
+		}
+
+		__netif_napi_del(&nvdev->chan_table[i].napi);
+	}
+
+	synchronize_net();
+}
+
 /* Worker to setup sub channels on initial setup
  * Initial hotplug event occurs in softirq context
  * and can't wait for channels.
@@ -102,7 +136,7 @@ static void netvsc_subchan_work(struct work_struct *w)
 	struct netvsc_device *nvdev =
 		container_of(w, struct netvsc_device, subchan_work);
 	struct rndis_device *rdev;
-	int i, ret;
+	int ret;
 
 	/* Avoid deadlock with device removal already under RTNL */
 	if (!rtnl_trylock()) {
@@ -117,11 +151,8 @@ static void netvsc_subchan_work(struct work_struct *w)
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
index 1d43c73fd73f1..2a218ef856710 100644
--- a/drivers/net/hyperv/netvsc_drv.c
+++ b/drivers/net/hyperv/netvsc_drv.c
@@ -984,8 +984,16 @@ static int netvsc_detach(struct net_device *ndev,
 	int ret;
 
 	/* Don't try continuing to try and setup sub channels */
-	if (cancel_work_sync(&nvdev->subchan_work))
-		nvdev->num_chn = 1;
+	cancel_work_sync(&nvdev->subchan_work);
+
+	/*
+	 * cancel_work_sync() also returns false when the work was running and
+	 * its requeue after a failed rtnl_trylock() was dropped. Setting up the
+	 * sub channels leaves open_chn >= num_chn, so a lower open_chn means
+	 * that never happened.
+	 */
+	if (atomic_read(&nvdev->open_chn) < nvdev->num_chn)
+		netvsc_drop_channels(nvdev, 1);
 
 	netvsc_xdp_set(ndev, NULL, NULL, nvdev);
 
@@ -1034,8 +1042,8 @@ static int netvsc_attach(struct net_device *ndev,
 
 		/* if unavailable, just proceed with one queue */
 		if (ret) {
+			netvsc_drop_channels(nvdev, 1);
 			nvdev->max_chn = 1;
-			nvdev->num_chn = 1;
 		}
 	}
 
diff --git a/drivers/net/hyperv/rndis_filter.c b/drivers/net/hyperv/rndis_filter.c
index 9622513275069..dc0ec780b068c 100644
--- a/drivers/net/hyperv/rndis_filter.c
+++ b/drivers/net/hyperv/rndis_filter.c
@@ -1234,7 +1234,7 @@ static void netvsc_sc_open(struct vmbus_channel *new_sc)
 	 * new device is being setup and waiting on the channel_init_wait.
 	 */
 	nvscdev = rcu_dereference_raw(ndev_ctx->nvdev);
-	if (!nvscdev || chn_index >= nvscdev->num_chn)
+	if (!nvscdev || chn_index >= READ_ONCE(nvscdev->num_chn))
 		return;
 
 	nvchan = nvscdev->chan_table + chn_index;
@@ -1274,7 +1274,8 @@ static void netvsc_sc_open(struct vmbus_channel *new_sc)
 		napi_disable(&nvchan->napi);
 	}
 
-	if (atomic_inc_return(&nvscdev->open_chn) == nvscdev->num_chn)
+	if (atomic_inc_return(&nvscdev->open_chn) ==
+	    READ_ONCE(nvscdev->num_chn))
 		wake_up(&nvscdev->subchan_open);
 }
 
@@ -1290,6 +1291,7 @@ int rndis_set_subchannel(struct net_device *ndev,
 	struct net_device_context *ndev_ctx = netdev_priv(ndev);
 	struct hv_device *hv_dev = ndev_ctx->device_ctx;
 	struct rndis_device *rdev = nvdev->extension;
+	u32 num_subchn;
 	int i, ret;
 
 	ASSERT_RTNL();
@@ -1318,12 +1320,12 @@ int rndis_set_subchannel(struct net_device *ndev,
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
@@ -1332,6 +1334,12 @@ int rndis_set_subchannel(struct net_device *ndev,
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
@@ -1570,12 +1578,6 @@ struct netvsc_device *rndis_filter_device_add(struct hv_device *dev,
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

