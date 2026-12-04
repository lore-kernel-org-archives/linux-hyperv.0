Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401155;
	b=Yf5IwQ1VIjNreMHn2jubI18WfaWOUuUxHB+woQcrfEsAkFaHzgt6jYmuYZN90357poAb
	 ExAQ90Yr4ucsfdXe5Gwstjcmxxk3K7gzeO8Sn4NkwO3oKeB0ve8I0RV3A4/oyMhbWeBsV
	 w+Izz93hPp3TRskK5b76dc8DS4r97fygmgignXjjMi8niSdn79RTaVbR7s+Xg+xE0A4i6
	 EkXGMgrFozm8FkGzCH44zeRM97bVc9STMv/mfOPe55WKponASJEXHGRqtlKmO8lyssvMr
	 GsjKzeGu8LUuhiCGNsFN2GKurjWV70wf67Rzejcydhds61aRqQzozq9PXFnuyZwWv7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401155;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Date:From:To:
	 CC:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Originating-IP:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=jfoCLPLTjWHZJsBz/VsHgqAw7VZR9whW0MDoFQ6XPk8=;
	b=VpmjKN5wLa04wyWcopXnNIZuxYFB4cIDFWBUUGJpUFsoPyCkFlJhoLxIEmj013KES7fs
	 ccxOEMnEO2TPzAwwcmqWgVjVIrE8hTFVx4cZC62R9hbVanutC/265AB65Od3w1EA/BzUS
	 jCqFMj3q1Cjt1aVGGLBAsCI50AetKkVaKmUTvtvcg7SUMmJ3jigWy6eKIlR3H1/Comorc
	 eXpQYyZSFKGBmth8QLxrmeXdJhZL2ELMHK4VBaQAxpiqZ0D+Abn2LRqywNoKDrvBmIRQP
	 czYo7hwJ2Aqx0T+U29ZTnPl0lh4Aqfeh6e2bSLZUljQf/CxwX9dmQSiq7TzrZuuGsBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=UncU7WwY;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00FFD606A33B;
	Fri,  4 Dec 2026 16:19:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00FFD606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=UncU7WwY
Received: from pps.filterd (m0528007.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4FVPSa3547064;
	Fri, 4 Dec 2026 08:18:56 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pps82601-s2048-2026-q3; bh=jfoCLPLTjWH
	ZJsBz/VsHgqAw7VZR9whW0MDoFQ6XPk8=; b=UncU7WwYZ+flT+h2uy2eH6mDHE6
	izJY03dLtKWF/Zrqri8qt9LBoQBR9Y69UKxhlrz11RoLLuQOA3CXUYrzd8E5Qsot
	BTQ59ARtxkM5GcAVBPaAIbTVBC08m+7RRTbff5d2jSNbE10p8VIwP9+AMWLiZHLQ
	Rd6P/yO9nBGQWBF28e91nHel8dJQqEC6IAclU8z9dP1YCmzFo5AIh0V76iOs8fe1
	TSfAE/hV//d943KmyfTkmp+rlhLqCcOvXajJaPdFbmEBJFHvP79Rwz9GcA3iHEMP
	FOeejyAikYhOE3Zvtqlr4AzobyeFbf3aWPJi3bVP9sHkTLOSQXTVm2UPvgA==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jbq7fueth-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT);
	Fri, 04 Dec 2026 08:18:55 -0800 (PST)
Received: from localhost (2620:10d:c085:108::150d) by mail.thefacebook.com
 (2620:10d:c08b:78::c78f) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.2562.57; Fri, 4 Dec
 2026 16:18:55 +0000
Date: Fri, 4 Dec 2026 08:18:49 -0800
From: Bobby Eshleman <bobbyeshleman@meta.com>
To: Michal Luczaj <mhal@rbox.co>
CC: Stefan Hajnoczi <stefanha@redhat.com>,
        Stefano Garzarella
	<sgarzare@redhat.com>,
        "Michael S. Tsirkin" <mst@redhat.com>,
        Jason Wang
	<jasowangio@gmail.com>,
        Eugenio =?iso-8859-1?Q?P=E9rez?=
	<eperezma@redhat.com>,
        Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
        "David S.
 Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Willem de Bruijn
	<willemb@google.com>,
        Simon Horman <horms@kernel.org>,
        Bryan Tan
	<bryan-bt.tan@broadcom.com>,
        Vishnu Dasa <vishnu.dasa@broadcom.com>,
        Broadcom
 internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
        Haiyang
 Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>,
        Dexuan Cui
	<decui@microsoft.com>, <virtualization@lists.linux.dev>,
        <kvm@vger.kernel.org>, <netdev@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, <linux-hyperv@vger.kernel.org>
