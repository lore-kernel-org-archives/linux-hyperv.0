Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796697806;
	b=1Rx8Z4UegyuFG/y5PY7Xi1cJ8/MVJghWHiD/2e/CpIXWPAvJJk4wdoyY1Nt4pMEDJo+D
	 KUeYRywPOACHSUmL03/nGML2m81yGi7BDFlWlfSNg6Q3eA8fjM4ThKr8UfagGEnBZjRbr
	 uF0xNoxzP2Xr+XfGCEMIsAjGA7jtrjssfb+slxlJF1Gd7tdoWiaN4gt2POzvQ+7YtfnHL
	 aailsxLn7VFEeUq1h1Knl+obY1/wfzqbMaOtd0SBP55VHzllwSzvDoRaJqrETHRR9zx/Q
	 jvdtmzn0bflsRUmSVJK4EMNhvkn/Sh4n6K3oNILu+Yj5vM3SXwgVIf3jq3JojbUlh0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697806;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ziF46zQYiBj2opNui5A7/4qyvEHOKljDXBcM3W6DYcw=;
	b=D7TsR4YveqVGFpPRrN1XqUtS/ZF+uQOBEHbIIWqM8qSQKlVgExEepwmoIzyh7Rz2G+ND
	 WUZ3tQ4qDbTO0moKRXbUo+rPVCvSRXeolKW5wUyFjVLGJvfNjpcZsKKxxXGDEtdMxy20s
	 QH/9+YFUGEbUdfKYT117w3/5A8SuinTuGTmRwkI25QHGu3dMIelcTY4eM9FvgRuvOTASq
	 Bvpsx8NDBcYQfz2uTVk5j9LIBKsSxsf6CCTHgnRreBzvKMvEXaZVtvmUbWBvyOfLzorpe
	 nLLxJ9CwuTcHeRuFiIIfMudpLwf0oYcwR3kR65jqkXJjHucmQ0KbrtWBPtX3B3YIq9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aq4+guDL;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 355A8606A32D
	for <linux-hyperv@vger.kernel.org>; Tue,  8 Dec 2026 02:43:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 355A8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aq4+guDL
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-387609bc451so434185eec.1
        for <linux-hyperv@vger.kernel.org>; Mon, 07 Dec 2026 18:43:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796697805; x=1797302605; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ziF46zQYiBj2opNui5A7/4qyvEHOKljDXBcM3W6DYcw=;
        b=aq4+guDLJcbLTd9oM0LCbthega3fdU12PckRmcaP5nTNcX1RWDil9rKdJRcz4LMJvL
         I9kJG/7AJjzOTvBeUVBo9L7eCIuRhzWjTWTKYHQuPFddRdLwVY+yjp6w1t9AdUU6wL2y
         WhRh1bNKQqVh1Pj/tc75LPyZFfsqDv3Ef6jHhdhJBCT6NYdqV8h9i9rerScN3gvLTRta
         pDMTwNSI9be84wWftfkwO7am5oFnxYbampIybsoEWWLMxNg9Yx7y37hdB5y4b+2lva6p
         BfH1aB5WrYLo2IRRoTzuPI5LVbcImjTp9dS7b+O9Tid/WrBZST8YoW48b3viG4btib6c
         BEWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796697805; x=1797302605;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ziF46zQYiBj2opNui5A7/4qyvEHOKljDXBcM3W6DYcw=;
        b=ureXKBSW7NoH9TE0AkDgKZ9PkO1c6fcWIttGIVWvBUvrrd/0udyy4Y1YWCOT9bl0ft
         7vr4wTVdvB0QF+2Cz0QXqdGcpglaZEcy2xzkVVFrXizJrePK4zyyt4Da1J4bFe39uhOm
         09X4g8thKONQbvbX7uOmK8hVmj2C5Fj/TNjbYPe4bBbIPwKGG4uStGb75xpwDeQAhsuk
         PcyLvEjcjy+EGgB7XC8JGRo37XfSNdo1vNv2taYy4p57yhE2bbnsYkBEFypf5dYsyW6d
         aHyJ7AggsDBzhnHQN4A71g15w+pdF4BSobmrE1HZBTXbM0uUyS1u7J1xXOmEkmDHXXiJ
         Xd1g==
X-Forwarded-Encrypted: i=1; AL+hErFiVRebrmS7TK2mPKFp9ikCwLSZowuXiwGEt2H5dF6sj69o+4QH4aeiYi9EgWK3nvFjNyiWkKd75LT3umc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Fad50EOQQlyuqWarylBYV+M19MLbw29uo/SHYIdZ0jwO51zK9
	FGIosTriYfw9H25CMmaxRZepYtAvnkA/vHu3HL7vgr+XHptJ2qTm/poS
X-Gm-Gg: AZFdTZe5IoAbBVDHT8/Yon2XpT9nxRsQBlz1GYBVqGe5RDwmm8Lpim+IWry8lgdWAhq
	exMOn+rFVVa+r6EJEgBt0RI/kA20p0fSuLHh5y8zXsevarIp62HRQGHk8hxJBhNz4GLfBMVDB2B
	EcjuBUsF/JTbZMsj9hsjbSZlto9qlfD4gPDTIT1e9DjbQTfI4VI17BwvK0LGZUA3znlNmSuG+hm
	MS7wZQKejWZwmUpIaHTsO9V791pNGKa0vjMXXIxaB3yQqNmQrLswDP2Qi7NlefJ07OM9Im1gWNG
	5JsZna/ntXXE5lUWKaGzM+wxsDotF/eSTeFf8pXQJ/aRRS9r2LWKTEd961NySIy17wzxCMmYezt
	7veYu8a0CIozqacJRIFoNCNat4av2tejaAr5ak0eVg3f4zaHIAVE2GhoAyDkTWZWX/SVAH9aU8a
	17LqvclG87CeWqm65L6ppLgp0JNq5r276/L42stGmDJ/gmFjrS/I1O9im91SxPN5h4y1OL0HyVY
	YiSjMC95+8YmqCT8X0UX6pDqutypAANKCYrNDFCp6o7TxEguu5tdvKQ84F8TWQW9pxKSxkK4pwG
	iWlmnMQvRrn2EFh4ONRwsEDPKxcFSXe8Ig4zAaz2imy4uFqDS8CcI00bWn/QSxo=
