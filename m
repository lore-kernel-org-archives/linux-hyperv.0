Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598317;
	b=uBIlkYDOdffS84TI6NmtEUk/JYRqWYAjmmhrGHrxq/GKGo++wh6ycEr+6AUHvS4K0GPw
	 KufdWprQwmNoyhykFo/DnmWW78ak0+xL9DScPCmJ582GNrHaq3sHuDUyMTVPrxsdRe0wP
	 E2Cc6ih8KxxVLvbvglN9E9gPbx+A9g/93TeoNVW46RUxIOdmD1zaKq0M0SSpRF3xdDFbp
	 h5VFoT/uVKXdksjsc6cSPB2cMD0JQLjgfXfbCSYRhbi5J+s/rTdYgJ6JCU/WYr+YQzAqO
	 Hy5c7qR1KJ8HBNITEMM/VUCqKPdfHAswmB5iTA87TQXuxl4poJjQaOt17oADKUGL1Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=MY0FeB+PyPVbg3B/1C+lVtG8PKnq1bpmzVenEu9YYKo=;
	b=v+1eg+Fq+fEfaUFb9Vm/W1qGrUCxzkLrsQt7LBW8A5CB2Xt7j2QIKBg66IFQ0N5/Edyk
	 IvdKHECh7RcTddX2+DH4GH0VhbSRgyJCLy8ATALE/dEG23PfwteMUf0BsN4wgaMvjtwYl
	 VRZ11MiLLDtr+D4D/tVfLe7D/+n7t50DEzDy4p4B6Ci9Yaa6P4DFGLnb5EXiOU98I4l4A
	 R2RwknZjlYQp4RadXREFCiO7N3d+rNMkO9EC8jBkEwPw8tUK5zcoQO6rM3hkcg8/L0lN1
	 X92LbLhmAnyxFTG1eER9wszdYHj8rIza3oyec3i1F6I9PRbXouoEp/tCrC9veI0+HTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="Bzv/D7nB";
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AA88606A6A7
	for <linux-hyperv@vger.kernel.org>; Sun,  6 Dec 2026 23:05:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AA88606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Bzv/D7nB
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5545be0390so150922766b.2
        for <linux-hyperv@vger.kernel.org>; Sun, 06 Dec 2026 15:05:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796598315; x=1797203115; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MY0FeB+PyPVbg3B/1C+lVtG8PKnq1bpmzVenEu9YYKo=;
        b=Bzv/D7nB+hPqquxx2qQkbm9WjfSlKK08pxwE+6UzkzS5nmDaHDFpy8yZ0hP5cog+xA
         si3qEPaxydoOywvfKbnb0VfxqEbIaiTl+B5js2bpSeM/Sd8T3+G42J1mavTyEsyhFgLC
         xQ2TBsoCe4K3vRMZiXAdGnjaKqcSow9hfvLzQde29tPBMLtvJ9AhHKo9uFCt5VA7ix1M
         D9r0SJm8itcrWiua3DsYdO7eWpncDFJuS6AT4n7YdGrk7is5Pv2xVWrgMPPQXyFZtwe7
         f6ew14pxak0CamVeJvoNgvGPjVhcYmLe5gQlyfl43SaEZK43P0W4sltxKKCAhdeytmDP
         AMWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796598315; x=1797203115;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MY0FeB+PyPVbg3B/1C+lVtG8PKnq1bpmzVenEu9YYKo=;
        b=o4exjbOtg29wdqGdkhE6/YN/nwBYQXJXbi1u+wiZ4bCXi5n0KhjIwa4/8tyUzBBCJh
         Z1dcBXaTwoZ1lQm0Tv5uI8rW+93aRtZwr80aRxI2AFWIcHf6FrvxKCYD+BS/sfY8eT2M
         /vl6dpmfkJyu2i4acTVakuz2/CJYKE1wIFlKnuEgaOmeStuB+ZzLvpyniR0TYcTg6tUo
         kcQPVki09oB+eulWJtKEutYfPF0ncdBY5OOV0Mtr0z+1oRXEcS5R7PVu0d71veXLHV4R
         EXK4RIBtUyKv5EcO6hLBpxngXbd7ebVeDfbiJzI/m4xSvajlFftc4tU28TWdvIkoDlnz
         3v4g==
