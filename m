Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797087285;
	b=Jx5geu0vjR+ghtPaVuvcR3g9Qak+upFfNMyPEaaJqPU/hTk6kQwSukogxHm9ow9wlTVe
	 NoZ3k+eDL/O6ZdVddkQ0C+DdwlJ7XrA/ygoOM3Aqvhk/OmxDHoE4zZXA2SsdGB0gkPIzY
	 EJL7Q7+HTgVBsZnBowApEOYDprJZrBpQOaW5uDkBh4ohUY2cdcB/WnJ8r9FNS5hMG4VgH
	 95LmkeAfkp3IYQB73x7vUOQ1sEaG+hKuhmyPdjT2Ln93biCE8vOIFwIvQm2yIuyDRuT01
	 /QHx1+rOhlRpT9cajil72k3P5niXt4HC1T18kxYNxey6wenN7/NIAaOpJeHsMsJIu1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087285;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1jS5kD4wByF8Qzm5J2ZKHYrOsXm4KriDPRQRMQ81YSA=;
	b=llZWimuF3O+GT34kGKdIHqXQAzlZYBaqJzzNNkgJb+LWkrXwBqVTWyOqLUasYc68BsQk
	 psbM23u2hBF7O2mpy//YOCIHGTioR4py4/QJpGRUVJ9pPYFZUtBhe/93LAf2re1rGx/O3
	 IGpkxespjDYSq7pbIQqrn/WhxI6ygYRap3g3JuCkn0ypdq5sdIL+WUEZSah9WQBPnxYdN
	 RotFcmtdcwr9ZI3Yo4vHY7x3xJjvePiLvA00dg9V8J0aOoA5f2X1/YPjDjAdClCAeb/ZQ
	 xtxlgs7hTE93Ytm11KH4o9iG968HBNJZVo6bfxPnGEnYbltri9q3YREkRrqWI+CTqdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=zg3mapB6;
	arc=none smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FDA1606A682
	for <linux-hyperv@vger.kernel.org>; Sat, 12 Dec 2026 14:54:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FDA1606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=zg3mapB6
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so2106880a12.0
        for <linux-hyperv@vger.kernel.org>; Sat, 12 Dec 2026 06:54:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797087283; x=1797692083; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1jS5kD4wByF8Qzm5J2ZKHYrOsXm4KriDPRQRMQ81YSA=;
        b=zg3mapB6brlkypEHO2vXkrEZrnUwrlvtwCfIjpIOLKuhh/ca/Rs+rYJx1+rK7CBNr6
         kEq6U0W2LWQncfq5E+V94NdXlVEy/uXl1POk3fKVfjhoufFKOL99Mm7afoeKdt0avgfG
         wtJ3oajNcT1MN1qO2k+76MV1cIaZweXMaUa5rr4e2/0MfgXSd0kTQexSW9PDSLCgl/MM
         CBBLqK1gMcLNSlG+KRFCaB6eoJ0a8I1gcCy4pQZiTY4AXUzHVSnkz3P87nU3bkViWAWI
         vWMzp56BlMk+TImbLnxxNr+4l0xZ/uG8tkUSEomp03KMzeGrBtjAX6DZIlth61CRECiX
         910w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797087283; x=1797692083;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1jS5kD4wByF8Qzm5J2ZKHYrOsXm4KriDPRQRMQ81YSA=;
        b=LzNkgbY3TBfZDL05473mXFpdypWduKZjRPuvoyPDSitjTpCvpgu3hnboTk+nJsKqja
         nVJJ92okfnZPKds7tDhw1vTbfGN26DnPM4NYcZ1ljv5xrkARnJ9xsenTApdtzxdcuJ1t
         xzLrn8v4Zv35Xz+KhXg2WaOSPugOz63fDWcoTb8hg2XpT0wb7qCcrQqKsK38RZEe5imB
         bhA8MolWkDIc05NcAEC1P1m9dv1s2h40KxMS1nzqAttxXb4uPnXoPSADh3sjKxSYJDRE
         otevulMLMM6XWBrsilrx5A0iRXji0v82LAK3XN3iuysvs9XMONpVOtl1g5KxyJkUkfaU
         yj9Q==
X-Gm-Message-State: AB4q+uHNQJmj/uSUPgOfI4JachXex5EpZR37KZsXf+ISYT7n/7j0QsDG
	ArKaERIGFrwYBHqG03dk2HwZvUTu8Gxb1+EkGU0KT/vuNJwKd2QNEy5WfjsS34JYqp79Mi61fQH
	bsvmESQ==
