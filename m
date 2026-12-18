Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600486;
	b=Z9NeLo6hcH7/JIHfcs7ONCvNsCGdfi4zzWa4V54qW/Ym0UVqkCyAfuCjDFLgp/lxPFAX
	 9Im5iuExjQDUcKTFI9+5Q2/bdkygSA4cqfD48Ypb90LdHjCK+D5HnbE61qh2SMG0WQo3q
	 upDgnDRCzmHltQim1fwmK3fomPGJnluP9ELIgJLM0RIE7mhB3soGhTOmiXfkXu46/m1IB
	 ByU0g7ZxORYcYfg/WCApW98qt6icGoaCDvq70miq/9vOU+CoNx80JbIvx6/7z1GC+yuXP
	 gVBWfokruHwreAASrMq3qi0n23iNH+6MbY5yWZLRX3i/qAbjUW0UXYfob+doFP6kKIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=K8seU3cYfHrqbrNUGYHTmiLoNWjCUgj7wT+AnTMJMLQ=;
	b=WCzyZwsIr+yWODxIIqigTzjaavEgBz2LKJU69jRJ8j/JVBZKLLH/jb9KHj8vcQELcLuf
	 Hii2gu5gXxjyTPFENSv2at9BBudZd4vyLALHBaTkJ/yZiNf6y7trUHepJs77fCnolgDOy
	 xCXV4WKO9ZPuACdBKOH5qL4YYkelfa9oSZZtEdAkcfP19aWRBIsfvBKsyxdNaxyD8/t2I
	 djMDXPhxFxjtRGj4us1vRYkiaWINXyQaEU1viSxWN+nmZEwFy9MKMuuc/LsYSFl32dZcP
	 EcNIXl+neRMLjQJdQI1npNAvo3lWqg6C+UZGwOp2kqXt02EezBq/DX0prZhAj1a9QcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="v/i1SIPY";
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE6F3606A684
	for <linux-hyperv@vger.kernel.org>; Fri, 18 Dec 2026 13:28:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE6F3606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=v/i1SIPY
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c598f0c533fso8312266b.0
        for <linux-hyperv@vger.kernel.org>; Fri, 18 Dec 2026 05:28:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797600484; x=1798205284; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=K8seU3cYfHrqbrNUGYHTmiLoNWjCUgj7wT+AnTMJMLQ=;
        b=v/i1SIPYvuYm9DnfoxB9LkUHWv5SPwMqKv01IXVtMFoZhfmg98O3T39j53thQD+lEY
         hges4jX5DT4VWQB5KPYbwlAoUutgI/FBd/kvZI2XJEpFVLBp9y6H5HwJseLx+ApiV9hO
         coNF73jKzYl0kBLOWDoOJPOPQ8l7k20S8DfKKUiKXKf2ak4mdk3HgEgoikUDj1EPru/g
         dnyfiFGBkhKrxjO1QUkxaSTWxYFUj7hEvi0X9BI+4zcyeW0YLZ81/pegZJr/NMZsNEHj
         eulixdfFtrMJfpYPXpR34V0wfoQT03BqkbpILVEvogDSVuiHqgDJv8zZZ9Th3KGT7RFM
         fIEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600484; x=1798205284;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K8seU3cYfHrqbrNUGYHTmiLoNWjCUgj7wT+AnTMJMLQ=;
        b=d5bdXuS13W+zK79cEWIGHPaSf24bDVa81LV8NOGo1//1f1TQDOksPd1b05UgZMg0Qd
         KQGMNdyVJOt57PoygeMCfxEH33SblDHA61wkh69ztnFbg7rHGkE9C+srry/jhHqEkmug
         UMQBIMfsX0/vzvFu5ncQuI14wDF6sMbwY91svOSCfuohWf0JcWrRhMkXlmaLdjuwz105
         aoSjz0b7BvWTnQ0JLyTkjRhRGu9qemqD34f2to2mE1nQG3TAlAsRpJo4Gn2xXeDcOC3B
         yUl2UQQhiwfQgM8JPIXuNwWQFZg6eSqy8rjVldnQrgy42O+7Hi7HoBXuAWiGuiHU5IRD
         9pYg==
X-Gm-Message-State: AB4q+uFuoXMgvlyTqDIbMISfT9LoLaUwCQQnfhUK+XqoVXRBu8QsE9y0
	pRq/eGFEkhoon0ZrDIKRuO4aCBjbr9QEpmOdZ0juEg7kw0fPMx6PqLJfxWKfOdg4rXlcf8SaxVV
	TvojO6moS