Subject: Re: [PATCH net-next RFC 0/5] vsock: constify transports
Message-ID: <axLn6cRuGGSMBisR@devvm29614.prn0.facebook.com>
References: <20261203-vsock-constify-transports-v1-0-ed0c08ca9e0c@rbox.co>
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <20261203-vsock-constify-transports-v1-0-ed0c08ca9e0c@rbox.co>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA2NCBTYWx0ZWRfX4L8tDnAKmlq0
 02KRTB9hZtWjDKGDcJ5EVvC6yx+0+tTfKolM+2UUJcqqZx8+XJyD9vfrHkntTFJfoB4FxJswJt2
 3Ef4OWz/2aHEJ7EuGT73yq2BBphDkWw=
X-Proofpoint-GUID: -fNg0SdNjm0oaphv5u0Oi1i8L3_MjtgJ
X-Proofpoint-ORIG-GUID: -fNg0SdNjm0oaphv5u0Oi1i8L3_MjtgJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA2NCBTYWx0ZWRfXxzsV1myxXyKM
 gzUs7ltvE7lSstqzAZyyvtS/mGZle4G51+K67NkIANqVbbtFODh7rJGp6a5Qjo/FQGzofqvE837
 xWoRB8E1ZdmY4m3lVyLXp8gIN3OJNexv7WAZKiFigwrpcj5m1DXcu9s85uVL0teji/dvdnk0JWF
 HCcOHL78Gvj8p0n8I6Nj/vO2/c1fKqGj6s1XpSBd32XzuPgQ3IXHGfvj0Tg0oC8sKUEJXhfd8y0
 P1F9CcBU8CsivRpuEoI+HidKxdI5R2ZGpu09M10LRRPVWLYzHWvzPpLYx/SCJXWKm92Y7eGzTxe
 +0yFZfC64rWDbw5C7SVU45w7z/oGmGDX8/k2N5O7UFO0xhby0GgGtd8epfzwPRK/pkZXXGqqxOy
 n5xZYM3wKH6D8PPkRGlGiYRpABAUq7sWlvLuhfFGG14X5sI+Y9ytanWtbZkiT21PMnNRMAISjYq
 Vld+BQVKbubH/X9debw==
X-Authority-Analysis: v=2.4 cv=K5K3jCWI c=1 sm=1 tr=0 ts=6b12e7ef cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=7x6HtfJdh03M6CCDgxCd:22 a=4h92JMTCafKA-fb_NiOh:22 a=VwQbUJbxAAAA:8
 a=IipcjaVp8fvDmpN7SkwA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01

On Thu, Dec 03, 2026 at 05:32:16PM +0100, Michal Luczaj wrote:
> Hardening in the spirit of commit 56130915bbe3 ("VSOCK: constify
> vsock_transport structure"), which constified the only vsock transport of
> its time, but then effectively got reverted in commit c0cfa2d8a788 ("vsock:
> add multi-transports support").
> 
> virtio_transport structs are immutable, move them to RO memory. No
> functional change. Value added: less .data, fewer options to take over
> function pointers [1].
> 
> File sizes are essentially unchanged (deltas -8 to +64 bytes, <= +0.01%).
> Sizes of .text and .bss are unchanged, only movement being few hundred
> bytes of the transport structs relocating from .data to .rodata:
> 
>                                       .rodata  .data
> vsock.ko                              0        0
> vsock_loopback.ko                     +384     -384
> vmw_vsock_virtio_transport.ko         +384     -384
> vmw_vsock_virtio_transport_common.ko  0        0
> vmw_vsock_vmci_transport.ko           +352     -352
> hv_sock.ko                            +352     -352
> vhost_vsock.ko                        +384     -384
> 
> [1] https://www.kernel.org/doc/html/v7.4-rc5/security/self-protection.html#function-pointers-and-sensitive-variables-must-not-be-writable
> 

[...]

> 
> Best regards,
> --  
> Michal Luczaj <mhal@rbox.co>
> 

Thanks for following up on this. All LGTM. Sorry for letting it slip
through the cracks in my series.

Best,
Bobby