X-Gm-Gg: AZFdTZd6gJtUoLRUsop4ynXcK/vYjcuvA8wVLypL9MHj6ioO48NBN2CieI3Mx3iitDy
	6o+5zCuJXXpZNvzvx6LkzNnLjknl3IZSAnn7YNyVDTXserVnhSZIBy7aMfJC7Qtlyp62g7kyrHf
	REuwPg8QG3C0n3IXKQA+Z/tWKU5A97rfa+rfpOQdkMnK5R5YjZxqpnPS5xnBewwp/7jxMf8FmxU
	DFJw/ohGl9IeFUve8n2kyid2mCC3Wtfk/7DhiGy9333ouQokHg7TQqoXH2UBpoUoCMGGnxRqMDP
	OlpubVyG45XUVydUgFYvn3YufboKVBZxBJEmdTrGDxYyvQLYfXWDudFwos23Z82talUdwdambce
	yWQAqRiQPfgBF2FZffsTxFCx6fAkKnRbFG3EYY08ORVrx04CgrbdA88l88mD4209TXJNfRg9OG9
	zLyW4ztNdaYEK1pbtPbUHPFlPQFiEaE0gOVsj6hgt51a+azDq/XNh09daw0mzRSYDdPU5952/KK
	+gi9HsPDgJpAmcxfmyI0tO0yb8/70erPfXoSVQROJFAUKzXp2rUqp30QNvi8YpENKiGBP6PblWO
	ZIPPKYIQkgV2Z5UBZaeFkTUnRPMhTgU5anZzYLJZ2AZtwlReYVT0vCQvPAWFFNgz9fSDWP4ip+f
	KkigMC4R/cI6au2TI+9zm0xZLyERuhA8Br4Lk5gvVXRzKoWqtfM9eGI3zz0mxlmKgAMdvD2Sbfb
	mGSLW8YkFDM6eskhYEznQ7BLzfHr6+wBzRD8JlOiN2etQjZDDxQAxuQwEzTQYEO5CwpbKIfI4cH
	SXC15v5qkQWn0IcCwjMhUun5tNpqEbg4VcWrNVD4Qwh5Dbcqg01v5A/8P29dXTEp5ZFoWa5LDwg
	p3fDDFTKriD9xweXpKKpOTWgXyiAOnSdmeDGMHiYww==
X-Received: by 2002:a05:6402:4505:b0:6bb:20c0:48f1 with SMTP id 4fb4d7f45d1cf-6c3c6d565a6mr506194a12.31.1797087282925;
        Sat, 12 Dec 2026 06:54:42 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513e7a.dip0.t-ipconnect.de. [217.81.62.122])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40d04b04fsm189184a12.13.2026.12.12.06.54.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 06:54:41 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: linux-hyperv@vger.kernel.org
Cc: Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	"K. Y. Srinivasan" <kys@microsoft.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Stephen Hemminger <stephen@networkplumber.org>,
	Miaoqian Lin <linmq006@gmail.com>,
	Juan Vazquez <juvazq@linux.microsoft.com>,
	Naman Jain <namjain@linux.microsoft.com>,
	Erni Sri Satya Vennela <ernis@linux.microsoft.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 2/2] Drivers: hv: vmbus: free a channel once when its sysfs setup fails
Date: Sat, 12 Dec 2026 15:54:37 +0100
Message-ID: <a5bd6d5f3211eb8c0d8110c42c28b00a46f6603e.1797087109.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797087109.git.julius@bairaktaris.de>
References: <cover.1797087109.git.julius@bairaktaris.de>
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

The channel is freed by the release callback of its kobject, which
vmbus_add_channel_kobj() initializes. When kobject_init_and_add() or
sysfs_create_group() fails there, it calls kobject_put(), which frees
the channel (kfree_rcu()), and its callers then use the channel and
free it again. On the error paths before vmbus_add_channel_kobj(),
where the kobject was never initialized, free_channel() puts an
uninitialized kobject: the kobject core warns and the channel is never
freed.

When vmbus_device_register() fails, putting the device runs
vmbus_device_release(), which passes the channel to
hv_process_channel_removal(); for a channel the host has not rescinded
that hits BUG_ON(!channel->rescind).

Initialize the kobject when the channel is allocated, so that it holds
the reference that free_channel() drops on every path, and leave that
reference to the caller when adding it fails. Remove the attribute
group only from a channel that is in sysfs.

