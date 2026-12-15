Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358801;
	b=tulWv8oPZAGwqzqvFb1GTOpU5wYuViNh8dz3XJP2B8fdWLbjxcZ+g2pGuRjHRLsoEiaE
	 VLi4LYsgkORTBrYkaJFR5vRcUTk00iT3phKYj2PhlZL4eYNu7oVlN4BnJ+ecQh6auFi5H
	 xy7OJIcipZqFcje+OI3AofloLX4gP7XWyrick1fsCkZ3R7RuGE/goIal0K84cosXxRd2C
	 9O7ZNTgkZu78JybG+PzabYPbProiKc+kHvH2RJiepQ9dDakMxzJdrSb0LfpvctpEXx84Z
	 Ns3r7dxrwk65RAV2OSLxxCgTfHiQBswbmcNPO4cIJXe0P5v0xr4U9+rxPXppmLGmdMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358801;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=RBHt3WfNB4ZqUOdGGmxPKqUwCFOS170nBka88+r3UXI=;
	b=LmF5GtQ9O+/T7c/DBFTbTtmOUu9IOCEo5HGVvcWIUNuAriP05u6p1ZY7moxWGYioOM32
	 DXQtVjL3OME/lweTpa+xLngzYkbB3PFxI479K4352uLcTNRR/XLivb4F2CjGoMPPlR9N9
	 fMIoY5heQ79PlJCpbhlUbn4wKXSuc2jvCXUHLED5pD+RXZvbU8R5cAY9CzqYbnSJYdqlc
	 JMaaLplZ9QFOmJmMy062hiJVxgEnAGC/A4jazZHgosrE67CDxkNOheVhq2TjeA4bZ0+aa
	 xkKvKBORV9JeGBoPLklVHqV8dZXxxEGCoMkzU6ligaJYz0vh7YvHUVdoka8DgiiyJfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b="F4WeP/Qf";
	arc=none smtp.remote-ip=117.135.210.9
Received: from m16.mail.126.com (m16.mail.126.com [117.135.210.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8064D606A31D;
	Tue, 15 Dec 2026 18:19:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8064D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=F4WeP/Qf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=RB
	Ht3WfNB4ZqUOdGGmxPKqUwCFOS170nBka88+r3UXI=; b=F4WeP/QftXEjo5RtOk
	S/czRCjv4albPVumXSdyKTGTmK14sHn10uACMyDM/YTYtrk/c6XRFH1TnYBKCQoy
	/BapF6bKC0te4C3+9/zGxguE7buBq2OuPfeuS9mj9/5Wsze6xYRXtmimed22h5yJ
	CvZNJ3c1aHY7mNQRyKxYVpE6w=
Received: from pbo.. (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3BzmahCFreuiLFQ--.32928S2;
	Wed, 16 Dec 2026 02:19:08 +0800 (CST)
From: Zizhen Liu <pointerliu@126.com>
To: Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: linux-hyperv@vger.kernel.org,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	Zizhen Liu <pointerliu@126.com>
Subject: Re: [PATCH net] hv_netvsc: fix dma_range use-after-free and SWIOTLB leak
Date: Wed, 16 Dec 2026 02:19:06 +0800
Message-Id: <20261215181906.2257360-1-pointerliu@126.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208130836.3872274-1-pointerliu@126.com>
References: <20261208130836.3872274-1-pointerliu@126.com>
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
X-CM-TRANSID:_____wD3BzmahCFreuiLFQ--.32928S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7GryrGF45CrykKw13KF4kWFg_yoWfJrg_Wr
	Z5CrWkuFs8G3Z7Ga18tFWrJr1xCrZI9ws3W3yrZa9rGa45X348XFs3XryrtFn3X3yUtws8
	Cw4FkrWUZrnIqjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7VUUBT5JUUUUU==
X-CM-SenderInfo: hsrl035huox3a6rslhhfrp/xtbBqx1r8mshhJ0IBgAA3y

On Tue,  8 Dec 2026 21:08:36 +0800, Zizhen Liu wrote:
>  - netvsc_dma_unmap() does not clear packet->dma_range after kfree().
>    For RNDIS control requests, get_rndis_request() links the request
>    into dev->req_list before netvsc_send_pkt() is called, and
>    rndis_filter_receive_response() does not unlink it before calling
>    netvsc_dma_unmap(). A duplicate or early host VSP completion for an
>    in-flight req_id therefore re-enters netvsc_dma_unmap() with a
>    dangling packet->dma_range, causing a kmalloc-16 slab use-after-free
>    read, invalid dma_unmap_single(), and double-free:

Please drop this patch. As Sashiko pointed out, the duplicate-completion
race is rooted in rndis_filter_receive_response() not claiming the outer
rndis_request under request_lock.

Sorry for the noise,
Zizhen Liu

pw-bot: rejected

