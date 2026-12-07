Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796623516;
	b=fMqov9Q7kqJuZsh6mkmgjp/zXvnJGuOIPqoNbzd3JDxGubottqtGpUsrv+PJJgLWDxPx
	 l27kf4vRVQ55S7xjaumQeDUpvIpQrag+xaQ7KGmPL9/IjlsQdCtd2s6kx3mzpMVVn1Fag
	 9oP2f4VRImQsui/8kpFvCmm+c9bhoWz/VX52dVxdkOEB3013NFV7KykIQOA+6DevEo7tv
	 ViLhQMhNjV2NdOhtbbnEV49yiUvOB/uJ+9cZYzOZD3n4qSjXElBaSK6ElPmMipXGWvlO1
	 nG8qjNdol7TlityLoqTtXHkh06cRInQkbiiY6ooZCeB0P8XkwpZghKpeEIO5hfXgQGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796623516;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=y6U+/5kHHX7RZ79YdLzOZWbvWA+x8OPFAhl66jfYFL0=;
	b=y4A1jsUSM7g1dkh3GzN+p+oTAbJrox1jOd6PyNls2JcRJp80QsAD55tNDQGKgpkrGD3W
	 WHxq2mST702mcigVrsZc70IpSjwZEcFWxOHREB0me3Jo3OO8Djo+OWJTMKjlR9iiQlNRF
	 tEOTMFV/db/8dLN4RCKXnSsFGABP4u58stCQTkjBw1s+Rhgm/466HF6//YwEfQbnGGGSS
	 bIHjwHRcstxvudKs4iK6mOtEuvecRP+joMEn+9tp+hxyl9+wEXGUD/yTis1zVw0XSQUfB
	 T+gPJ+JLoWO3amVSdxQqgmulOPA/Q5chbkb+0Ob4a1dZVqx0HBKINKAIUIt1zorGozw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=dzQfbgiR;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 53FEF606A333;
	Mon,  7 Dec 2026 06:05:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53FEF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=dzQfbgiR
Received: by linux.microsoft.com (Postfix, from userid 1173)
	id 6844020B717B; Sun,  6 Dec 2026 22:05:13 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 6844020B717B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796623513;
	bh=y6U+/5kHHX7RZ79YdLzOZWbvWA+x8OPFAhl66jfYFL0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=dzQfbgiRqshsIc4+fusOz6c4/Dh5Ou++fx/VzRwXEINlxvy0UQBeTDafpwpmRdbAB
	 24SHluob6ahszcQIgoL3S6qgxikSi4s+ePEE13H+xoFe1MKiN8U6/XuFdI05g33JzZ
	 dWaDPrvl2hnScB1/vhmmkizR2DfH4v4hOtXMoZks=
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
Subject: [PATCH 2/9] Drivers: hv: vmbus: don't free a channel that the rescind handler owns
Date: Sun,  6 Dec 2026 22:05:02 -0800
Message-ID: <20261207060510.511998-3-ernis@linux.microsoft.com>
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

The channel setup error path can race with rescind handling. After
vmbus_onoffer_rescind() claims a subchannel with rescind_ref,
vmbus_add_channel_work() can still unlink and free it. The rescind
worker then accesses freed memory and can fault while holding
channel_mutex.

Leave claimed subchannels to the rescind worker after publishing
probe_done. Keep primary-channel cleanup in the setup error path, since
failed primary registration may leave no device for rescind handling to
unregister.

Fixes: 37c2578c0c40 ("Drivers: hv: vmbus: Offload the handling of channels to two workqueues")
Signed-off-by: Erni Sri Satya Vennela <ernis@linux.microsoft.com>
---
 drivers/hv/channel_mgmt.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/hv/channel_mgmt.c b/drivers/hv/channel_mgmt.c
index d7c91d890..989eb0f58 100644
--- a/drivers/hv/channel_mgmt.c
+++ b/drivers/hv/channel_mgmt.c
@@ -584,6 +584,19 @@ static void vmbus_add_channel_work(struct work_struct *work)
 	 */
 	newchannel->probe_done = true;
 
+	/*
+	 * If vmbus_onoffer_rescind() has already claimed this channel it
+	 * removes and frees it once it observes probe_done above, so doing
+	 * that here as well would do both twice.  Only a sub channel can be
+	 * handed over: for a primary channel the rescind handler has nothing
+	 * to remove it with, because device_obj is either NULL or already
+	 * gone by this point.
+	 */
+	if (primary_channel != NULL && newchannel->rescind_ref) {
+		mutex_unlock(&vmbus_connection.channel_mutex);
+		return;
+	}
+
 	if (primary_channel == NULL)
 		list_del(&newchannel->listentry);
 	else
-- 
2.34.1