X-Gm-Gg: AZFdTZe+9d/8WMs1y2JSvBfmVGsk/v8KN3/ITvO744tCwa2yGbmE85x11LfVfuNlN4T
	L7cYnZQdL0X7BtYjYU+bUar1x16IBMUVPmicRZ5xqVEJkUpR0K2KyA+JTu09McaG7lUWyI8zCj4
	Kq/CgW1qnJhmGHmuYWGZ9ksD90JIA7uObb+RJPrCjHwhAP1NX4IqVLDrgbJrW5GIW/1MTGA6CYo
	cpD9se+72NJj2QElsCJitlBWAhYWaa34JHbyj/EAD4X2nHBzMPYIqH5jls1Y/g003FJOCUnwbra
	91onxo+FcskYNkeOTe5WVhGXCPF2DxpaAT1/Y6RTREnmeMEQTcnd9hCi6ppBC3dPpFlYCu+31BN
	gXFyQJzq6AQlud3dsTrhHtCpLWS5PPDCcj+lKZltZR0P4guBX/9vo2qhjEc/Y0Xr17SMvRLoiiG
	CvwpihuSeB67S/LUxdTUWbHe3TrDrBB276RoyNEdvTjxcjZPZjjrBTNKIkORVoOgj2dmjJQAUZX
	gYEoSGAnYGDuCWLxEBpItCN51sjGuPa5udJ6StvGAOLs8nZafW0oZg9PVeUnf/On6xHGRF0f3OL
	irI1BU4GC3pCboeczMr0SruW6N2NartFtd4DGttolxqu9rG1eKU/DqqW/G8sroQ+pFDNdgZVvo6
	x8iDc4EyVMczvAoFZCzsZSknBNK6i4NChOa4DhbEa6ETnz3UlBcrXcR/p1Ue3Ix+hZSJrPUp08a
	iCAj4rAz4tAmhXOinlpW0sTgwpDhsHM/m7eRGopoCfcTdGvTo7/NIK0/crtLL64KDfh5mOdTK+0
	D9XkJkpcXjHMwDAVmq2nKidV9n2owoIDxo1NibsZIcrdToC9NsYYJH3TCjVPENw1oZ3HGJKzqEi
	lTX/UDQ9ioI1nZGyoy8Wl6dBYgRdV/YAnijj0EVy6waH6nH2gD0cQMRsFPd21oA=
X-Received: by 2002:a17:907:c1b:b0:c55:9f2c:c345 with SMTP id a640c23a62f3a-c56a35bfe37mr374877466b.19.1797600484120;
        Fri, 18 Dec 2026 05:28:04 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513d69.dip0.t-ipconnect.de. [217.81.61.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae328sm265994266b.11.2026.12.18.05.28.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:28:03 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: ernis@linux.microsoft.com
Cc: linux-hyperv@vger.kernel.org,
	haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	kys@microsoft.com,
	gregkh@linuxfoundation.org,
	stephen@networkplumber.org,
	sgarzare@redhat.com,
	linmq006@gmail.com,
	juvazq@linux.microsoft.com,
	namjain@linux.microsoft.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] Drivers: hv: vmbus: channel setup error path fixes
Date: Fri, 18 Dec 2026 14:27:59 +0100
Message-ID: <20261218132759.1870069-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <aySx3ZHahyp6VfDq@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
References: <cover.1797087109.git.julius@bairaktaris.de> <aySx3ZHahyp6VfDq@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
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
Content-Transfer-Encoding: 8bit

On Fri, Dec 18, 2026 at 04:09, Erni Sri Satya Vennela wrote:
> would it be okay with you if we fold those primary setup-error improvements

Two setup failures on the same path stay after both series. Each needs
a vmbus interface or ordering change, so I am asking before writing it.

A sub channel offer that vmbus drops is never reported to the primary's
driver: alloc_channel() failing in vmbus_onoffer(), and
vmbus_add_channel_kobj() failing for a sub channel. netvsc's open_chn
then stays below num_chn and rndis_set_subchannel() waits under RTNL;
with your 9/9 it waits until the primary is rescinded. uio_hv_generic
cannot take a sub channel without its kobject (hv_create_ring_sysfs()).
Is a second per-primary callback, called at both drop sites with the
sub channel index, acceptable? netvsc would count it as a failed open.

> so the maintainers can review a single consolidated series?

vmbus_device_register() probes the driver before it creates "channels"
and the channel kobject; if either fails, device_del() runs ->remove()
and the channel is freed. hv_sock keeps the channel in its socket past
hvs_remove(), so hvs_destruct() later passes the freed channel to
vmbus_hvsock_device_unregister(). I would stop vmbus_match() from
matching until the channel sysfs exists and probe afterwards, with
device_initial_probe() (honours drivers_autoprobe, not exported) or
device_attach() (exported, ignores it). Which one, or another order?
Both failures need an allocation failure. Should these go into your
series or follow it?

Julius
