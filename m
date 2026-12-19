Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797711428;
	b=C1mzSslng/QshpRVhtXTlSOFOusG7eAGyY5nNpRwTqCtWd9Ld+/dlPY3J+0FAUbUpcKc
	 7TkOX1jhuEbplUX1bi06RKLybkb6UZfJANp6Z59eZRcaGVxxGZHywrkDfIJ8kfjKkDE0Z
	 t9iS8J+qKwDKDQEAWvKgL/kreAErWsVAlsfMDCITxb4uzCI5TWYgRZWuVwrg73majgBNP
	 QTanIqj0vAxB/qwNzWOLH+8kylKbxpdtmdILZAyaqSpvucvoKPDZtopKITfRilumPbH8b
	 uQpPQV4owAQTwkpefngaKL2LTxygSPzwuc6gmfnwZPBFCKc5EorDMn+Fvq8o8BwYzQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797711428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=g24WtGjrDwtAbT8uVgDBZBS1sLTLPgEDLY0Nz8GJPNg=;
	b=Fvkj+jWkKWuKw7ENx4sRl5Raccwx7ENRW4jDTD1mxC/E93N3FzIF8XrNauA1QJrsjoF9
	 wk/uUbOcH8HZ3avn6gKLLRqxtsaMOk3lWL96IizCTAld42kQw9bOdDKL71U3ZeOykf75B
	 01qjX6AZgs7CQEo9SJmw+NDTU/8YEw7CEz/44HGuslurMzgkXVEIPbM1wCcs+ic1+ejla
	 +DVbSC+vnrQ74z+Vw8n5gQ6mSx+Ww6eo/rW5hMJ87ljNmkPpoel1O5UI3NqNBf3CWoLOt
	 RN2Tm+f0RmF0Ofq21l8w4xbY40QtZMQlO+hgHvs/mXyDVCcX4DxULz06EvathvEqs7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=tn61qEyr;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4CA1606A338
	for <linux-hyperv@vger.kernel.org>; Sat, 19 Dec 2026 20:17:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4CA1606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=tn61qEyr
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c530a7692bcso437980866b.2
        for <linux-hyperv@vger.kernel.org>; Sat, 19 Dec 2026 12:17:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797711426; x=1798316226; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g24WtGjrDwtAbT8uVgDBZBS1sLTLPgEDLY0Nz8GJPNg=;
        b=tn61qEyrtlCPJzKB6iSO8LmXQZHhTXn0PZCxv2oa/GvqD0cUHRSqKvQ1mjtXqADqV8
         OTtuNAuq8VqtAi1zLsBwkdQCiSqmHxJNem8ef11TBRLmvMO+c8gRIC/CkRTzNJ/dMDe+
         IReXBlrO6mnlVo4cxeVTwICnFa88aD3DoxQFiXDRtcHTyRjB7ZPfBJBog3IkoiN9POVE
         bVfp3OaNdkQU6+wzVRI/mT3ej2VTe0MKANFQlLDvnsBGTjaAcr3Q6xL8tDZv5hUgdQ1U
         012ivUj9KZcB7XkM8s8i56Ks4LBOKj2e8Qe4mnoACKLrZhRexCGkLxkOESjkgSwS/tTv
         p9dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797711426; x=1798316226;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g24WtGjrDwtAbT8uVgDBZBS1sLTLPgEDLY0Nz8GJPNg=;
        b=pgPckSAdi/ZUUoh3JKTP7y8mK1Qs6d7IxkivUCv00sDl/f9s1xno1JQ1GmR7tUznxb
         dzClnOP/o8wKo6YZJ7TFF+igZAJHQmCSb/g4sg3WRFXFhOEmZLXIpNGSqFPE/pNbURKP
         rETkH9uREYoYGnwEjoWU5Qr9uPxgWjY+WwJRMp7IHMfwfekif7TYhTMDiRunj7kNGYy5
         HVfkM098JoJth1XVVGIBpj+EltiZPNUSpbUbzR7gZCVsB5jlLeHbaDVCdNwzeaALL4AD
         zOdMDwgwULT4dGMhfYfSLtMgVZUHFoybqu6FZiO48yyFIFWZAvETTVx7MBUKKpkZM5mB
         g0gQ==