X-Received: by 2002:a05:7023:e62:10b0:1ab:90a8:87a2 with SMTP id a92af1059eb24-1b5f3822d89mr1195122c88.11.1796697805213;
        Mon, 07 Dec 2026 18:43:25 -0800 (PST)
Received: from jmaxwell-thinkpadp1gen4i.redhat.corp ([210.185.90.163])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6323d8esm46712033c88.0.2026.12.07.18.43.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 18:43:24 -0800 (PST)
From: Jon Maxwell <jmaxwell37@gmail.com>
To: haiyangz@microsoft.com
Cc: wei.liu@kernel.org,
	decui@microsoft.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	dipayanroy@linux.microsoft.com,
	ernis@linux.microsoft.com,
	longli@microsoft.com,
	gargaditya@linux.microsoft.com,
	hamzamahfooz@linux.microsoft.com,
	linux-hyperv@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stephen@networkplumber.org,
	jmaxwell37@gmail.com
Subject: [PATCH net-next v2] net: mana: Clamp the recorded RX queue in mana_select_queue()
Date: Tue,  8 Dec 2026 13:42:38 +1100
Message-ID: <20261208024238.1413089-1-jmaxwell37@gmail.com>
X-Mailer: git-send-email 2.56.1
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

mana_select_queue() falls back to the RX queue recorded in the skb when
the socket-cached TX queue is unusable:

	txq = sk_tx_queue_get(skb->sk);

	if (txq < 0 || skb->ooo_okay || txq >= ndev->real_num_tx_queues) {
		if (skb_rx_queue_recorded(skb))
			txq = skb_get_rx_queue(skb);
		else
			txq = mana_get_tx_queue(ndev, skb, txq);
	}

	return txq;

The bounds check only decides whether the socket-cached value has to be
recomputed; it does not validate the value that is returned.  The
recorded RX queue belongs to whichever device the skb was received on,
so when a packet is forwarded from an interface with more queues than
the MANA port has, an out of range index is returned and
netdev_core_pick_tx() complains:

  enPX selects TX queue 43, but real number of TX queues is 32
  enPX selects TX queue 42, but real number of TX queues is 32
  enPX selects TX queue 33, but real number of TX queues is 32

netdev_cap_txqueue() then forces every one of those packets onto TX
queue 0, so besides the log spam all affected flows collapse onto a
single queue.

This is easy to hit when traffic is forwarded out of a MANA port.
Other devices may size their queues differently and end up with more
TX queues than the MANA port has, so the index recorded on receive is
out of range by the time it reaches the MANA transmit path.

Wrap the queue into range, the same thing the generic path does in
skb_tx_hash() and that mlx5e_txq_to_ch_ix() does for mlx5e.

Clamp after the whole block rather than only in the recorded-queue arm,
in case mana_get_tx_queue() returns a txq greater than num_txq.

Fixes: ca9c54d2d6a5 ("net: mana: Add a driver for Microsoft Azure Network Adapter (MANA)")
Signed-off-by: Jon Maxwell <jmaxwell37@gmail.com>
---
v2:
- Make comment accurate for current kernel revision
- Snapshot real_num_tx_queues into a local, so the bounds check
  and the wrap can't see different values if ethtool changes the
  queue count underneath us
- Wrap after the whole block rather than in the recorded-queue
  arm, so the mana_get_tx_queue() path is covered too
---
 drivers/net/ethernet/microsoft/mana/mana_en.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/microsoft/mana/mana_en.c b/drivers/net/ethernet/microsoft/mana/mana_en.c
index 95bf153c3e1a..937a2d356a66 100644
--- a/drivers/net/ethernet/microsoft/mana/mana_en.c
+++ b/drivers/net/ethernet/microsoft/mana/mana_en.c
@@ -684,20 +684,29 @@ static int mana_get_tx_queue(struct net_device *ndev, struct sk_buff *skb,
 static u16 mana_select_queue(struct net_device *ndev, struct sk_buff *skb,
 			     struct net_device *sb_dev)
 {
+	int num_txq = READ_ONCE(ndev->real_num_tx_queues);
 	int txq;
 
-	if (ndev->real_num_tx_queues == 1)
+	if (num_txq == 1)
 		return 0;
 
 	txq = sk_tx_queue_get(skb->sk);
 
-	if (txq < 0 || skb->ooo_okay || txq >= ndev->real_num_tx_queues) {
+	if (txq < 0 || skb->ooo_okay || txq >= num_txq) {
 		if (skb_rx_queue_recorded(skb))
 			txq = skb_get_rx_queue(skb);
 		else
 			txq = mana_get_tx_queue(ndev, skb, txq);
 	}
 
+	/* The queue was recorded by another device, which may
+	 * have many more queues than this port, so wrap it
+	 * into range like skb_tx_hash() does. Also take ethtool
+	 * txq changes into account.
+	 */
+	if (unlikely(txq >= num_txq))
+		txq %= num_txq;
+
 	return txq;
 }
 
-- 
2.56.1

