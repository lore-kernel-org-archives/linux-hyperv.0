Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315592;
	b=cchrLrU/fZansMDhTIRL42aZ6WZaJSA+3uT6LPoWeGkEAoewDS7qYvGhsHj8m6XXucB6
	 d8+6yoZFyxXTEBnuYhfjLl01B7Ih2q0bJ7ukN1eFGzSmUMJNkwV/MOPRRKiRbWcBkdCJp
	 46yDcUO9jl1k+HuvMeEl6ca5Xdo9F1X6jBeGVTe/wBb2YhFQ/lkdbbR3pjYkMytSeFYKH
	 JIg/LIppiGKCiFX8vQ0CUmVVO9GqWO/era/yESv2rPD9A51qFb5Z/QstE89hQ83cp/hOM
	 XLlmtVT8dlXknJaYRX2zKOG/MHuXJPaC+Twu83ltDmpUXgA+uTX5dCiO/HYSPGk4znw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315592;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=GnI1rouS0tZKUGE5Cnbl+3XCLKpACl2B2q+xsmgwBHg=;
	b=06X5MgiTwNm24ByNY5sRqSN5iOyR8SSN56YBZ0EJDpk1UVvjjpcvmOml9Rb53uiJkUtJ
	 Xrd4eHSpx6SNiUzsQfzik6FmcaXDfjJ0zvvhRvt+HM9rr6oXt0MPQpU7jS64oomyYqmI1
	 dwc4oBsL1m7ypZ3lRaFqkw5e/1v+TyT0kQbrUYKucWVIaRObKMAJ6/d3I3r2zGpvg9Dts
	 AVEzTWzBIxfJlP9MhR39TsAP6+x7xyD726a7eO+Z2alTOfl+cOAZ/++f9gFchn9VKzFQt
	 lBqTuFjSfqdq83m8yUw+JSy1+CW5DbN/dMrjXSBwwp5GPkROEW9pYmxOeq3Dmm20tqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rbox.co;
	spf=pass smtp.mailfrom=rbox.co;
	dkim=pass header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=b8Zr6HSR;
	arc=none smtp.remote-ip=185.226.149.37
