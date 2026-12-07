Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796623518;
	b=C7uRE1QhX/mFxiX9e3UdDsoRo6EAo7MNjAcS1SNCXC4dVW3MQePpyldtqvahSg8hHvgY
	 Yx9U0YIjqbjLfIFYBAy0bSB6hUyTUDw/eBGejvx4NIF7/sRnSys+gPqVjm1HQwK8bjoEQ
	 8Ku3k47+kqSIOvtpVbY+xF1cX0rymjYXQxgJLhkc9h6rJlE0v4QkiqbkfFBKv4y+KrhvL
	 HgFLlAMXkfDbfqKczm19ZCh6JoBuRSEKloVLlo+eExTz4PQMSwSBRNvT95k7VhnwmdDT0
	 X3wYZY4gPfbFQMXJmvyc5EpB/RwPdVduTDHVnsmeo/jYwu8UsJ0NalAysUuU78qMMLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796623518;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=igSY8ZXaiP9z9HoLz5/7ikmK2CRZ8ajvdXGIHH1aLqY=;
	b=gX+zkdQ3fPH7SlFA66vUGsSsyGFOx9XGPdbrWtX4USF14oUqKERpvTPBFIT387Ks53cc
	 jX0Ki+D7hTnITvlXmKBy5woVgzxsxbh9D9VGC4VT5WoxFeMcLOyq9Iea6eR+G9tf/97xg
	 pFeaq0VNNMv87cTYINNMIAbscyjng0ijRyjkYwGASpl/EV1USWOOOC0nW0SDPNBsKERHy
	 rJZepKVRezQbs0CtexOFadKMQGbiIg8nfuKxI5UFtOB4ghAd/OUxTrUA5CohqAgVs4phv
	 k7+7HA+CyWncIfIFednG9WgM4VVdDBqs/IAzcBDBmcHHliGF9AUXqPFJKPqwSNF2KSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=Rbpkj6mA;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8B001606A699;
	Mon,  7 Dec 2026 06:05:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B001606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=Rbpkj6mA
Received: by linux.microsoft.com (Postfix, from userid 1173)
	id 9D20E20B717A; Sun,  6 Dec 2026 22:05:12 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 9D20E20B717A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796623512;
	bh=igSY8ZXaiP9z9HoLz5/7ikmK2CRZ8ajvdXGIHH1aLqY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Rbpkj6mApdzSrANfiZM8I9XvRvoyOwEoTLrObo07c0aR1OEq5U91EUsoK/BN/2LfW
	 2DOvKvXuB9z8c1txBoqiOC5nArD3sl9czIeQkmMZIgd9w7uWkXiSM+0CddtGp9aDk8
	 yyxPtTJa5LnOvBMdIGZPhcsz/AQhf0UdtTOq+xBs=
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
Subject: [PATCH 1/9] Drivers: hv: vmbus: fix double kobject_put() on the channel setup error path
Date: Sun,  6 Dec 2026 22:05:01 -0800
Message-ID: <20261207060510.511998-2-ernis@linux.microsoft.com>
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

vmbus_add_channel_kobj() drops the channel reference on failure, but its
callers continue using the channel and release it again. A rescind
during subchannel sysfs setup can expose this use-after-free and
reference-count underflow.

Leave the reference to the caller's cleanup path. If
sysfs_create_group() fails, remove the directory with kobject_del()
without dropping the reference. Only remove channel attributes from
free_channel() when the kobject is present in sysfs.

Fixes: 8bc69f86328e ("Drivers: hv: vmbus: Fix memory leak in vmbus_add_channel_kobj")
Signed-off-by: Erni Sri Satya Vennela <ernis@linux.microsoft.com>
---
 drivers/hv/channel_mgmt.c |  9 ++++++++-
 drivers/hv/vmbus_drv.c    | 11 +++++++----
 2 files changed, 15 insertions(+), 5 deletions(-)

diff --git a/drivers/hv/channel_mgmt.c b/drivers/hv/channel_mgmt.c
index c42def04a..d7c91d890 100644
--- a/drivers/hv/channel_mgmt.c
+++ b/drivers/hv/channel_mgmt.c
@@ -377,7 +377,14 @@ static struct vmbus_channel *alloc_channel(void)
 static void free_channel(struct vmbus_channel *channel)
 {
 	tasklet_kill(&channel->callback_event);
-	vmbus_remove_channel_attr_group(channel);
+
+	/*
+	 * The attribute group only exists if vmbus_add_channel_kobj()
+	 * completed successfully.  Removing it otherwise makes kernfs
+	 * complain about every attribute in the group.
+	 */
+	if (channel->kobj.state_in_sysfs)
+		vmbus_remove_channel_attr_group(channel);
 
 	kobject_put(&channel->kobj);
 }
diff --git a/drivers/hv/vmbus_drv.c b/drivers/hv/vmbus_drv.c
index c8330fffb..a873c0a83 100644
--- a/drivers/hv/vmbus_drv.c
+++ b/drivers/hv/vmbus_drv.c
@@ -2099,7 +2099,10 @@ int vmbus_add_channel_kobj(struct hv_device *dev, struct vmbus_channel *channel)
 	ret = kobject_init_and_add(kobj, &vmbus_chan_ktype, NULL,
 				   "%u", relid);
 	if (ret) {
-		kobject_put(kobj);
+		/*
+		 * The channel reference is dropped by the caller's error
+		 * handling path, which calls free_channel().
+		 */
 		return ret;
 	}
 
@@ -2107,10 +2110,10 @@ int vmbus_add_channel_kobj(struct hv_device *dev, struct vmbus_channel *channel)
 
 	if (ret) {
 		/*
-		 * The calling functions' error handling paths will cleanup the
-		 * empty channel directory.
+		 * Remove the empty channel directory here; the channel
+		 * reference is dropped by the caller's error handling path.
 		 */
-		kobject_put(kobj);
+		kobject_del(kobj);
 		dev_err(device, "Unable to set up channel sysfs files\n");
 		return ret;
 	}
-- 
2.34.1

