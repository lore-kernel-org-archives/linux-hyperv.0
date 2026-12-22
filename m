Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797971204;
	b=ir2JAMLcBE6hE8T3buxow3szb60/O7VLky/jH9jrOBUAaiVkKbwqvOrPtIJlBzBAvlg8
	 dzLCfsWtsb7oKXVaA5TePagxa6tEpktzagCY90ZjmIEHiy30S3+xFUKHOU4Xl3HhzkbrX
	 0dTRng8dXhb6ZDgd/oE3xqs2JiHB8ZpVwp/xDcvRrITjDPZyD7KD3+fXw02f5OReHDX45
	 wSjkkjFopdQNm95UVhR4bkzKERDYjjrEsn+K1itj660RbxfsHzNeAyFeBhGFK6H4h9iMD
	 YaQ6cVjtnu3vaX8GC0po+RRnPCoMG0F36rjNHoTUC/xZdVMxA5q7AlmCu35CrmMHfFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=KN8KdUCHcnsWNhZjM5yfoYWWadjXXv++ZqpfCJ6+DeE=;
	b=pYnggv1CuycuX9gjh6XGsfIXVoNK8hq/KIM+Jl+qJpGyK/OW4QrrjLRdcWhfl8vMKpp+
	 hUDH5II687jbIBUT3Jer+UWwXleauRgP4j1AeLPhsC9hnzKxngRKxTkO39ObzvniV/0z1
	 xDNK7OyfyFxI7gI3URge/3cBcE/9YYZLlVg0rp2gtPzyhksiCcWQasvTEwjPZx3VIRg7e
	 hTyRRguFeORFFk9FLU3jc81etXId6gXIYoEXGYhiz7QaBhz01D2sc4iABv0KrumIg7N1f
	 P4E1cReUo4RkVu48SXGfeVgHeeV+hkPMDihdUYa9pVUi0523qVXkYLDlFiy9OsQqQRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="eGup6/U3";
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08A53606A334
	for <linux-hyperv@vger.kernel.org>; Tue, 22 Dec 2026 20:26:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08A53606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=eGup6/U3
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c55abbe80d3so184700466b.3
        for <linux-hyperv@vger.kernel.org>; Tue, 22 Dec 2026 12:26:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797971202; x=1798576002; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KN8KdUCHcnsWNhZjM5yfoYWWadjXXv++ZqpfCJ6+DeE=;
        b=eGup6/U3hA3FRoY9oaSTy8AQG8Uq2ASHnfvo9azNtTrouU3oFHpBF1hnovTSrxwsqH
         3/m0W8Fi/sQsPcPbE2zmOUtFcBVBQbP+4jkHdJFUWmTYvcXWywKuhUTyBqqST2wzLmOs
         AeDuo4ZDjXZrS+V0SlMnFVXyNzwz/WpKW1JyhX3E6sWzTZcG6+yZSsagTdabjRgJoxc+
         wUbOgm+QmuEln2xZB9haOuWNaQyxWaUnf2lMhcCZgSp9ww3XShbDfCBY70y1Uto2IUUr
         9lOlqod6umgZ33taDfNOGNPst7TjJUklh8er4lzFqA1B2z7zwUQFgDptliOkknRQ+S+m
         aruQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797971202; x=1798576002;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KN8KdUCHcnsWNhZjM5yfoYWWadjXXv++ZqpfCJ6+DeE=;
        b=hIpnHpP3avlO9Py8z/xBIxPb+Ac5x3h4XPGbHeWU5/WUrVuQk3HEEBwhSTDrBSnTry
         ooBMYLNkr2HfndV9p8fYy2Z0NeiVMKXIA7WejaDuInKREb1tguic8PllvG90mJqRUlY8
         cpIKBYk9HI1dUoR3R/+6Q6Sfil47517026X/+lxuWhA7Ub8d3/uK+qvhaxqHCqXBSyLg
         QXL/FC7SQcEhqTvUjVvjbK7ZlwUWa2CXQUPcTtGXhbDw6Z7u7nh4czp5HEKw8SRYQGZv
         zxr/UOa6+SBQls0kR/56VC8m8q8RGNbfVIvg4BsR4i4aInJEx5ZF1yA2f5JQLdODO3Uo
         A8VQ==
X-Gm-Message-State: AB4q+uHmu2o3aHCKLZfahDvul8htLU0YzeYCa6Evhs2WBxIzHxQ9pqKb
	bP3JpPefoZPJx8XeLcIsNZc7/8kUTrPPNQiBy+sTMm4DACvT3q27zNTFF5zq75O8eQ==
