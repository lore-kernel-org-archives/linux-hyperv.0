Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798835447;
	b=vNnX82kOR6kUwzh/pQ/NciZwzHj6B7u+GY3H6IQK3m6g36C5hYOizGNaunBZ4HcxtAe7
	 ry3ABKpnDrOqVrUD/hkjVaHR6qXWSmzsyJ1u78DC1WdY2WzWblEgEo7HUL+vMkGnHj5iJ
	 XD93DPcguW2fajhMT8camXUR/fQz8J8RK2ZcYBDJ/o9Vn8bJCIdumN3WOnRPT3wPMP/SR
	 sU1gLtDGViOy/jkOEHBh4WLPIgC+nH7PSPpOB2HJsUi7OrDsvfPSn+6Gv0wbv/ivWjZeq
	 M14dAseeNd13N509NaFRzoyk114eSXzVuwtWUGn8yKdmCJ1VDV13tjYJmTAXHqaETZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798835447;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=JfA8zO7ze1GpHZX2DuwetxH2A1pLk1mIRpPmpU3+lrg=;
	b=5rWG/222DKy6RMMoyCwJ2bqBrw4dPbpqJdP+NX/E85uXRKjorJi2TTvmC0rE04zd0Uin
	 zC79iP64ERXo9DiB3o/OM9azqWkREKmUC4l/+D0SFtscazf2niLeFaK3QlnVD6FPYjNMv
	 L1IGrMWmDBI3aJswM0H4L9Mf70h7ux4wvvqIVZ6A6wltAuuOAuNykqGVgEvfREAkR/Zev
	 NNjGp1vKTYlalkbOklLZ3al6+FUpZtqKHaanwYu327rnGTV6qxmFoYfpW8IG8+TFKKLin
	 r3XJEeLOF+qomwKhVWFBhf0mMo2OCzZnNoEeNzNNEOoI6HFZu8vcb4v17zKDuG6clAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pvEHFjYq;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11829606A683
	for <linux-hyperv@vger.kernel.org>; Fri,  1 Jan 2027 20:30:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11829606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pvEHFjYq
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4f15e363f36so4882210f8f.2
        for <linux-hyperv@vger.kernel.org>; Fri, 01 Jan 2027 12:30:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798835445; x=1799440245; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JfA8zO7ze1GpHZX2DuwetxH2A1pLk1mIRpPmpU3+lrg=;
        b=pvEHFjYqgxWaAco1Uc7UnAT9hmS1yRFRgopqw2NYMgYi5flJ+Jjs7q1yPiaLlMSjwH
         2MTN+E20ojlfmZVsi4maA+Beq6kLOLm/7PFGiboDk2Dc3b+u5ou5YoHZiwCIH0SxMTpI
         YmOVDIOGX8t2gCrtiAYampsL90xMa5Bw8IIa6NIO/ZZWzRkcp7sOYCQmNVstrilcZODL
         04uT+MmWfcBH3o2BGd7lDQo3QeoefgP59mZqDzmvJA9Y8jeENWBfsgn/F+jUz6rqCVoB
         2nWWedGg93482m3wh9+qr8gJn5CP/YCA58UodC3ni9bVzVB8chePlWrsVMtLU2XEYuy1
         L3Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798835445; x=1799440245;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JfA8zO7ze1GpHZX2DuwetxH2A1pLk1mIRpPmpU3+lrg=;
        b=sC48Z52rYpwuONxagasv4MvdQYQ6JLh1RTjs6I+wrXZuTT2ZOc4g0fNKa0Gwa2By6p
         a+V9Vj+KrpqGUhyi6M46TpbkCDydJO3vU/6YEwSvl5uyF9Ic5asRgqFlaY3vana8V2nY
         eqQEguh2aoosSDesLyolK+PiV3V3e+VFA5eeRT4fdfyCxjamtfOkqCIBpq2WH7unwk0V
         FjDi4RC5VQd+VulRYLPkvUrKWdE7kmHAezIVp4g6oEE0U7pejpwIsW1D4JcuIT2fUl5X
         5L5CkN/VtwWtoHaQljtJDLokz0GIqeRmsWaJtkCVkPVbAwlfQGsB2K9oO0S/qRSrZP9X
         U4wQ==
X-Gm-Message-State: AB4q+uHfBAKvToGArM4U7Lne/T7MRQ8gDU8lur9Gq45MvqjQKDGLU5Mb
	mYBV+eTzvb1P3QCipPJuE9Dr3Y1psnyyXjWRzlmYiaN9oo3fE5oU4Xo=
X-Gm-Gg: AZFdTZe5tMYwZl4p6WYMgfMNd9Al7RdynAFyg8MgM4ifeNyh7yGLuiUmBMbOpso2W7D
	76Wq+hcNTk43PHSAEXpr1fQqQ+Dt5J5XSLl+PR5c+X9jjTsIAqdPQuOmP+qnRbyDGnoYdsLrsmK
	CalGwRThyvEf3MDIw2fK4u0hXWcMBAkIqya+ok7eU3wgBIOaNTzsbLUFlVS6wEeKY16agOAaGOm
	R0EUNQ96M1Vb8vtbwryCu4PNfHVAvjrnFNmUNRlAVlB96fJFoxlSL6nCY/U9NFxKMjTx814Avtu
	+5gZsLbCuTSN7jCCBM5U3EXBt1NbMKj/X5L0eADSz0vt25owvdnFq1BABcSswM5ox1NNXquioFP
	IN52mPXiRjSg38+b2oeNr2jUOSp3MLLwrH8HhKdUsmJpuPMWgny5YEENI72tLGINVgihOIOT+nN
	4KtM76ZCQxXm+jAFxGLS0y1t4R7qq5BMyng85yFEh/2o8WGWY6kxPbbd4r5GTXsfIFTwnBkAtTy
	sKQQSxdxW0fmPaCQQMlte80tPbMhcJmo9RqTfto68IUn+z3X5DTf13EJYvGp069bGY1rjfAfais
	OCfsv4rXIDdTc1eNTFgO5mSguMnr9vEoh0UC
