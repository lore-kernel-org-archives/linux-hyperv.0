Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452350;
	b=TzPSGqo0w+TmydHNAkcTGlLAoydcp0uwWve+D4Ra3tLwPGz1ybz4pUb12TSQm2vwawd4
	 +IKG9q7wK9b2EVZlMVrMx/EKSwxmuML2X08yzeAl3rHQMQmtNLR5I3egnanvK3ellFqZe
	 xHCme2claLwirKPglNdJfUFzTwyqC37/ns+39n4Pk3XivCVeWSgLFKdqv0ssaucD6MUvy
	 pZkas9BXo9iNVl2lVmULP3D1F3ayZNDzt/6z072KzKSFRA662m4dJR3lVQ7kqOPiofgmv
	 TWc+78mmZmDOCEJme7WixJp6UcBcmvBQQI38iFquNA6pHLB1YirTYUpbf7TgAFH+VAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452350;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=NX/2URPB61JtzOAK83ILTxD1DRg3yP5tjzBHAvv6Oqc=;
	b=nCMFYuilkDybCc3H1dK9R8J4x0r1l+We4fxKLyt6Kiadft5EIZKJCmC7teoKyGMr0+vk
	 FYavnEjwMybiRwwk9SdIEzFfiHQpMbEILkxJ4Xwx8+NXAny8n91PkZclRDp42LWgFFgip
	 30iUJcg09rGt/nGzQ+O1BtNws2GXaeRlo8qL/WGrDxkYTVlZal+WAqnVSgHX0YB4RhQsC
	 S8IsAAWhpcKbcTbBspEt/2gbn4iB95/VMqLxwrBi3l6hIIs9DprMoktIFhif6EIFU0zgC
	 65Vm7xbzT+8KnNQCIUfqtA+QitUfUrs3rPJ8cVVsfTovSSgj0IgGX+w0g/gek9chJOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=oHodhT7+;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=fmi3d81l;
	arc=none smtp.remote-ip=202.12.124.143
