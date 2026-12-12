Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797087283;
	b=aHvmxjSE2ooTkOKmX2FHLHkyu5ju7CC1KIejmXTwdZKzYgaJ572w3KdBkudNocfEVGsT
	 K9epyJragTrDZkN3HxrhCNIPhiaeMnfPxYSCnbsHkmUuIUaRirslxtNAjwnDKTpU5lDOG
	 wy3SI7k8S+9LEJLOhjPHJvl/4C30dljb0fH+Fl6WINpgCEPxJFKtZ/XsAUMiTNEYl6X7n
	 /FMyAwrsYJc634NtSBptuv0omfYlywPVcrD0PL+RBc6LQXNN5GMnjWKO2Q4NnbPPQ7XjD
	 Q1+Bw0aYXeWYcJSbfoizl89c3fDWRYEGobeyRzg+ByigP+8iLv6DT4unnoFygUOQ32g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LVJYVXVwG1JULvP6MlyXM79LVNZI5wjb9ZZaQa3vAMQ=;
	b=DvwQE5EnqUt1YP+f7UivtNxnXnZPfQB6177Ud7tBXBZrPaZRwe8gYLq43DCFVpHzFc2v
	 P8dn9XlIlli9RAdYHaTh1xDBixtumPlz32U52URJ4SQlX+CHlNAkkOpj0993/OgfVTmdf
	 UkOH61yqdlRCPYdoRCu5JM3RwK9d4mKbpOZ+sCzhID32xX2/5wVQn66dUClGUGjseIQVk
	 RdN8zJJlqoTUi+h79xRgz+qziRIlt43mVz82S3PHt3FGxgax7HaE74wkCA32KEGnZ2n8B
	 KMW9zrybeH+roZDX/21GZxgB/gqBi4e+RA2JIZbE6Frv7dGXa8kuw7FQdo6dJjVoNlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=v1VmobRH;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 857DD606A327
	for <linux-hyperv@vger.kernel.org>; Sat, 12 Dec 2026 14:54:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 857DD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=v1VmobRH
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b87408c797so2739750a12.1
        for <linux-hyperv@vger.kernel.org>; Sat, 12 Dec 2026 06:54:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797087281; x=1797692081; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LVJYVXVwG1JULvP6MlyXM79LVNZI5wjb9ZZaQa3vAMQ=;
        b=v1VmobRHw/N/pyG8kADUysY/KeVo8wfqvGgqXTWgpu/AfD0nx6i1qq0j4mm/R80qH4
         lK6hU9+wPXnoNyeTqGxsDZv0/49xPc1iqODBlpNevRkzzHywpoN1ixPoxCSJfol5l+At
         t9h14XGCxHG7wydG7OYNECMo8fsYRriYJ/BNvz4rlQ2811u0LTI9WBcdLKtqCUZXmYm6
         pW3xAl4+kv2E43F0/EtFUlgMb6PLbkRULyDnlJMsCcxazKf+P/bKKwT9r1dU+JU00o4O
         W0qxhw34ApJjGHmSlxTqcLFhMAxqkZbkvScwQnKE5t9GzUiIU9IKibYDu2dJQ7U03V/s
         gVZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797087281; x=1797692081;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LVJYVXVwG1JULvP6MlyXM79LVNZI5wjb9ZZaQa3vAMQ=;
        b=XxPg8neTmAJAdIux1WIX2tqF6vC/cHPikO6PLAMbgQk96gQhoxtVKVOVCqcv3fgaBj
         I0PyLxgppNJJmkAd7ASReRBlw30qINqrYkWG+42Opsrk67fQxXubdrS7gLpF0YU3B7hm
         Jmjf0pk0/fS0fTYFwmULfMAF1iSGHXW9VeODFub811gDxZftU6XNEoFzKvqbx6LP2iEn
         ruWaL5UGeHJDdoOno7XCjAzefOMy1dGGMjBmdBfSr1k4AdfAF69A46//kfoY29/ozctp
         XkOs+tRKQ1pPhxpYbUVtzxsVrq4JE1Tv+Qe5wJJgV8IOlQPsZXy5j7McqnO+ZGA7xkp3
         yBUw==
X-Gm-Message-State: AB4q+uFKIuXxZ7VXqZutl5YTyIPmF/nhaygs0cuB0p9zCY3SO54FAfiD
	Lp+lMKPTyARw9Lr2Soch6SzrjNxxg13adCWJyIKNI+VyuJjd96GWgA389yLur4uzaMQkuhDtk7u
	HUbCUwA==