Received: from mailtransmit04.runbox.com (mailtransmit04.runbox.com [185.226.149.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0810606A322
	for <linux-hyperv@vger.kernel.org>; Thu,  3 Dec 2026 16:33:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0810606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rbox.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rbox.co
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=b8Zr6HSR
Received: from mailtransmit03.runbox ([10.9.9.163] helo=aibo.runbox.com)
	by mailtransmit04.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <mhal@rbox.co>)
	id 1xZ9k2-00192D-Vm; Thu, 03 Dec 2026 17:33:07 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rbox.co;
	s=selector1; h=Cc:To:In-Reply-To:References:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From;
	bh=GnI1rouS0tZKUGE5Cnbl+3XCLKpACl2B2q+xsmgwBHg=; b=b8Zr6HSRAKqkY2CLNKoXldudGC
	MIce4D2CStEuvscf85gcGVgVHPSgVvbzHToAacV+EHyzr/zU2DqQ3JPj1VoW3H7IK9MlsAEhQx3ns
	7HIE5GB+dn/XgVCkxPx/G2sGuyVUz5mYU0iaNFWxDiwQuz1JYpoSLFAL4s6J0y6LQ9y7HYP0Cn2FC
	ngXJbo7XLbFIGaZgXx+kwuXIDlKpJYnEU5lKaAgsJt/9Xsofm/9xzLd4RGKUQiD5c36rVOWiV0jDi
	SfaGeNEKbm5lwt02ewVMLOz04OtTA/LXmtvO2JFgNimOxwzMw6XYg7EoOxvTrX3/JExgnFvkZ0+kX
	QF59vRiA==;
Received: from [10.9.9.73] (helo=submission02.runbox)
	by mailtransmit03.runbox with esmtp (Exim 4.86_2)
	(envelope-from <mhal@rbox.co>)
	id 1xZ9jw-0005S1-Sw; Thu, 03 Dec 2026 17:33:01 +0100
Received: by submission02.runbox with esmtpsa  [Authenticated ID (604044)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xZ9jd-000rIn-9i;
	Thu, 03 Dec 2026 17:32:41 +0100
From: Michal Luczaj <mhal@rbox.co>
Date: Thu, 03 Dec 2026 17:32:17 +0100
Subject: [PATCH net-next RFC 1/5] vsock/virtio: constify loopback_transport
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-vsock-constify-transports-v1-1-ed0c08ca9e0c@rbox.co>
References: <20261203-vsock-constify-transports-v1-0-ed0c08ca9e0c@rbox.co>
In-Reply-To: <20261203-vsock-constify-transports-v1-0-ed0c08ca9e0c@rbox.co>
To: Stefan Hajnoczi <stefanha@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>, 
 Bobby Eshleman <bobbyeshleman@meta.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Bryan Tan <bryan-bt.tan@broadcom.com>, 
 Vishnu Dasa <vishnu.dasa@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Haiyang Zhang <haiyangz@microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
 Dexuan Cui <decui@microsoft.com>
Cc: virtualization@lists.linux.dev, kvm@vger.kernel.org, 
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-hyperv@vger.kernel.org, Michal Luczaj <mhal@rbox.co>
X-Mailer: b4 0.15.2

Struct is never modified. Add `const` qualifier, let it be moved to
read-only section.

No functional change intended.

Signed-off-by: Michal Luczaj <mhal@rbox.co>
---
 include/linux/virtio_vsock.h            | 2 +-
 net/vmw_vsock/virtio_transport_common.c | 4 ++--
 net/vmw_vsock/vsock_loopback.c          | 2 +-
 3 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/include/linux/virtio_vsock.h b/include/linux/virtio_vsock.h
index 46058d354940..08e9606b7e24 100644
--- a/include/linux/virtio_vsock.h
+++ b/include/linux/virtio_vsock.h
@@ -280,7 +280,7 @@ virtio_transport_dgram_enqueue(struct vsock_sock *vsk,
 
 void virtio_transport_destruct(struct vsock_sock *vsk);
 
-void virtio_transport_recv_pkt(struct virtio_transport *t,
+void virtio_transport_recv_pkt(const struct virtio_transport *t,
 			       struct sk_buff *skb, struct net *net);
 void virtio_transport_inc_tx_pkt(struct virtio_vsock_sock *vvs, struct sk_buff *skb);
 u32 virtio_transport_get_credit(struct virtio_vsock_sock *vvs, u32 wanted);
diff --git a/net/vmw_vsock/virtio_transport_common.c b/net/vmw_vsock/virtio_transport_common.c
index 027fe41c676a..8f8d0846885d 100644
--- a/net/vmw_vsock/virtio_transport_common.c
+++ b/net/vmw_vsock/virtio_transport_common.c
@@ -1702,7 +1702,7 @@ static bool virtio_transport_space_update(struct sock *sk,
 /* Handle server socket */
 static int
 virtio_transport_recv_listen(struct sock *sk, struct sk_buff *skb,
-			     struct virtio_transport *t)
+			     const struct virtio_transport *t)
 {
 	struct virtio_vsock_hdr *hdr = virtio_vsock_hdr(skb);
 	struct vsock_sock *vsk = vsock_sk(sk);
@@ -1777,7 +1777,7 @@ static bool virtio_transport_valid_type(u16 type)
 /* We are under the virtio-vsock's vsock->rx_lock or vhost-vsock's vq->mutex
  * lock.
  */
-void virtio_transport_recv_pkt(struct virtio_transport *t,
+void virtio_transport_recv_pkt(const struct virtio_transport *t,
 			       struct sk_buff *skb, struct net *net)
 {
 	struct virtio_vsock_hdr *hdr = virtio_vsock_hdr(skb);
diff --git a/net/vmw_vsock/vsock_loopback.c b/net/vmw_vsock/vsock_loopback.c
index cacd313a454b..02341064a716 100644
--- a/net/vmw_vsock/vsock_loopback.c
+++ b/net/vmw_vsock/vsock_loopback.c
@@ -60,7 +60,7 @@ static bool vsock_loopback_msgzerocopy_allow(void)
 	return true;
 }
 
-static struct virtio_transport loopback_transport = {
+static const struct virtio_transport loopback_transport = {
 	.transport = {
 		.module                   = THIS_MODULE,
 

-- 
2.56.1