Let the device hold a reference on its channel, dropped in
vmbus_device_release(), so that hv_dev->channel stays valid as long as
the device does: vmbus_match() can still run on a device that
device_del() has removed, from a bus iteration that holds a reference
on it. On failure vmbus_device_register() leaves the last put_device()
to its caller, and vmbus_add_channel_work() detaches the channel from
the device under channel_mutex before dropping it, so that
vmbus_device_release() removes only a channel that is still attached.

Fixes: c2e5df616e1a ("vmbus: add per-channel sysfs info")
Fixes: 8bc69f86328e ("Drivers: hv: vmbus: Fix memory leak in vmbus_add_channel_kobj")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
Changes in v2:
- The device holds a reference on its channel, dropped in
  vmbus_device_release(); v1 cleared hv_dev->channel on failure, which
  vmbus_match() can still dereference (Sashiko).
- On failure vmbus_device_register() leaves the last put_device() to
  vmbus_add_channel_work(), which detaches the channel first.
- Rebased onto hyperv-next.

 drivers/hv/channel_mgmt.c | 26 +++++++++++++---------
 drivers/hv/hyperv_vmbus.h |  2 ++
 drivers/hv/vmbus_drv.c    | 47 ++++++++++++++++++++++++++-------------
 3 files changed, 50 insertions(+), 25 deletions(-)

diff --git a/drivers/hv/channel_mgmt.c b/drivers/hv/channel_mgmt.c
index 8541669af59d2..b5baf3d96e444 100644
--- a/drivers/hv/channel_mgmt.c
+++ b/drivers/hv/channel_mgmt.c
@@ -368,6 +368,8 @@ static struct vmbus_channel *alloc_channel(void)
 
 	hv_ringbuffer_pre_init(channel);
 
+	vmbus_init_channel_kobj(channel);
+
 	return channel;
 }
 
@@ -513,6 +515,7 @@ static void vmbus_add_channel_work(struct work_struct *work)
 	struct vmbus_channel *newchannel =
 		container_of(work, struct vmbus_channel, add_channel_work);
 	struct vmbus_channel *primary_channel = newchannel->primary_channel;
+	struct hv_device *device_obj;
 	bool rescinded;
 	int ret;
 
@@ -554,10 +557,8 @@ static void vmbus_add_channel_work(struct work_struct *work)
 	 * binding which eventually invokes the device driver's AddDevice()
 	 * method.
 	 *
-	 * If vmbus_device_register() fails, the 'device_obj' is freed in
-	 * vmbus_device_release() as called by device_unregister() in the
-	 * error path of vmbus_device_register(). In the outside error
-	 * path, there's no need to free it.
+	 * If vmbus_device_register() fails, the error path below drops the
+	 * device after detaching the channel from it.
 	 */
 	ret = vmbus_device_register(newchannel->device_obj);
 
@@ -574,7 +575,12 @@ static void vmbus_add_channel_work(struct work_struct *work)
 err_deq_chan:
 	mutex_lock(&vmbus_connection.channel_mutex);
 
-	/* vmbus_device_register() has freed the device on failure. */
+	/*
+	 * Detach the channel from a device that failed to register, so that
+	 * neither vmbus_device_release() nor vmbus_onoffer_rescind() removes
+	 * the channel through it.
+	 */
+	device_obj = newchannel->device_obj;
 	newchannel->device_obj = NULL;
 
 	/*
@@ -598,6 +604,10 @@ static void vmbus_add_channel_work(struct work_struct *work)
 
 	mutex_unlock(&vmbus_connection.channel_mutex);
 
+	/* The device holds a reference on the channel until it is released */
+	if (device_obj)
+		put_device(&device_obj->device);
+
 	if (rescinded)
 		return;
 
@@ -676,11 +686,7 @@ static void vmbus_process_offer(struct vmbus_channel *newchannel)
 		if (newchannel->offermsg.offer.sub_channel_index == 0) {
 			mutex_unlock(&vmbus_connection.channel_mutex);
 			cpus_read_unlock();
-			/*
-			 * Don't call free_channel(), because newchannel->kobj
-			 * is not initialized yet.
-			 */
-			kfree(newchannel);
+			free_channel(newchannel);
 			WARN_ON_ONCE(1);
 			return;
 		}