X-Received: by 2002:a5d:59c5:0:b0:4e9:b74e:67e with SMTP id ffacd0b85a97d-4f00dbfc844mr49283842f8f.21.1798835445151;
        Fri, 01 Jan 2027 12:30:45 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8187493sm66097954f8f.33.2027.01.01.12.30.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:30:44 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Allen Pais <apais@linux.microsoft.com>,
	Hamza Mahfooz <hamza@kernel.org>,
	Naman Jain <namjain@linux.microsoft.com>,
	Saurabh Sengar <ssengar@linux.microsoft.com>
Cc: linux-hyperv@vger.kernel.org,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH net v2] hv_netvsc: reject an invalid RNDIS packet alignment factor
Date: Fri,  1 Jan 2027 20:30:35 +0000
Message-ID: <20270101203036.2791546-1-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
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

From: Tristan Madani <tristan@talencesecurity.com>

rndis_filter_init_device() computes nvdev->pkt_align as
1 << init_complete->pkt_alignment_factor. The factor is taken from the
host's reply and is not checked. The shift is undefined for a factor of
32 or more, and it overflows a signed int for 31. Smaller values that
are still out of range give an alignment that makes the driver add up
to 4 KB of padding between batched packets, or that does not fit in a
send buffer section, so that the send buffer is no longer used.

RNDIS limits the factor to 7, which is an alignment of 128 bytes. Fail
the initialization with -EINVAL if the host sends a larger value, like
netvsc_init_buf() does for invalid buffer parameters. The host is not
trusted in a confidential VM, where this driver is also used.

This was found by code review. A regular Hyper-V host is not expected to
send such a value.

Fixes: 7c3877f275ee ("hv_netvsc: Implement batching in send buffer")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
Changes in v2:
- Reject a factor above the RNDIS limit of 7 instead of clamping it to
  ilog2(PAGE_SIZE), which accepted invalid values and made the limit
  depend on the page size of the guest.
- Describe the effect of an invalid value in the commit message, and how
  the issue was found.

Tested with a backport to 6.12 in a guest on Windows Server 2025, where
the host sends a factor of 3. The device works as before. With the
received value overwritten for the test, 7 is accepted, and 8, 12, 31,
32 and 0xffffffff are rejected on an MTU change, as are 8 and 32 in
probe. The device recovers once the value is valid again.

v1: https://lore.kernel.org/netdev/20261231184518.4045250-1-tristmd@gmail.com/

 drivers/net/hyperv/hyperv_net.h   | 1 +
 drivers/net/hyperv/rndis_filter.c | 8 +++++++-
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/net/hyperv/hyperv_net.h b/drivers/net/hyperv/hyperv_net.h
index 4841367fdab2f..2ecd7f5db7528 100644
--- a/drivers/net/hyperv/hyperv_net.h
+++ b/drivers/net/hyperv/hyperv_net.h
@@ -887,6 +887,7 @@ struct nvsp_message {
 
 #define RNDIS_MAX_PKT_DEFAULT 8
 #define RNDIS_PKT_ALIGN_DEFAULT 8
+#define RNDIS_PKT_ALIGN_FACTOR_MAX 7 /* 128 bytes, limit set by RNDIS */
 
 #define NETVSC_XDP_HDRM 256
 
diff --git a/drivers/net/hyperv/rndis_filter.c b/drivers/net/hyperv/rndis_filter.c
index 9622513275069..1da2b3594e89b 100644
--- a/drivers/net/hyperv/rndis_filter.c
+++ b/drivers/net/hyperv/rndis_filter.c
@@ -1115,7 +1115,13 @@ static int rndis_filter_init_device(struct rndis_device *dev,
 
 	init_complete = &request->response_msg.msg.init_complete;
 	status = init_complete->status;
-	if (status == RNDIS_STATUS_SUCCESS) {
+	if (status == RNDIS_STATUS_SUCCESS &&
+	    init_complete->pkt_alignment_factor > RNDIS_PKT_ALIGN_FACTOR_MAX) {
+		netdev_err(dev->ndev, "invalid RNDIS packet alignment factor %u\n",
+			   init_complete->pkt_alignment_factor);
+		dev->state = RNDIS_DEV_UNINITIALIZED;
+		ret = -EINVAL;
+	} else if (status == RNDIS_STATUS_SUCCESS) {
 		dev->state = RNDIS_DEV_INITIALIZED;
 		nvdev->max_pkt = init_complete->max_pkt_per_msg;
 		nvdev->pkt_align = 1 << init_complete->pkt_alignment_factor;

base-commit: a3aa9c4fb37098bc972a552399045aedb911300c
-- 
2.47.3

