Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797917254;
	b=Jm7lpQDZiuO1cdGbODXhP6HNyyQZYFpj4jLuprocqdTz4TXe2PriQQHj8Q6XF4yEhG6L
	 irtFjmbLeNGsfBzh0BTALyi178xV1PKI/QBzGv9g7vn1rqXYfKMo9/P3OCeQStJeZ2sDN
	 Nrxn0Yht0LDeWxtkYejElO91uDJfvrBD+fFlEiaAvLmFovGXaOrPwmkIpKZb30AkDMMdt
	 2EE8HcMqZmTTHjQO8vdy9xD+9tpcvB5JuOgASPf5lZTVYpvkMaUXdM9YpaBz0pUh7qzE9
	 xla5YckxGcHJetb61WXiI7A4X85cxu5yDzGuLEWicibxoSb+unRH6uckSFdluQuEHLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797917254;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=3LIBcAzvM6gGAmnbuJwYrwj/z19DmWo7vORwFw1QC7E=;
	b=sLzWiwrs4p5To3DXLqJhdTCUVepxS+QJ9jum778MCQhjA6ORG//SpqGfIxhbzYXfAk/G
	 B7uERZp/IeIOi2MzhvFC5bCvYYN2qfW3RCGnq8ITwvXG5AlmyBN0KEvlWkfAQkcR6Xhv4
	 wm7DC5j5/ziQ65requljzzRqjCLP6jGNy7yEJItwqx/ap3at7aPdf6iUYlnaBLY9tl3Y9
	 Wj7fQtfh/Z3U3z7sFcGfBtl+hzjw36+BTJJ0jvGdUgIhyh0tHCINk3Iwf1yqF2grd9qXv
	 872m1FXbAra9/yxA77mC7kxf9XxK72jSyNZWfnAysyL0Lre7nJzsAUnBh2cJZPrYKcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b="S+7V4bA/";
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 85530606A31A;
	Tue, 22 Dec 2026 05:27:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85530606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=S+7V4bA/
Received: by linux.microsoft.com (Postfix, from userid 1173)
	id 0314A20B7166; Mon, 21 Dec 2026 21:27:33 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 0314A20B7166
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797917254;
	bh=3LIBcAzvM6gGAmnbuJwYrwj/z19DmWo7vORwFw1QC7E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=S+7V4bA/NYyGWT+6X74QW6gWA9nnoFZJ3m95lle7nIi0LCZBY3oSOIn6nlEW90gcL
	 ftFIbyOPgLBBzLVtL9m+LOnrLdXLiOVBw4rb/ozacn3uLBCtgDC1J4fWcW2SEzR9Kv
	 1NOj7P5SgG5vgMapoFUvIydWQXuRVVe/5onYmY/w=
Date: Mon, 21 Dec 2026 21:27:33 -0800
From: Erni Sri Satya Vennela <ernis@linux.microsoft.com>
To: Fan Wu <fanwu01@zju.edu.cn>
Cc: netdev@vger.kernel.org, kys@microsoft.com, haiyangz@microsoft.com,
	wei.liu@kernel.org, decui@microsoft.com, longli@microsoft.com,
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
	kuba@kernel.org, pabeni@redhat.com, linux-hyperv@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org,
	Song Li <songl@zju.edu.cn>
Subject: Re: [PATCH net v5] net: mana: fix reset work race with device removal
Message-ID: <ayoKRTQfejKzRunB@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
References: <20260927105243.592348-1-fanwu01@zju.edu.cn>
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20260927105243.592348-1-fanwu01@zju.edu.cn>

On Sun, Sep 27, 2026 at 10:52:43AM +0000, Fan Wu wrote:
> The reset service work is queued on the system workqueue and can
> outlive mana_gd_remove(), which frees the GDMA context. It may then
> dereference gc through the stale service work.
> 
We hit this race in testing on Azure MANA Direct VMs. An HWC timeout
queued the reset work, and while mana_serv_reset() was in its
suspend/resume window the host ejected the VF. Both paths tore down the
HWC, and the eject path crashed:

  BUG: kernel NULL pointer dereference, address: 000000000000002c
  RIP: mana_gd_destroy_queue+0x58
  Call Trace:
   mana_hwc_destroy_cq
   mana_hwc_destroy_channel
   mana_gd_cleanup_device
   mana_gd_remove
   pci_device_remove
   ...
   hv_eject_device_work

So this is reachable in practice, not only by static analysis.

Do you plan to send a v6?

Thanks,
Vennela
 