X-Gm-Gg: AZFdTZeqfvwYUB2JcseYwPca47/jmJbgKF8KQhKThzTf69bEUCGKPjOi88n+NVWtXh8
	Vneok+hcuVhPlaWB3sbLZ81ka3BuebiE4/dO6gNZu53qq1bNkehAMa+Do9lzBzgTmWWwpDWuDcg
	c1OUyQtowkuwWAy0KvywxTg9MFQLN8i0jBcpLaFhynu/K6btmGw/8av06iHb+fZggnT2c5zjGjh
	05/eG4/cKOYahLPzz884HKhowG89CMhgkYwQEJgyrqNQKHQoQdbKohcoq5SjMzVv+soeoZOYRmQ
	V+t+pSaFrjj10nydC1kfoXrnEBM7BuGkZpkxSV+358syJSSW1WbYm88xj94xMCACg6/KsdRWBuX
	PvBzMB6D55JFBkjKS3o3midNoGdufzuNzXrQ08+go1hp2toYgh1X9Ct9Mr+mnjEv7DjyZ3Pgo2j
	RWvb+Tf5+xK204CET5E69cC82vXLFgwqlSYny03BYnNJUPru7lbYp++Q2yw+ywaMrq/Lj1aezEe
	paAf+6kS/IqTDuxhMupCiBFKPgxn06XLFPadH0OJdac5IjBwdstJwfstSb61MrDrQ4zKiXqK0uU
	8dLB19hSJ1zVpN41H6D0rKTqVlzsoRwV46MKRdFvfXdMdBxDIS6iJ7K/3NPaRLHkxPZvRDp5FYS
	oY0Pra1U83RGR/ulEIsKjIkkWWRPh0Ykdkb7YFRqpUE3JRk817a6Sg4dVYUm13C2cQ+1F6EsAkd
	QXUSXdI8cWGm0Ny8dATTLnb1CPhWJkO4JdJ+hUchPn30G9hlnQjNZ/hk03fHfEf1P9iOgN6L9a/
	41sgUbzGBanfYG69mLeAVYo8jmP7gCyfHqksIHa3s/GGU4T6tx+RkbK3cxjaM25xIGt6qGRzRZU
	G6xNIkB9WNeRhdBSVzazPFi3sCgY8tUQVa4Wse68aQ==
X-Received: by 2002:a05:6402:5191:b0:6bb:6a9:b1b7 with SMTP id 4fb4d7f45d1cf-6c3698eafa8mr820955a12.6.1797087280621;
        Sat, 12 Dec 2026 06:54:40 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513e7a.dip0.t-ipconnect.de. [217.81.62.122])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40d04b04fsm189184a12.13.2026.12.12.06.54.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 06:54:40 -0800 (PST)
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
Subject: [PATCH v2 1/2] Drivers: hv: vmbus: leave a failed channel to the rescind that claimed it
Date: Sat, 12 Dec 2026 15:54:36 +0100
Message-ID: <0dd1d022e31d84e1b3921507cf75739d99018319.1797087109.git.julius@bairaktaris.de>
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

When vmbus_add_channel_work() fails, its error path unlinks, unmaps and
frees the channel. A vmbus_onoffer_rescind() for the same relid may
already have claimed the channel (rescind_ref) and be waiting for
probe_done. Once the error path sets probe_done, the rescind handler
goes on with a freed channel: it reads channel->device_obj, which for a
primary channel whose device failed to register points to a freed
device, and for a sub channel it calls hv_process_channel_removal(),
which unlinks and frees the channel a second time.

Decide under channel_mutex, where rescind_ref is set: when the rescind
handler has claimed the channel, leave the removal to it; otherwise
unmap the relid as before, so that a later rescind finds no channel.
Clear device_obj before publishing probe_done, and let the rescind
handler remove a primary channel that has no device, as it already
removes a sub channel that was never opened. Publish probe_done with
release semantics and read it with acquire, so that the rescind handler
sees device_obj as the error path left it.

Fixes: 37c2578c0c40 ("Drivers: hv: vmbus: Offload the handling of channels to two workqueues")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
Changes in v2:
- New patch (Sashiko on v1).

 drivers/hv/channel_mgmt.c | 51 ++++++++++++++++++++++++++++-----------
 1 file changed, 37 insertions(+), 14 deletions(-)