X-Gm-Gg: AZFdTZdPDHjFiPFm9goGAq8H6y8sxGSmegOfoR9ydi+JHhcgpQrhCnXvD5TWUB7J259
	qWoqHJNEcaTAc6AJ9kGWg9WC8kJztTqidm28HPi/XK8Ms2BM6CwQeZATcHMMIPUbHyZWnVryUi7
	w34Vw+5nBQrkexbwPNW5j0LH9Muxy2GhclmQskU/lK/CeQ97lU1i9BuzQWhzSbNhm25B+4P7cJM
	xnd8PzRO1el2BBQYQ74MSMccp2G1oPW8PmbbbDdWidk7BrSJc4icm3CgLgNJI12JonwlHtO1D93
	QW7mrNeYrsEG8xWW+5r6aStBiXjZCTqlUVqv4fXzfV2rxzXTstRDay2w0Q88dwxSEItmihBtvYR
	4kFG+xkafNO5RMa4oD8V0nEhDJhQ0Z8bjrIrkpUb77Jjg+XmVDu45ag8OImuw0LVZVnO9wC4aFc
	nN+Cr90VkeG1KC5fg3i689WkvlnHtU5Qz5mIfgiIFEYyqrZmcyWFFvfy/Ej648n0ClPOLG4uc2M
	eukZhSKhopSHTDSh8mMwUps1imwn0q0NGRHhksvImusd8oDZqot0hXL06Hef4sKoZVqMCujhlXJ
	AW34dbE5B03a9rSeQzMQXNkPb1eXzfUFO+eX0rw/SLvsR9QbzkHcbBXwZBrqB1jUhrb/wHYBPg5
	yurbAGhkW7aLINaEJ6xjxnDugVtOoebrMO7FYHj1/k49raNXIZBNut0nYVVnAgOwGlQp/of6tWu
	mzUepCuIcPi9LBrp7Y+qNVIP3d6FW0CrAD90dDSCwqzvQqUrpTahwJKKauC83F3jUEB3J2MXSm5
	1Bq2VlatTEnHpVQLXRIEviHqe0pzuA2ikpcFpCVYTZRciB8bZGhBfb8+YnTWytf9FMwQgzqdrfu
	ZuWlnXgMTkkc+f+w4NmnUkE8mtwyj6EY
X-Received: by 2002:a17:907:96aa:b0:c55:8c17:377c with SMTP id a640c23a62f3a-c59ea5fea03mr248161466b.4.1797971202300;
        Tue, 22 Dec 2026 12:26:42 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f2c9dsm266852466b.32.2026.12.22.12.26.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:26:41 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: ernis@linux.microsoft.com
Cc: linux-hyperv@vger.kernel.org,
	netdev@vger.kernel.org,
	haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	juvazq@linux.microsoft.com,
	linmq006@gmail.com,
	gregkh@linuxfoundation.org,
	kys@microsoft.com,
	stephen@networkplumber.org,
	mikelley@microsoft.com,
	shradhagupta@linux.microsoft.com,
	parri.andrea@gmail.com
Subject: Re: [PATCH v2 6/9] net: hv_netvsc: give up sub channel setup when no sub channel opened
Date: Tue, 22 Dec 2026 21:26:39 +0100
Message-ID: <20261222202639.2283650-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222125904.95118-7-ernis@linux.microsoft.com>
References: <20261222125904.95118-1-ernis@linux.microsoft.com> <20261222125904.95118-7-ernis@linux.microsoft.com>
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
Content-Transfer-Encoding: 8bit

On Tue, 22 Dec 2026 04:58:57 -0800, Erni Sri Satya Vennela wrote:
> Count successful OPENs separately and return -ENODEV before programming
> RSS if the host granted subchannels but none opened.

When some sub channels open and others fail, rndis_set_subchannel()
still returns 0 with num_chn counting the failed ones, whose NAPI
netvsc_sc_open() has disabled. The next MTU, channel or ring change,
suspend or link down then hangs in netvsc_wait_until_empty() with RTNL
held: napi_disable() leaves NAPI_STATE_SCHED set, and napi_synchronize()
waits for it to clear. WSL 2 users hit this, the trace is in
https://lore.kernel.org/all/20261219201701.1672758-4-julius@bairaktaris.de/

With napi_enabled from your 5/9, netvsc_wait_until_empty() can skip those
channels:

	-	if (!chn)
	+	if (!chn || !nvdev->chan_table[i].napi_enabled)
			continue;

That also covers a link down between probe and subchan_work, when the
sub channel NAPIs are added but not enabled yet.

Julius