X-Gm-Message-State: APuU4Z8aYrnjdiwOEUjgiWP4pClaYiG2k6YRB1DhRBSATKb1XiFSVpLc
	+dz6gnvn0uVDSubjIJs1AowOBO+ZXJVAwKx2dSed8JhHlBkOuMdXJRvFiSsg2VxvgNsuk0Apte9
	EMyq87HgW
X-Gm-Gg: AZFdTZcNCgx93sIqbno4zUOSZzoEbkHvpcpf1549f/iglGurOe2ZduEc8aXkbQDM5g9
	w0QCjrNMpX2EsPMMzzlPqs+6b2/G4Qm0W3WSayBsMbgGYn/WDyZOpWKqx1tLPaJ9M2gvmqMTgly
	+oFQjdeKDgV6IpMWvsrwe+pAFgMi2e0PU5GJYLy9folhGOP7/u2hfMJrSKWgBX5XLAhXyKVBNhP
	Q1bVXxo9sRhuGu2drJBWUMh6D5BJ4NyqesmKcTGbMEZKTWSIw3Rrwsh++I8tqbsmTzVWtccV853
	hFtGOA7w+lZaT3PL3hWIlGCG+WTfG+/pBJvNOQdWNlcsLwZRmu9CUXHZbZmKYySrTi/f5VH6F4A
	tcSLAK7jrJj253Cij8qBIgL7Vy2iJEZcrrR4u09MtR+NgcIm3ylRM/sWeXHXMJwm222M67nFR+s
	zU3Ud35YCqHtb4GAwazocmvH7QWNUtW73dfcb4lvevERTfPHKx3P1VaVv9Ap9uEA3ulFrR9fnn+
	yopjLSSWfuiVnMGkC7Xb9ewU1WOve9AznmSZd8oI8ls2OSBCKwNgeJWAUTge3xKyhGWU1buX982
	nHVie+kJ38wvdK/0DJlZN8IQeD7kWpISbqwN4saNCWAZ6jlhwn63e2Z7VCw0OhLeouuc6SeH7zN
	m/NW1kC9sERJiWTG8mnmgBwatwhKjBu6IQjnJevtBQwZw9eh5SlVxaOJzrX+dmk/tZpsukztQGV
	zJjNfszl/SCZTWvHqOiFyvEoEqFP7xsIYY0Q0xKc9+OvcJ+oFHo7QOdafEm62SPiOVBspLdJcBG
	uCquXgyG0Apw9qulXXKicxXIulVdh4iIxyasf87G6A7ZuFfc04s1TH6Rq78qmK90KXpx/bN4doj
	yp9ZHJv9f2QcpgjHbXecmrt+mohDUg3+vz+EHNDg0GU=
X-Received: by 2002:a17:907:a894:b0:c2a:34fe:ea4d with SMTP id a640c23a62f3a-c52622084famr500497066b.25.1796598315462;
        Sun, 06 Dec 2026 15:05:15 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b825csm368829966b.43.2026.12.06.15.05.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:05:14 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: linux-hyperv@vger.kernel.org
Cc: haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	kys@microsoft.com,
	stephen@networkplumber.org,
	gregkh@linuxfoundation.org,
	juvazq@linux.microsoft.com,
	linmq006@gmail.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH] Drivers: hv: vmbus: free a channel once when its sysfs setup fails
Date: Mon,  7 Dec 2026 00:05:14 +0100
Message-ID: <20261206230514.631151-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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
the channel (kfree_rcu()). Its callers then use the channel and free it
again: vmbus_add_channel_work() unlinks and unmaps it under
channel_mutex and calls free_channel(), which puts the kobject a second
time, and vmbus_device_register() unregisters a device whose driver may
still close the channel.

On the other error paths of vmbus_add_channel_work(), where the kobject
was never initialized, free_channel() puts an uninitialized kobject:
the kobject core warns and the channel is never freed.

When vmbus_device_register() fails, putting the device runs
vmbus_device_release(), which passes the channel to
hv_process_channel_removal(). For a channel the host has not rescinded
that hits BUG_ON(!channel->rescind); for one it has, the channel is
unlinked and freed there and then again by vmbus_add_channel_work().

Initialize the kobject when the channel is allocated, so that it holds
the reference that free_channel() drops on every path, and leave that
reference to the caller when adding it fails. Remove the attribute group
only from a channel that is in sysfs. Detach the channel from the
device before vmbus_device_register() puts it on failure, so that
vmbus_add_channel_work() alone frees the channel.

