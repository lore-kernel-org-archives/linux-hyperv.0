Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315608;
	b=Yv4+uIMr8JKMxLEwvj1LmHC1CdKo8X6VAh47MgtHu2Q2+Un7ajSW5YM79atUm38V183b
	 hbKRYR9hTpsB1TYsZt7TjoZKeUbmb0XPmUvHHjIHNZZCXa59Ok3xRu/RGIMLtPr7Fvd34
	 JZ8UmFerido5B2ibLspodfK0D6vh4iUq1YbtYiFNpBw4JO6p77sooxEW5njbAK9DrQVHl
	 dkqSCEWGnvTrGHVR8KnkXO48LT3gA5wtjbW0z3ypTi8tmuaMe5i6cEPfKV5hlpTS/lVXH
	 DMmsAv7CYL8L9px2N3/HM4MzEWZr+jpVOJqe/pjMeFu2kJuRBsbS2wN/zl1MExU638Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315608;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=7PwB3RjX+7iUI9QI5hIJgEtQgUDtLy30GLw3gQD8keg=;
	b=dOx8dwiWV81YtjAJUPtRnixnFY5cXxuXM1Abq6HOKtX7kJObewkrt0gzJk/Kd1GhIGUx
	 KKxsQRCeeRm2m+FrKIFGWqJD2B4iq1YnwFQlRZ/wK3QiNTPkvMLPkMAZW2CBV1ib7HymG
	 SFbOThuzIzVT1XB7s17YsnSDVqzdgWuoXXlKlbsjyl4yR1Nd/KkEFU9T3fbwXpovhdyEd
	 wLGqf9I+C8t1lO7348/CM3MPoK36sYJnXrlVQT6K07FMSfJxyUrNiBifj7P/oJP86f2eW
	 BPMa4sZF7LdnxwPFozmW1y2oUCbidwSG9axasJWDRFIjFqmoxtGUlJLocqAD3BhVJJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rbox.co;
	spf=pass smtp.mailfrom=rbox.co;
	dkim=pass header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b="V/L+A/hH";
	arc=none smtp.remote-ip=185.226.149.38
Received: from mailtransmit05.runbox.com (mailtransmit05.runbox.com [185.226.149.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 076E6606A6B2;
	Thu,  3 Dec 2026 16:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 076E6606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rbox.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rbox.co
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=V/L+A/hH
Received: from mailtransmit02.runbox ([10.9.9.162] helo=aibo.runbox.com)
	by mailtransmit05.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <mhal@rbox.co>)
	id 1xZ9k6-00181m-9a; Thu, 03 Dec 2026 17:33:10 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rbox.co;
	s=selector1; h=Cc:To:In-Reply-To:References:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From;
	bh=7PwB3RjX+7iUI9QI5hIJgEtQgUDtLy30GLw3gQD8keg=; b=V/L+A/hHZtlSaGbJB0XDHaZdgI
	0EEXIWj8MHOw5w8Mkj7KlhEMhZOr9jpKpbBP/Fp6S3h/NIENua6lEbVWXkPB/SQ7bnRH3JCWBFod+
	LGNJLAMfL80RPjOhQgVkcAo2/4Vt0DGAr6zp1U77NbTsfyc22QqSBzuIb2OXv9jWyvnGUCu/TzgZB
	wSZqJrc/Fz6TfPcG8U3Czdzj2iDLzSJuV7nQNcSazGKiM8fB+6vr/AvmwxwN/jKNxLfJLhdU9/TE7
	TvuMiag/aznHlM5sVicDj7tUclsfSs9+vCJsz2slA0BGd1+82VhdltQCkMYNuX2GgR3EJb4mp2yjh
	QwvAG0dA==;
Received: from [10.9.9.73] (helo=submission02.runbox)
	by mailtransmit02.runbox with esmtp (Exim 4.86_2)
	(envelope-from <mhal@rbox.co>)
	id 1xZ9jv-0001u3-Ro; Thu, 03 Dec 2026 17:32:59 +0100
Received: by submission02.runbox with esmtpsa  [Authenticated ID (604044)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xZ9je-000rIn-GT;
	Thu, 03 Dec 2026 17:32:42 +0100
From: Michal Luczaj <mhal@rbox.co>
Date: Thu, 03 Dec 2026 17:32:18 +0100
Subject: [PATCH net-next RFC 2/5] vsock/virtio: constify virtio_transport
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
Message-Id: <20261203-vsock-constify-transports-v1-2-ed0c08ca9e0c@rbox.co>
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
 include/net/af_vsock.h           | 2 +-
 net/vmw_vsock/af_vsock.c         | 2 +-
 net/vmw_vsock/virtio_transport.c | 4 ++--
 3 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/include/net/af_vsock.h b/include/net/af_vsock.h
index 3e28865578eb..0ddcf2325ba5 100644
--- a/include/net/af_vsock.h
+++ b/include/net/af_vsock.h
@@ -234,7 +234,7 @@ bool vsock_check_source(const struct vsock_sock *vsk,
 			const struct vsock_transport *transport,
 			const struct sockaddr_vm *src);
 void vsock_remove_sock(struct vsock_sock *vsk);
-void vsock_for_each_connected_socket(struct vsock_transport *transport,
+void vsock_for_each_connected_socket(const struct vsock_transport *transport,
 				     void (*fn)(struct sock *sk));
 int vsock_assign_transport(struct vsock_sock *vsk, struct vsock_sock *psk);
 bool vsock_find_cid(unsigned int cid);
diff --git a/net/vmw_vsock/af_vsock.c b/net/vmw_vsock/af_vsock.c
index 1d7d53542724..22dd45bdfc5f 100644
--- a/net/vmw_vsock/af_vsock.c
+++ b/net/vmw_vsock/af_vsock.c
@@ -480,7 +480,7 @@ void vsock_remove_sock(struct vsock_sock *vsk)
 }
 EXPORT_SYMBOL_GPL(vsock_remove_sock);
 
-void vsock_for_each_connected_socket(struct vsock_transport *transport,
+void vsock_for_each_connected_socket(const struct vsock_transport *transport,
 				     void (*fn)(struct sock *sk))
 {
 	int i;
diff --git a/net/vmw_vsock/virtio_transport.c b/net/vmw_vsock/virtio_transport.c
index b39c001260a9..8e5eac76ea2d 100644
--- a/net/vmw_vsock/virtio_transport.c
+++ b/net/vmw_vsock/virtio_transport.c
@@ -25,7 +25,7 @@
 static struct workqueue_struct *virtio_vsock_workqueue;
 static struct virtio_vsock __rcu *the_virtio_vsock;
 static DEFINE_MUTEX(the_virtio_vsock_mutex); /* protects the_virtio_vsock */
-static struct virtio_transport virtio_transport; /* forward declaration */
+static const struct virtio_transport virtio_transport; /* forward declaration */
 
 struct virtio_vsock {
 	struct virtio_device *vdev;
@@ -554,7 +554,7 @@ static bool virtio_transport_has_remote_cid(struct vsock_sock *vsk, u32 cid)
 	return true;
 }
 
-static struct virtio_transport virtio_transport = {
+static const struct virtio_transport virtio_transport = {
 	.transport = {
 		.module                   = THIS_MODULE,
 

-- 
2.56.1

