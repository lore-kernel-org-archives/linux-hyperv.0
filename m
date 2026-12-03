Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.226.149.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315599;
	b=cljZuw4VFJ7ejXCKGrapLyWQ8AVvC66jOEIwxrRI9K/FFEpVD4tOnvxSqzFxA/nN4CF6
	 uN9Jm9ShOr/bcWcEYdKiGPg/p8Ii4NU1O69n4YTGofzgdbQMgJyM0HjHrUJcYjIrsy4V7
	 +JTv/qXnVqwDN5JfWVTQo1PwUurDdyiRNRPlMcEyHNXpFh2zofwewu/1g3a6mEi1Z+EkH
	 35T+LA5I7EEtMD/D9iNV+JfodyFnX0qJdldqmCr1jQ0m1F2zFo8d3YYBoYeuLXqOUHS97
	 FIopM6vvgbgY25liPIngkezyCZuyglx/toqyPjeVi5SopLDG3g4VqfvCm/oVwb1NIAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315599;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=R36hnTxpwWSF+ciW0JmcatW9T80YCpkJOTloqqH5EYQ=;
	b=23k8IT2Fv8+zSBIuGspcwOQSPzQQKLU9ygNwNxo4MnHEPS46fAK90Nk77db9+JYmDzzZ
	 fHiqV1Fwmm2HFjILsjfjf2L4Jd/TdLgQR6gSYDVMgJTRlgutjJ99lHWbis/FdpjZAMONq
	 ew4I90DKPq/PAkujfZgzvjiHJM8RJlU0a38AsOTcVlEBBxgLp0MfLI1+M2i0sK/RXWyRx
	 BTelluDOPMnib5ft6JZe3VIaRUPVCX2Kh3zGJbYYAiOcS7WPgSvpozQaC3qkNvA20nh1f
	 RAxur5SN4Y+2t1CeASKFlv0WbF31mFFg+OfDoxgN+3a82MvFjPDt8uKdH/iJUXBX13w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rbox.co;
	spf=pass smtp.mailfrom=rbox.co;
	dkim=pass header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b="MpWbqIM/";
	arc=none smtp.remote-ip=185.226.149.37
Received: from mailtransmit04.runbox.com (mailtransmit04.runbox.com [185.226.149.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1624606A330;
	Thu,  3 Dec 2026 16:33:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1624606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rbox.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rbox.co
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rbox.co header.i=@rbox.co header.a=rsa-sha256 header.s=selector1 header.b=MpWbqIM/
Received: from mailtransmit03.runbox ([10.9.9.163] helo=aibo.runbox.com)
	by mailtransmit04.runbox.com with esmtps  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
	(Exim 4.93)
	(envelope-from <mhal@rbox.co>)
	id 1xZ9k3-00192H-BE; Thu, 03 Dec 2026 17:33:07 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=rbox.co;
	s=selector1; h=Cc:To:In-Reply-To:References:Message-Id:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From;
	bh=R36hnTxpwWSF+ciW0JmcatW9T80YCpkJOTloqqH5EYQ=; b=MpWbqIM/BEdcRhwEncfnI0bum/
	jqlSFd/3ItMJ6VA3fCr/dKfM3KvLSiZ3MpZhQoerPK9+YH1/bhl6olIcZ9unx3bKOchzgDmGQmMpp
	jSY/LicCbsyjpuXniH9CiGus2AUPWShruaDPwet41Yx2u/GNxxzGmgBWvABPqed0Ti2G722dXY+wx
	ic5GLbF5wCq71GaiSg01xqITCbKzmncGSWB0xX34lu/dkc2hZsEBQ9l9v9O4OyOpI3m9JulO08LBb
	DGiPnL5sGOU1Ag1kAsijoe8rq4yFlsmFCfACyOmnUP2ukfmO1DTscbwvGn7gYzIefzkoe7ymbOH1G
	kfAmAmgg==;
Received: from [10.9.9.73] (helo=submission02.runbox)
	by mailtransmit03.runbox with esmtp (Exim 4.86_2)
	(envelope-from <mhal@rbox.co>)
	id 1xZ9jv-0005Rk-J9; Thu, 03 Dec 2026 17:32:59 +0100
Received: by submission02.runbox with esmtpsa  [Authenticated ID (604044)]  (TLS1.2:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.95)
	id 1xZ9ji-000rIn-6K;
	Thu, 03 Dec 2026 17:32:46 +0100
From: Michal Luczaj <mhal@rbox.co>
Date: Thu, 03 Dec 2026 17:32:21 +0100
Subject: [PATCH net-next RFC 5/5] vsock/hyperv: constify hvs_transport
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
Message-Id: <20261203-vsock-constify-transports-v1-5-ed0c08ca9e0c@rbox.co>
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

No functional change intended, compile tested only.

Signed-off-by: Michal Luczaj <mhal@rbox.co>
---
 net/vmw_vsock/hyperv_transport.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/vmw_vsock/hyperv_transport.c b/net/vmw_vsock/hyperv_transport.c
index 551eabe69014..274b707e0da3 100644
--- a/net/vmw_vsock/hyperv_transport.c
+++ b/net/vmw_vsock/hyperv_transport.c
@@ -862,7 +862,7 @@ int hvs_notify_set_rcvlowat(struct vsock_sock *vsk, int val)
 	return -EOPNOTSUPP;
 }
 
-static struct vsock_transport hvs_transport = {
+static const struct vsock_transport hvs_transport = {
 	.module                   = THIS_MODULE,
 
 	.get_local_cid            = hvs_get_local_cid,

-- 
2.56.1

