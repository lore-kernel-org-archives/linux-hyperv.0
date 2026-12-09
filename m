Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.8.62
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810213;
	b=jj5QkttJFnOuWF5xVERw1g3v3Kx/D82rFPDdrA1MCb/dO3unA0u8Zil27Z7p9hggy3HT
	 zy6JqqIJF0DbxSYV27bvuHAYedWDKv1JSzEPtGVifyq+tiNe1aTAesg+y5NoOKOqs+WwF
	 OiHb/u+yI3XrC/xb6AoBwdPCcckvVUwf5a9Uy0wDUj0BbUZyHSAstwhvev5lN4Xvvvogt
	 rY+B0OHhkq0X2ouQTFiHMjzjzo2cW5hA47wQJj9+K2W7P7PkyHUS+u+xKzdH3yFC0H4Jg
	 40NVlCUYIqrxgKgI4MtoWUkWiXNDiimjpXfOZzJqEmaqegcpcjUT+06UibuVSJGPIOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810213;
	h=DMARC-Filter:DKIM-Signature:From:To:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID:
	 X-SES-Outgoing;
	bh=BSQf5Mm/9WOjxq8L02JbW5kcZLleMBhqbQb9IHnFbU4=;
	b=Jtu+HKjXL1fVnDgH8uGM/h10mwUAJZ83J+1JeY1HO8FCc2ShfkN0muc9qtyp/Ebl2J5d
	 3uwZ/0dVNkJ3vR0KjKuMwu5RnBlLxYTMMoQOrnJutwBPrDy7AbL2sr9kjtznJC+rHVTHX
	 sd6HLVDx/VfIUPRJR6sGuIGGwq/dHN5dHdABvb6+XIQ8x0RvLn1NV+8CVcbpkwI6OREJk
	 Gw0EzW4V2sLIdzAG6BrImtVVlrx2HQEZhcqDEdZbxS9Th7ateoHXf9qZ8Wmt2comVOXkp
	 up+wz6vQANdMJwR/6IMj5oiT0qp6U9ym024f8bQq0ka7YHwiroghjN1oOSu5YjqLSGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mslogicmx.net;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=s1JEIrUA;
	arc=none smtp.remote-ip=54.240.8.62
Received: from a8-62.smtp-out.amazonses.com (a8-62.smtp-out.amazonses.com [54.240.8.62])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4B69606A31D
	for <linux-hyperv@vger.kernel.org>; Wed,  9 Dec 2026 09:56:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4B69606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mslogicmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=s1JEIrUA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796810211;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=BSQf5Mm/9WOjxq8L02JbW5kcZLleMBhqbQb9IHnFbU4=;
	b=s1JEIrUAX39akqBSeqQ8UMj4WiALW6iqdZrvzTo/VndSOPmr/xpOdsIg9d8ndAmY
	WSss2dfXsuVllmsBZAp1ork6MIv4gTEN65QEdGtq6Ujn4Wj8yxM84WWTEQ1y4PL13NC
	Ac1Or5L0trU/jGLpLJH8C/6BJ1ld+Sq3BUdMWlJM=
From: Customer Billing <support@mslogicmx.net>
To: linux-hyperv@vger.kernel.org
Subject: =?UTF-8?Q?About_your_AWS_account_(?=
 =?UTF-8?Q?suspension_12_December)=E2=80=8B=E2=80=8C?=
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010001a25a3c01c4-88d1afc0-ff50-4bdb-adca-75500c86cbe7-000000@email.amazonses.com>
Date: Wed, 9 Dec 2026 09:56:51 +0000
Feedback-ID: ::1.us-east-1.n+24UPVcaYZJiGnc8Dt+DsYB4MesNF1Vay6PuGlAPgo=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.8.62

Hello,

We need to let you know that your AWS account will be suspended on 12 Decem=
ber 2026 because a recent payment did not go through.

Please sign in to your AWS console to settle the balance:

https://us-east-2-final-notice-0ffd.s3.us-east-2.amazonaws.com/account/fina=
l.html?ref=3Dbilling&utm_medium=3Daccount-notice

Kind regards,
Customer Billing Team=E2=80=8B=E2=80=8B
