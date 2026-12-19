Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797711782;
	b=QHPGeYDSjirhtR3FXM7Ha/lLsjjTPSbmT74BRzQxpm7DfNXabH06yN3dXvmMt5ynEQyB
	 Sanlf2KyGQ6FbZVk+A6NkhxqTAigc7YMPjdBVb0/uhqCiJVBlz6OxESAUf1GigWf/ywCi
	 mxXlSW960eFu0uND+lNeqq9WboLZ0Qt/fJFDJhnfP36A58uzBwj4js0G2Lt+VxOKdN30H
	 D1rgl2h0y/94yVUyWd3Xd6jwJGYz6LHlgkR5HMpnsHGm3wsPcueBm5cxzLOI/M/4m8XXv
	 UIa9QBIdYhI9r7udzja341IiIzV7DokjMiQLWPrFJ0lHOfhnbHaww/I/oBRjsOqgpxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797711782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=lEJhkg2AFrONaUOaXLJd1uIffeUjmegskYBiR/t9dWs=;
	b=Xj9cRVHtP7ss1T+2bHD+KunYoOC/4NfKOe4U1ByvNKTuy2zjVmOreFl7Kn6eKEEApN94
	 2UnmTXDf1cxmX5mwGdAyjxoF1Yvam9DLqY+nwknsq8Is17bPPSdQvQEcQ17Y4/0dNswYs
	 FG5PPH8alVCV6UObcbk1iec3O/rF/OfHqH14VASRZ/Vjf0/x7W4FNOL8bhTHHh8Z/Rg8s
	 X8jZ4Xx5J82vV0LTWE1+NA60hS1W2lG61/XE1HzDiIvgAB4vYoeJJEuh230/+kCLLUOVr
	 3MiSWfZJxSLqPGnS5DSrjDGHb4uJbljMqqhiGlvVaJhiABtB5H3ir7DhmPJzb1SlJ3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=H6NLFn21;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7B3D606A332
	for <linux-hyperv@vger.kernel.org>; Sat, 19 Dec 2026 20:23:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7B3D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=H6NLFn21
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5588e01920so307021366b.0
        for <linux-hyperv@vger.kernel.org>; Sat, 19 Dec 2026 12:23:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797711780; x=1798316580; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lEJhkg2AFrONaUOaXLJd1uIffeUjmegskYBiR/t9dWs=;
        b=H6NLFn21kUJkvQzJyuMhRlOPt8PbGaxjYpCteNmKpYmbJTW4Llg0RD9QOsMZ/uIgyz
         x37rO84bne6tVrsumhuT8Piaes4Sb/pKfbpMvCifsOoAHAhtuC5AHYyjRE8YUzEHQvWF
         Ra3KzyyYMBE9OoHZX/hCc3cu2zVsgfw3ErGaY1OgHiY1ypRcmKKAOlZIgwtERXlvemz/
         UEIgwyUxx2MskoMJSwSsjAWCsCubhj57TGQEM8o441nlc5+sGCVyESE8f5sbrbomZMek
         Tk3lOicxJpnyYbm2zpfn+fM8dJgCNRVwNUo9hH8OLE/DVBezdhl061LLNsXBX/tXe9Oo
         b56Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797711780; x=1798316580;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lEJhkg2AFrONaUOaXLJd1uIffeUjmegskYBiR/t9dWs=;
        b=R+O74YGyxhYw40x5FBpEMgWc3VDq5eDrrE9C5jGRQty8+wuMUmRc6QqGcFztzjYT7w
         VZLMb67pMGfdM4VNJfl+TZhL0rz5F5rRaU2CMrf+wOmn7A65akQEP5p+V216we9ezH7p
         4zcrpiKiQ5mDAefdGo+vmgZB7hzuQirxV4rWDtvRxII5gvMFfjrVTyjm+ZibKk2VQFSj
         tM6MGXe+za+cBlHspeiMiijTtcfIfRGFYJBLlQIyn9VAirBXoyvqzxijwNm1ni3XCisq
         Yy6xNxUttAYc13GnC7yD5sfTtIu5FNxmrYtnA7/4fnHaw5sYj3+aK+OdEN+NUSU601kG
         Scbg==