Received: from flow-b8-smtp.messagingengine.com (flow-b8-smtp.messagingengine.com [202.12.124.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6606606A68B
	for <linux-hyperv@vger.kernel.org>; Wed, 16 Dec 2026 20:18:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6606606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=oHodhT7+;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=fmi3d81l
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id C952A130065E
	for <linux-hyperv@vger.kernel.org>; Wed, 16 Dec 2026 15:18:58 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Wed, 16 Dec 2026 15:18:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1797452338; x=1797455938; bh=NX
	/2URPB61JtzOAK83ILTxD1DRg3yP5tjzBHAvv6Oqc=; b=oHodhT7+b3AXzZyni6
	9Bjc+7q3qdHDlPlzGD/0Mg2xd6Cf07OJqBrpq6wF6AMynw3NHUdMVDHCG9icjZU2
	l1ixTXX0mzROZdpJLAJoTRO+5ZY01ZQI9QKIzssJZhYemeEH1ouxn0ZBNqLSeyPv
	bVnNU6PUcylAK8fbI9Ojd/5J8RBjNY0fCgBmaDuaybFaUsK+pkckqt0H5K4LbNYn
	DuLD+tR2Zmuirc/V/J/kX2IIV4Hn6mJ3hptaqDTwKlWtpRGdtPdzoaVsiIaLMDxJ
	/fI5RnOEK/b/hOtnN3ttUivmTWgV4bhOChmgL/nEVmRrhyqi1WyhCrxPqFvAbwX8
	q5pg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797452338; x=1797455938; bh=NX/2URPB61JtzOAK83ILTxD1DRg3
	yP5tjzBHAvv6Oqc=; b=fmi3d81lSqsBqvr49Ux6Ukr5354Py1qrPE5e6IKgYE7J
	wn+Nd0HAb5tz/SS7sdqYA5b8Tm/IHx9ycAb7Mqz76QqoOAvBX8VEp7prQa87yeox
	A4dvRcod/LPR+0T7DKsUC9NebVgIEzEdvRip80q1dwAiG2nu5HJxaMav4cxq/VjJ
	9wBhcjGYWjpwur1eu94codj67a10fRLCuZ4m375m1KSGMBQIRWfG6o8QxYxLsR6E
	HYfhW/seLCraphaEF4HT+4UbeyPw+DHrYKhYAGt1RraP5HTUbshnBFuoE9Jye7Yf
	UwUCZHtzH5FjNhYTwVWHoNrd6BVwJrZWanMMKGgyxw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797452338; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWh5cGVydkB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:SChdf8ZUacsDm1Tr7g2fyK/N4ncLOPJsuGCBBXGebpS0qVn
	utQyqoQQvLbvgcUhJMolULaAJ/ABTgBbJGUfllc993rgpO6CxYz/wAHRftDxDUVB
	a3mfU+4GBQqY7TNMNhw888Q/Rbsz/3nkcIXbti7I4NwvUr9/6nE7RdLpT199Lu3q
	0XcF8kkGbc+T8LnwLCzN52ZXblrMDzex+1ifVNuKEZF8efgOTRvIzE2jq5ymwgoa
	FzjxauFey5zTvdZkdgQDUcUNz2GvVlcFmlJFNEzE9CPD8ztev07iRXmenT0tI4gX
	kqg9FGRvDdUNSim3IKAtxk+j02fUuof9lQCV98w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:J+IXkr1CcLKq8v7psJ3QQuYBKbsC+ewHYb5xFdUXXEg=:v92TTFqgTtkIzdaPMhDR4/0E2Ii5RVbezmR4UK6xhm8=;
X-ME-Sender: <xms:MfIiaxvwH7tyaW5xWcBHT8811ezffYafkVJ8Js2jqANxwqBUXD6wAQ>
    <xme:MfIia1RRxPyqpJWOLHRfuC5t_bWvHfGYDY9djFVmT-y57_Hy57Sz0pbx_BBx35C5D
    J4GyUAHr6BTLyr_dEV_lq-VBA94uuKR9CH0MedXsSEy6VQx7rqzPPk>
X-ME-Proxy-Cause: dmFkZTGUNjEhEX67Nd2+lAnlBkUcSbjbTh6clYKx1XcSqTGuSS738oK2n174DKAY/Ke3Su
    KDltJB/epDzzZsQgFuBGYJb2OLomH9e/JLAsXqzGDAD1lc5etjP2whL9OJA0LfXhrA8y5E
    G4Xr1AAEnPEx55bdylJFum9yCxrvWtYykZc0N6vmsgrcN61mH5zQudWJKYA08ei3c3Sjcz
    OUh3HIXmrlczS5swklyZzdhPiDw31ozIt6STyyiwNBNcyYbK68BDlOHqUUk5j1MyXhLg2E
    3ZcGuNUrSix7QzwNnt5Hvqii5AA+l6nXwpeCm3iW/ffmH38SZxbm6+MC/tp9kY31zwe/DM
    nEJ0RsE0q3gAD4f2/MVVDuD8KomO+TQ/EK9DbskAk9KblNmrWzNKNF1VqTRImdtE5vbqm6
    O/yKQVwc1akbjK8PuuhFw041gPFO8mcVA5/CK4FYAwFRTYnGrpVLdac9YDZwmLuPyXLA8D
    7/+9ZWxdLZtUQKPth7Fqhc2vJcy9r9e/yh29IaMeZO5aq+8zEurSfkhsY7qSWwy5vcuOen
    BScRX7Ce/l0b+VE2xBaE4KU+1J2Mz3kRX2MhN2wvm1FMlVXZhYeCUuuCtOjjBK6z6Dg/sT
    26zvxDhw7JcA9z3brtS1DzXmksiCghY6Ve+lyh6+Ynoo9brsp2y4tI1gFsmw
X-ME-Proxy: <xmx:MfIia1O9fcTeqEjBg_4we_I2xzMMqoJR7fLtKo0SOiyu4owsCyak7Q>
    <xmx:MfIiay5NVrPUEz_LDarqKA6B1NQ1lDfBMo2Zm2ufOX2CQQxMY4HFeA>
    <xmx:MfIiazSnhv0lmc-bKvkv1_-6NYBAuTHO2lqwV_UslguB39OeaaWkMA>
    <xmx:MfIia3DtSye99g4sIAuDCu2OFbcQdQZt0winAs_RLnbdC0Pd2YkVFA>
    <xmx:MvIia8eA2-6IsKWhA91_YaSsqI4eSKbOjy0t4DVUACw92AP3lGgyw3SO>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id D31F4B6006E; Wed, 16 Dec 2026 15:18:57 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AkfZJQjw_VWF
Date: Wed, 16 Dec 2026 15:18:37 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Wei Liu" <wei.liu@kernel.org>, "Dexuan Cui" <decui@microsoft.com>,
 "Haiyang Zhang" <haiyangz@microsoft.com>
Cc: "Alexander Mikhalitsyn" <alex@amutable.com>, linux-hyperv@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <20261215-b4-mshv-vtl-uid-v1-1-ef0046e0f8aa@bacik.io>
Subject: [PATCH] mshv_vtl: don't print the raw value of a kuid_t
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

mshv_vtl_low_open() prints the raw value of a kuid_t, which only happens
to be the uid in the initial user namespace.

Use from_kuid() instead.  No functional change.

Signed-off-by: Josef Bacik <josef@bacik.io>
---
 drivers/hv/mshv_vtl_main.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/hv/mshv_vtl_main.c b/drivers/hv/mshv_vtl_main.c
index 2d4fe24cecbff..c64899cea28d1 100644
--- a/drivers/hv/mshv_vtl_main.c
+++ b/drivers/hv/mshv_vtl_main.c
@@ -1257,7 +1257,7 @@ static struct miscdevice mshv_vtl_hvcall_dev = {
 static int mshv_vtl_low_open(struct inode *inodep, struct file *filp)
 {
 	pid_t pid = task_pid_vnr(current);
-	uid_t uid = current_uid().val;
+	uid_t uid = from_kuid(&init_user_ns, current_uid());
 	int ret = 0;
 
 	pr_debug("%s: Opening VTL low, task group %d, uid %d\n", __func__, pid, uid);
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261215-b4-mshv-vtl-uid-a993908b8bed