diff --git a/drivers/hv/hyperv_vmbus.h b/drivers/hv/hyperv_vmbus.h
index 33923621a5a3f..9ae5138065df6 100644
--- a/drivers/hv/hyperv_vmbus.h
+++ b/drivers/hv/hyperv_vmbus.h
@@ -413,6 +413,8 @@ int vmbus_add_channel_kobj(struct hv_device *device_obj,
 
 void vmbus_remove_channel_attr_group(struct vmbus_channel *channel);
 
+void vmbus_init_channel_kobj(struct vmbus_channel *channel);
+
 void vmbus_channel_map_relid(struct vmbus_channel *channel);
 void vmbus_channel_unmap_relid(struct vmbus_channel *channel);
 
diff --git a/drivers/hv/vmbus_drv.c b/drivers/hv/vmbus_drv.c
index c8330fffb138c..050f01c5b6d8f 100644
--- a/drivers/hv/vmbus_drv.c
+++ b/drivers/hv/vmbus_drv.c
@@ -980,9 +980,17 @@ static void vmbus_device_release(struct device *device)
 
 	hv_debug_rm_dev_dir(hv_dev);
 
+	/*
+	 * vmbus_add_channel_work() detaches the channel from a device that
+	 * failed to register and removes the channel itself.
+	 */
 	mutex_lock(&vmbus_connection.channel_mutex);
-	hv_process_channel_removal(channel);
+	if (channel->device_obj == hv_dev)
+		hv_process_channel_removal(channel);
 	mutex_unlock(&vmbus_connection.channel_mutex);
+
+	/* Taken in vmbus_device_create() */
+	kobject_put(&channel->kobj);
 	kfree(hv_dev);
 }
 
@@ -2095,22 +2103,19 @@ int vmbus_add_channel_kobj(struct hv_device *dev, struct vmbus_channel *channel)
 	u32 relid = channel->offermsg.child_relid;
 	int ret;
 
+	/*
+	 * The reference that keeps the channel alive is taken in
+	 * vmbus_init_channel_kobj(); on failure the caller drops it with
+	 * free_channel().
+	 */
 	kobj->kset = dev->channels_kset;
-	ret = kobject_init_and_add(kobj, &vmbus_chan_ktype, NULL,
-				   "%u", relid);
-	if (ret) {
-		kobject_put(kobj);
+	ret = kobject_add(kobj, NULL, "%u", relid);
+	if (ret)
 		return ret;
-	}
 
 	ret = sysfs_create_group(kobj, &vmbus_chan_group);
-
 	if (ret) {
-		/*
-		 * The calling functions' error handling paths will cleanup the
-		 * empty channel directory.
-		 */
-		kobject_put(kobj);
+		kobject_del(kobj);
 		dev_err(device, "Unable to set up channel sysfs files\n");
 		return ret;
 	}
@@ -2125,7 +2130,16 @@ int vmbus_add_channel_kobj(struct hv_device *dev, struct vmbus_channel *channel)
  */
 void vmbus_remove_channel_attr_group(struct vmbus_channel *channel)
 {
-	sysfs_remove_group(&channel->kobj, &vmbus_chan_group);
+	if (channel->kobj.state_in_sysfs)
+		sysfs_remove_group(&channel->kobj, &vmbus_chan_group);
+}
+
+/*
+ * vmbus_init_channel_kobj - initialize the kobject that frees the channel
+ */
+void vmbus_init_channel_kobj(struct vmbus_channel *channel)
+{
+	kobject_init(&channel->kobj, &vmbus_chan_ktype);
 }
 
 /*
@@ -2144,6 +2158,8 @@ struct hv_device *vmbus_device_create(const guid_t *type,
 		return NULL;
 	}
 
+	/* Dropped in vmbus_device_release() */
+	kobject_get(&channel->kobj);
 	child_device_obj->channel = channel;
 	guid_copy(&child_device_obj->dev_type, type);
 	guid_copy(&child_device_obj->dev_instance, instance);
@@ -2154,6 +2170,8 @@ struct hv_device *vmbus_device_create(const guid_t *type,
 
 /*
  * vmbus_device_register - Register the child device
+ *
+ * On failure the caller drops the device with put_device().
  */
 int vmbus_device_register(struct hv_device *child_device_obj)
 {
@@ -2179,7 +2197,6 @@ int vmbus_device_register(struct hv_device *child_device_obj)
 	ret = device_register(&child_device_obj->device);
 	if (ret) {
 		pr_err("Unable to register child device\n");
-		put_device(&child_device_obj->device);
 		return ret;
 	}
 
@@ -2218,7 +2235,7 @@ int vmbus_device_register(struct hv_device *child_device_obj)
 	kset_unregister(child_device_obj->channels_kset);
 
 err_dev_unregister:
-	device_unregister(&child_device_obj->device);
+	device_del(&child_device_obj->device);
 	return ret;
 }
 
-- 
2.53.0

