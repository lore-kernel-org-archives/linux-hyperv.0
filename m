Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315594;
	b=XRkbS+y1+SI27cx92rvKxuFRByqt0Pdo13Zp2gzSvrWq/thMoSqdeTgGJQgFyYIEGbAK
	 ReAZuue7x4vYMY0BEsIz7OAdxsJ3OtTCGbg1UansaqbhKtdIAM/Dh60/sMEIbnzY1CbS5
	 T/PQfUWkMbgdbiBHQYd1CMWKeBZkqzrf0s2DLSxZKbHcg+UdM1eeSQ8IfkPKPqNllmUZX
	 KqK3EgepPDPFx4WExtqzi9NuswbWFfWR9Zty4aP/sBrSiif0MbfNyWMpec3UqYlV97Lsp
	 4ay3O1YCA5k3OlDDQ1Caihq+06C+SlrYUbrxI0ttv3znDregPWCEdSSCSl+oy1AHLDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315594;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=l4E+1qtgsqtgWFeSJ8UCbO3DSP2lQ6wd+wjsNy4beX4=;
	b=fccdU6p/ahAhw3twKily3LwSsMGwtOhVnkJ26mhTiGMxQDQKop3E8oKPqLOn0b/BPsQi
	 z1D/vE/OvAcpFo3tEA1uIwg7Dy3U2U714kj8gCKo9b8gSRmeibxl6P244XFWm8Wrb5exa
	 EyOwngFFtDdInZwS6i8yIdV39ibYBKA6U8MMrhxRYXMEf0M6lhxWPt9QgY9kxi7O/Qi2L
	 sOwtzNLQihiV4QapgfaYXanEhKcg99VsEABSWlaEImZBjAKy6+aHvBUjzHc9uYNRNO0Vk
	 zPkMp04MpE+XK2mdo0er/OtPtFYeTlRiPkf/vzpgwS0YaTUqM71KuG8Q9SM84CpAnug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rbox.co;
	spf=pass smtp.mailfrom=rbox.co;
	dkim=pass header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=jSMBGsQA;
	arc=none smtp.remote-ip=185.226.149.37
Received: from mailtransmit04.runbox.com (mailtransmit04.runbox.com [185.226.149.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 380CD606A692;
	Thu,  3 Dec 2026 16:33:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 380CD606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rbox.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rbox.co
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=jSMBGsQA
Received: from mailtransmit03.runbox ([10.9.9.163] helo=aibo.runbox.com)
	by mailtransmit04.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <mhal@rbox.co>)
	id 1xZ9k3-00192L-Iu; Thu, 03 Dec 2026 17:33:07 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rbox.co;
	s=selector1; h=Cc:To:In-Reply-To:References:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From;
	bh=l4E+1qtgsqtgWFeSJ8UCbO3DSP2lQ6wd+wjsNy4beX4=; b=jSMBGsQAPfz36/jie+SAZ5ZQ/l
	KXPS7KvoWWeA0PCdJyKjlevM/raoCdjf8BlB3SLO5WkvPb+sI7hP0a+a7bE730kKSSOkgHWSOc6og
	aDVGyvJdGc70932EymEfmRgv2JXw6AR4XLNNl84BkTt90wT1GHnkdisDScKoJP84BQCS9KnrRxll4
	oPxYFrJC7B2ur04vkRj33v0ZJ4Hso3uaBQZ6lP+XJpwCsw5TS3KYb0JuokFRzI0nflR7dz9NE2ELM
	oR24gbsWZqFDzRO6qeu2FQNVBb1BItn/b2/lJPRVkvKEUioV4if0Clplk2YzgRwvEKptP2h6nPOpC
	LqlFlDYA==;
Received: from [10.9.9.73] (helo=submission02.runbox)
	by mailtransmit03.runbox with esmtp (Exim 4.86_2)
	(envelope-from <mhal@rbox.co>)
	id 1xZ9jx-0005SA-HI; Thu, 03 Dec 2026 17:33:01 +0100
Received: by submission02.runbox with esmtpsa  [Authenticated ID (604044)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xZ9jf-000rIn-OS;
	Thu, 03 Dec 2026 17:32:43 +0100
From: Michal Luczaj <mhal@rbox.co>
Date: Thu, 03 Dec 2026 17:32:19 +0100
Subject: [PATCH net-next RFC 3/5] vsock/virtio: constify vhost_transport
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
Message-Id: <20261203-vsock-constify-transports-v1-3-ed0c08ca9e0c@rbox.co>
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
 drivers/vhost/vsock.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/vhost/vsock.c b/drivers/vhost/vsock.c
index 03a3b833640d..edb57b03c9e2 100644
--- a/drivers/vhost/vsock.c
+++ b/drivers/vhost/vsock.c
@@ -441,7 +441,7 @@ vhost_transport_stream_allow(struct vsock_sock *vsk, u32 cid, u32 port)
 	return true;
 }
 
-static struct virtio_transport vhost_transport = {
+static const struct virtio_transport vhost_transport = {
 	.transport = {
 		.module                   = THIS_MODULE,
 

-- 
2.56.1