X-Forwarded-Encrypted: i=1; AL+hErEY8Q2Vsrai5F8Nr5DLiXc305wmJ8wBQ0JqQ9aMOv3BF3oqYdRbT/Qye9C8jQ53yZJFwydAbVyzNC3U2LY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTDb4XnqhuKwJ4jP0s13K0SGqYlSEYvaX9Smsf7umA8dwFJX+k
	LOVeh9F9vMpc5J/+wQ/a3RL3W+kAjZOgFX7PH705DCPlM+sZtXFtUipkNXcZW/xqPg==
X-Gm-Gg: AZFdTZfh+iQfeBrIj1yAJXaWrcrU95YO171w1Eej4nAWC956OUJpRZTU2iPs9g09Wzr
	9Klc60qqyGLfhVKlNXrgS5jpgQrMgB61rkGYoMHHwQiuUfdTCRl704/pS3//60d0079SdHgAfiS
	O8eMaOZtrOLFbjnEAaQAb90FZMmB91mxGy0EOsQQpvbnCGyMQoOmKQKZZzuLgyMuGPpruEyovgV
	RepV1B05TAnRgJPcpR0zY2pubOl9yJloWNbpfNvXQERNuUtUsNLZnDa+1lV5Fb8G+dshOVT/v2Q
	GrNcJydJBa/PYR6I7ySo/vbNGXNUHPg/rRugOKitH42oy6pWAM8UJY+p6N9pOvOE0RglpQTLfSr
	ZsamvzV6uZGdz5K5zCFacY/2D7WCP6UumV8Xwo0Dd1WY14KJnUtWNQGbSv/eSIT7+JuI7iwHFxM
	wQgiFus+lSGH1GLyVc4qxtxkBZzyGQo2ovaQQMLPkyR8yUYV8E3k/YvWOreHW5xsPm7uq8FbQ/F
	N41DhFpG+Y5JMpQcDT5GnC2bwRIG9QB1yMGOpmJt4Eok4WeHFoCiAVhfnR/UG7sDEpzXav0uLM4
	QhIhm86oUyqG8x6uMnzYIPiavx5USWe8Cz9UQqV6RRO9nCthJl7c1o8AeDMbTg3Ot8d9Do1ZZDc
	mhDqaxEcfrMyY0rhrgya/+SKtv9ZdwsEWq9bqaVFv7onJ2voMNDHD3K9hbTT27lO91H++SkQQUV
	u9iqO73SiSnyO8WpEzUAup/q+7dUPc/J53nt4L4Xa5FNKh5piRQweopYeGdPR1O41D+OOzdtbqi
	KzqywKao6bYTtlAlhzHroEqk5dGeQQCFxFTKaKsQCVTu+9MdMbwiwxYFGrQcotKvUTAm8l4HUmg
	0rwSFyQSUCRuLItBf7WcLP2120+HOeV2gjU=
X-Received: by 2002:a17:907:9688:b0:c40:5ee3:8698 with SMTP id a640c23a62f3a-c599c6df0damr125407766b.31.1797711425068;
        Sat, 19 Dec 2026 12:17:05 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a633975sm58060866b.54.2026.12.19.12.17.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:17:04 -0800 (PST)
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
Subject: [PATCH net v3 2/3] hv_netvsc: keep the RSS key across an attach with one channel
Date: Sat, 19 Dec 2026 21:17:00 +0100
Message-ID: <20261219201701.1672758-3-julius@bairaktaris.de>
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