Fixes: c2e5df616e1a ("vmbus: add per-channel sysfs info")
Fixes: 8bc69f86328e ("Drivers: hv: vmbus: Fix memory leak in vmbus_add_channel_kobj")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
Found while reading the sub channel offer path for a netvsc fix; every
path it changes needs an allocation failure (kobject_add(),
sysfs_create_group(), kset_create_and_add() or device_register()) to be
reached. Built with W=1 (x86_64), clean.

I used Claude (Anthropic) to help write these patches.

 drivers/hv/channel_mgmt.c |  8 +++----
 drivers/hv/hyperv_vmbus.h |  2 ++
 drivers/hv/vmbus_drv.c    | 49 +++++++++++++++++++++++++--------------
 3 files changed, 36 insertions(+), 23 deletions(-)

diff --git a/drivers/hv/channel_mgmt.c b/drivers/hv/channel_mgmt.c
index c42def04ac417..25814dbeb17d3 100644
--- a/drivers/hv/channel_mgmt.c
+++ b/drivers/hv/channel_mgmt.c
@@ -368,6 +368,8 @@ static struct vmbus_channel *alloc_channel(void)
 
 	hv_ringbuffer_pre_init(channel);
 
+	vmbus_init_channel_kobj(channel);
+
 	return channel;
 }
 
@@ -662,11 +664,7 @@ static void vmbus_process_offer(struct vmbus_channel *newchannel)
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
index c8330fffb138c..bfdd942caa88d 100644
--- a/drivers/hv/vmbus_drv.c
+++ b/drivers/hv/vmbus_drv.c
@@ -980,9 +980,12 @@ static void vmbus_device_release(struct device *device)
 
 	hv_debug_rm_dev_dir(hv_dev);
 
-	mutex_lock(&vmbus_connection.channel_mutex);
-	hv_process_channel_removal(channel);
-	mutex_unlock(&vmbus_connection.channel_mutex);
+	/* No channel when vmbus_device_register() failed: its caller frees it */
+	if (channel) {
+		mutex_lock(&vmbus_connection.channel_mutex);
+		hv_process_channel_removal(channel);
+		mutex_unlock(&vmbus_connection.channel_mutex);
+	}
 	kfree(hv_dev);
 }
 
@@ -2095,22 +2098,19 @@ int vmbus_add_channel_kobj(struct hv_device *dev, struct vmbus_channel *channel)
 	u32 relid = channel->offermsg.child_relid;
 	int ret;
 
+	/*
+	 * The kobject holds the reference that keeps the channel alive, taken
+	 * in vmbus_init_channel_kobj(). On failure it stays with the caller,
+	 * which frees the channel with free_channel().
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
@@ -2125,7 +2125,16 @@ int vmbus_add_channel_kobj(struct hv_device *dev, struct vmbus_channel *channel)
  */
 void vmbus_remove_channel_attr_group(struct vmbus_channel *channel)
 {
-	sysfs_remove_group(&channel->kobj, &vmbus_chan_group);
+	if (channel->kobj.state_in_sysfs)
+		sysfs_remove_group(&channel->kobj, &vmbus_chan_group);
+}
+
+/*
+ * vmbus_init_channel_kobj - initialize the kobject that owns the channel
+ */
+void vmbus_init_channel_kobj(struct vmbus_channel *channel)
+{
+	kobject_init(&channel->kobj, &vmbus_chan_ktype);
 }
 
 /*
@@ -2179,8 +2188,7 @@ int vmbus_device_register(struct hv_device *child_device_obj)
 	ret = device_register(&child_device_obj->device);
 	if (ret) {
 		pr_err("Unable to register child device\n");
-		put_device(&child_device_obj->device);
-		return ret;
+		goto err_put_device;
 	}
 
 	/*
@@ -2218,7 +2226,12 @@ int vmbus_device_register(struct hv_device *child_device_obj)
 	kset_unregister(child_device_obj->channels_kset);
 
 err_dev_unregister:
-	device_unregister(&child_device_obj->device);
+	device_del(&child_device_obj->device);
+
+err_put_device:
+	/* The caller frees the channel, vmbus_device_release() must not */
+	child_device_obj->channel = NULL;
+	put_device(&child_device_obj->device);
 	return ret;
 }
 

base-commit: d5b89d55a322b632e2b465b392a4c1d9d338db9c
-- 
2.53.0