diff --git a/drivers/hv/channel_mgmt.c b/drivers/hv/channel_mgmt.c
index c42def04ac417..8541669af59d2 100644
--- a/drivers/hv/channel_mgmt.c
+++ b/drivers/hv/channel_mgmt.c
@@ -513,6 +513,7 @@ static void vmbus_add_channel_work(struct work_struct *work)
 	struct vmbus_channel *newchannel =
 		container_of(work, struct vmbus_channel, add_channel_work);
 	struct vmbus_channel *primary_channel = newchannel->primary_channel;
+	bool rescinded;
 	int ret;
 
 	/*
@@ -532,7 +533,8 @@ static void vmbus_add_channel_work(struct work_struct *work)
 		if (primary_channel->sc_creation_callback != NULL)
 			primary_channel->sc_creation_callback(newchannel);
 
-		newchannel->probe_done = true;
+		/* Pairs with smp_load_acquire() in vmbus_onoffer_rescind() */
+		smp_store_release(&newchannel->probe_done, true);
 		return;
 	}
 
@@ -565,28 +567,40 @@ static void vmbus_add_channel_work(struct work_struct *work)
 		goto err_deq_chan;
 	}
 
-	newchannel->probe_done = true;
+	/* Pairs with smp_load_acquire() in vmbus_onoffer_rescind() */
+	smp_store_release(&newchannel->probe_done, true);
 	return;
 
 err_deq_chan:
 	mutex_lock(&vmbus_connection.channel_mutex);
 
+	/* vmbus_device_register() has freed the device on failure. */
+	newchannel->device_obj = NULL;
+
 	/*
-	 * We need to set the flag, otherwise
-	 * vmbus_onoffer_rescind() can be blocked.
+	 * A vmbus_onoffer_rescind() that has claimed the channel removes it
+	 * once probe_done is set. Without a claim, unmapping the relid here
+	 * makes a later rescind find no channel.
 	 */
-	newchannel->probe_done = true;
-
-	if (primary_channel == NULL)
-		list_del(&newchannel->listentry);
-	else
-		list_del(&newchannel->sc_list);
+	rescinded = newchannel->rescind_ref;
+	if (!rescinded) {
+		if (primary_channel == NULL)
+			list_del(&newchannel->listentry);
+		else
+			list_del(&newchannel->sc_list);
+
+		/* vmbus_process_offer() has mapped the channel. */
+		vmbus_channel_unmap_relid(newchannel);
+	}
 
-	/* vmbus_process_offer() has mapped the channel. */
-	vmbus_channel_unmap_relid(newchannel);
+	/* Pairs with smp_load_acquire() in vmbus_onoffer_rescind() */
+	smp_store_release(&newchannel->probe_done, true);
 
 	mutex_unlock(&vmbus_connection.channel_mutex);
 
+	if (rescinded)
+		return;
+
 	vmbus_release_relid(newchannel->offermsg.child_relid);
 
 	free_channel(newchannel);
@@ -1245,7 +1259,8 @@ static void vmbus_onoffer_rescind(struct vmbus_channel_message_header *hdr)
 	 * Now wait for offer handling to complete.
 	 */
 	vmbus_rescind_cleanup(channel);
-	while (READ_ONCE(channel->probe_done) == false) {
+	/* Pairs with smp_store_release() in vmbus_add_channel_work() */
+	while (!smp_load_acquire(&channel->probe_done)) {
 		/*
 		 * We wait here until any channel offer is currently
 		 * being processed.
@@ -1275,7 +1290,15 @@ static void vmbus_onoffer_rescind(struct vmbus_channel_message_header *hdr)
 			vmbus_device_unregister(channel->device_obj);
 			put_device(dev);
 		}
-	} else if (channel->primary_channel != NULL) {
+	} else if (!channel->primary_channel) {
+		/*
+		 * vmbus_add_channel_work() could not set up the device and
+		 * left the channel to us.
+		 */
+		mutex_lock(&vmbus_connection.channel_mutex);
+		hv_process_channel_removal(channel);
+		mutex_unlock(&vmbus_connection.channel_mutex);
+	} else {
 		/*
 		 * Sub-channel is being rescinded. Following is the channel
 		 * close sequence when initiated from the driveri (refer to
-- 
2.53.0