X-Forwarded-Encrypted: i=1; AL+hErExpKcabcaJVVRzDi3GozXeXPvhNgNu+Q+oQgbq66kslUE86D9BwbiUqrffWA9lm2ISKQ9Ou+Yx4aglOmA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1kSUYTulJ4nnIWtIScUkNCAiH2Xivgs+n5/MhbquiRzqv2m7g
	mY2RlfVCI7a+w44UonhqQsd5QHpjEuyK18W7lFVl111hJ4gi+Ca4rXOasX4Wdu8VvQ==
X-Gm-Gg: AZFdTZcn0VZ0vWBB20NkKyIHixsLIZwzhKwALIQmeOgBRyMyM1sbApfF2gL1/303nVh
	ScNS1uLb0Iw9fRULnY23VWYB9yQj4DTLw12HN9wgFqNFTCHkumanhvLVxfcAt2CrbsUZlTDA0bS
	DegNIo+SXDJMkwkQ8WLXH3USbctNhzdYzqe50CB2Sir7WILHJJaBynTsthLAy4fCoGPB5QzalG4
	/zZT3hbNd6G47a2OWqRC5Z6XNi5ZuOEyUANs22YhzlJF1ygYAfdELh898kj40SrSG2QxzhzH4Km
	qDshD6gxDmXPhqg6W2D27Yfubauq1obKtsbP8ceEYNTsSc/syuz0Q+nRcp1I82Gglkf05v7Pano
	fS1QQDk878GAsZ8axtUnYgt/KrKkqOn0+OBT6WbJZFuhURwXv7Rpn6O7ccWcNmES4MoeoSbvlGM
	mpOCmdzjXIoLrb4PZyMV2pTqq7AcLiD1ixf9QanFi1ojcXImfnHfeQ66LJ9G4U0Cr5tDBox+5Ag
	Mh5aIkkhDQ/93ckomGICDSUpgTxZAPcg5zrgGM19NcoPZGzDdKvV95nGj7LeSBjEdXutfVkCt98
	Dp7n5Pru/m39n1xMrdsoblNWIKbs10eB0Kn5TNh8FYq5Yn74BtTvmDsa3L6fMasGV9Qh5WvpKLA
	hX3ARx7RphGIZiccMVjrdTtjtRSTpHZzo46RU1e7NHhNF9d94mnslqFyTa3fC+dtuUl4onwmvrb
	gKgpJQOa9cppho0a9VwXDKrPpfhdZ3R/eRyxQo17fOtnpf6OUiLNQjm2+yX92N4eNo6ALrP4XWE
	13lQTdPrrMVILRf2ZCoQCII1a2DJPLXMPEJD1MsURuyBxNOdjqdsQINCo8anj2KjcHqXB/XStev
	9YNv0rluoftLGxtii3HBNRSjxylespXkrQ==
X-Received: by 2002:a17:907:d649:b0:c3e:2224:1b86 with SMTP id a640c23a62f3a-c599c20065bmr153455466b.2.1797711780220;
        Sat, 19 Dec 2026 12:23:00 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b54sm58415266b.23.2026.12.19.12.22.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:22:59 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: sashiko-reviews@lists.linux.dev
Cc: sashiko-bot@kernel.org,
	linux-hyperv@vger.kernel.org
Subject: Re: [PATCH net v2 1/2] hv_netvsc: delete the NAPIs of the channels a lower count drops
Date: Sat, 19 Dec 2026 21:23:00 +0100
Message-ID: <20261219202300.1688804-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-279620@kernel.org>
References: <20261218155018.993217-1-julius@bairaktaris.de> <20261218155018.993217-2-julius@bairaktaris.de> <sashiko-outbox-279620@kernel.org>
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

On Sat, 19 Dec 2026 15:50:43 +0000, sashiko-bot@kernel.org wrote:
> - [High] hv_netvsc: netvsc_drop_channels() races with netvsc_sc_open()

A conforming host offers only the sub channels it granted, with
sub_channel_index 1 to the granted count; rndis_set_subchannel() relies
on that when it waits for open_chn to reach 1 + granted. Those indexes
stay below the new num_chn, so netvsc_sc_open() and the deletes never
touch the same channel. v3 still lowers num_chn before the deletes and
reads it with READ_ONCE() in netvsc_sc_open():
https://lore.kernel.org/all/20261219201701.1672758-1-julius@bairaktaris.de/

> - [Medium] hv_netvsc: netvsc_drop_channels() causes repeated
>   synchronize_net() calls

Fixed in v3: __netif_napi_del() for each NAPI and one synchronize_net()
after the loop.

Julius