Since commit 17d912568984 ("hv_netvsc: Fix hash key value reset after
other ops"), netvsc_attach() programs the RSS key that
netvsc_devinfo_get() copied from the old rndis_device. Every attach
allocates a new rndis_device with a zeroed key, and the key is written
only when RSS is set up, which an attach with one channel never does.

So after "ethtool -L eth0 combined 1", "ethtool -L eth0 combined 4"
gives the host an all-zero Toeplitz key: every flow hashes to the same
value, and all receive traffic lands on one queue.

Start every rndis_device with the key of the device info it is created
from, and give the device info made at probe netvsc_hash_key.

Fixes: 17d912568984 ("hv_netvsc: Fix hash key value reset after other ops")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v3: new patch (Sashiko on v2 2/2)

 drivers/net/hyperv/hyperv_net.h   | 1 +
 drivers/net/hyperv/netvsc_drv.c   | 2 ++
 drivers/net/hyperv/rndis_filter.c | 4 +++-
 3 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/net/hyperv/hyperv_net.h b/drivers/net/hyperv/hyperv_net.h
index c6033c4a8fb64..9edff5e054dbe 100644
--- a/drivers/net/hyperv/hyperv_net.h
+++ b/drivers/net/hyperv/hyperv_net.h
@@ -170,6 +170,7 @@ struct hv_netvsc_packet {
 };
 
 #define NETVSC_HASH_KEYLEN 40
+extern const u8 netvsc_hash_key[NETVSC_HASH_KEYLEN];
 
 struct netvsc_device_info {
 	unsigned char mac_adr[ETH_ALEN];
diff --git a/drivers/net/hyperv/netvsc_drv.c b/drivers/net/hyperv/netvsc_drv.c
index 2a218ef856710..ab9f13d7b6211 100644
--- a/drivers/net/hyperv/netvsc_drv.c
+++ b/drivers/net/hyperv/netvsc_drv.c
@@ -960,6 +960,8 @@ struct netvsc_device_info *netvsc_devinfo_get(struct netvsc_device *nvdev)
 		dev_info->send_section_size = NETVSC_SEND_SECTION_SIZE;
 		dev_info->recv_sections = NETVSC_DEFAULT_RX;
 		dev_info->recv_section_size = NETVSC_RECV_SECTION_SIZE;
+
+		memcpy(dev_info->rss_key, netvsc_hash_key, NETVSC_HASH_KEYLEN);
 	}
 
 	return dev_info;
diff --git a/drivers/net/hyperv/rndis_filter.c b/drivers/net/hyperv/rndis_filter.c
index dc0ec780b068c..bb0fde6487f85 100644
--- a/drivers/net/hyperv/rndis_filter.c
+++ b/drivers/net/hyperv/rndis_filter.c
@@ -52,7 +52,7 @@ struct rndis_request {
 	u8 request_ext[RNDIS_EXT_LEN];
 };
 
-static const u8 netvsc_hash_key[NETVSC_HASH_KEYLEN] = {
+const u8 netvsc_hash_key[NETVSC_HASH_KEYLEN] = {
 	0x6d, 0x5a, 0x56, 0xda, 0x25, 0x5b, 0x0e, 0xc2,
 	0x41, 0x67, 0x25, 0x3d, 0x43, 0xa3, 0x8f, 0xb0,
 	0xd0, 0xca, 0x2b, 0xcb, 0xae, 0x7b, 0x30, 0xb4,
@@ -1492,6 +1492,8 @@ struct netvsc_device *rndis_filter_device_add(struct hv_device *dev,
 	if (!rndis_device)
 		return ERR_PTR(-ENODEV);
 
+	memcpy(rndis_device->rss_key, device_info->rss_key, NETVSC_HASH_KEYLEN);
+
 	/* Let the inner driver handle this first to create the netvsc channel
 	 * NOTE! Once the channel is created, we may get a receive callback
 	 * (RndisFilterOnReceive()) before this call is completed
-- 
2.53.0

