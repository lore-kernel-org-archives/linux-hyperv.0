Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797711784;
	b=Vtl0tyFyitsTt0oYrkAK9RRDj11yYEexMCCrgcAkYzL5BEInO9OOmyzpLfrRerroBbCt
	 I/Apk+iTs5cXZ0/WbeqMs0NGT4hMuv3ua3iEhbKnsYKU/nYfMQMtRVqx+CFKQSwAZWHEr
	 cwVXP6rXC3itLdqguG7bRaz6aTU9p3qEkzvoxDdDtYX5a1GOUSuJHJ+RtHmslmNgc2oiz
	 d/CUr/4DkzFkqtQ3vMIR9/V2PyigbzFOYeWkND4Qmek8leHpmBOZZiahyYKr2BdFNl8Io
	 gV6sewtb+Ezw3ialoNXqJHNv+2p71mwoT4vXSDkmFhg8h27opc0HCzrmqGQ99JcsvJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797711784;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Kg3arq/5jc2KVIy4duD7UUr9+yApwbFwsjYhHa3VjjA=;
	b=aHym7lMiaEzsMsXhNxD0Py4DfZs+08eKA5nzlI4Ub89gvYYuK8TGTYB6qwZwYMdZCmlF
	 sCMCYgGW4/122d5iGjiAeKsmJ4eFBcmfHnYP92cHOLqTlqKuZo8ctQkioYwvdfgp1DbtC
	 xyT8akPxNWQrvA1U/eDpxFWan+CuXFufuGHfBL9FKWfbKWLJa1/9lheUP0UiQxppEb7/X
	 aWSF+AiG67ad6+58kG3rKkYHoqCOuVlTZIqStKIgdNsC7qS0dCntc7KRrBYa5Ztvkqm+A
	 +Qu6HdikU9emiLEk0T6D6zazBkRUT+0Y7XV/d3twe/vPgK8IT5hb5OWXg3E6jhCw6PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Eu1zZPaW;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C75C606A333
	for <linux-hyperv@vger.kernel.org>; Sat, 19 Dec 2026 20:23:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C75C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Eu1zZPaW
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c56ac34384bso433400166b.0
        for <linux-hyperv@vger.kernel.org>; Sat, 19 Dec 2026 12:23:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797711782; x=1798316582; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Kg3arq/5jc2KVIy4duD7UUr9+yApwbFwsjYhHa3VjjA=;
        b=Eu1zZPaW9VF3iXgftuhgjnBQFjgtobvcOVZdtuJ+NJJfIdqyZCcw8vuj9bECy1aJsB
         Lrqz+ijIGbkL5YmVIJ99Z6MdRcrsFafozd9MQNFE9vJtJWMcYnL283+CB9jew+rzXseh
         7z5ndXCwKKWT2tgIXm2Lv7IMggcZeTc4PLwpFzse3k8BDpWha5KuwyFZsxkieBRZuFCN
         fId3YdM5CrR7gjD8e5QkvhVtK3xccCJwKaVu5PL1SG6XW3o94CGL8HMVo7U38aVuVjdT
         z5KrrwGmPxF3I//zpzLHN2hk8Ll8RYNQzuXgKG864dpJNClZDtGPPhnuUbQSK8RPj76q
         rMyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797711782; x=1798316582;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kg3arq/5jc2KVIy4duD7UUr9+yApwbFwsjYhHa3VjjA=;
        b=0KdAXzkYBn/Sn0KWRa66xM7Du/ekXCNTGpTGKNVmiQuxl2QCTfiTalNtrQ8XQpVDPr
         FFstWIp6AZU2we2cQyc1ziWcTuQaqhS8792dPGf/pYgp1HcxThLyrZbkr028IfjlbtGU
         fqKeaOX+RlL6Az1N/+k+H2hELVCp/wirCA3E7Y/NByMu94a70jrlsZCG31Rs2ghTgOuq
         CN1E7Bl3sd/DkbwyRUGqDzenWRIqy0Kt6G8y70buSPGCkNNnOUFH9ZWzS2XPjcn53i5E
         zSZ9AGZdJ5VlScCZI8z11z0xibYKjRuDof9GhbiFKGFGknboxr16U1IgOcG7vXBMqMM4
         8Wrg==
X-Forwarded-Encrypted: i=1; AL+hErFjgfhmkofCrvodVconYJmrzOmRpBg9Th2q9KlNJoTYgBeXjP7FoGxHduD1mOHzP4CHNrRZhVf3UcYwwyw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFk+Alzqd7eyRAa6uxTDMqtezQVC1P8AU/M9iqrlG7w5g7sB4+o
	0uPK297+PAauSnCK5iXCVDh4+V5V1ScLD+Ivz/jsh/oVshSjWP+J3eEG3h+hCVIqiw==
X-Gm-Gg: AZFdTZcRznA+5ua5kQQYDPdanyJHbsgH2OWtBVbB4ecRla5HAuOKqJztPvpl088oHnZ
	sJcXL4d/HPDbpFXEKvdq2YoAIv3G5o3R89dR6qaCgSkExh7n75ZpMJ/EIGY8yJaKGejBXFqRL33
	Lg+sHLzwYf2Brz1DCbm0Ar4Uys4mDAxzNN2VbNSAPFMQt9nnV1a7Ge3syx5KXrVOVe1gGr3J9fK
	AskzDO9K1udt6JkIQeITNr8X3hKJuRj+zlk/6TY+RqGHEcXfLzrEXPnC6p8JinzQWKmL07Ihi4z
	wNR54hd7tS7G44pQqYM7mEqYjD47cYTRQyqya3vrAWB8KAUI3RS2pP0F26P3YuGvXtfraP5PsA+
	JecCt6UTazK/GcXB+WiexNtmkTjXLqYCtsJ//zO0TfYo4N9QuRsHxxTDaCZPX+WV5A7Q8VTtWc+
	l6uRA6YftOouNMsRhmHfnnfEnxxNuPcrdYJMsbLvE1j4K48ubsvcRLWXzzi/GVD/YUa72eI0irn
	9uz/XCpqhxoS76Y/Fz1ZeipWYst/1Q0wJmyZxjSnbuWMgTLEJ2pVcrdBoNJew/P7YwHfDDjesnk
	u3jLST1TNsfAXALoWU6vNv3rEfNaLimQAJuKpLQDZzPL2qKNKaq9OFiSdMmbHOXs3zw6FXvAvG4
	vLXTigz6RuD+idkQBaBfyc23+jupeAVlVT0PxfOwXv8erzoddZijJIjV8l+3erV4K29WGnIKGfq
	D0LIVd1ceT/gyiKuhMOpClccach9aN+BDs9RurADWclJxY8b7OxYD8N6uMfoxlUBcrrKJ58LszC
	wFaMaRzFpHAt5KVIc0+0KZk66mMjGkteR97NZ3OmsIl3oXIMJ9LMv6As4COfkY3sDyjUZUSwUci
	hLXwQpjzha9XbmFUgMi5cyNuXg/3VKRovQ==
X-Received: by 2002:a17:906:730e:b0:c56:cc8e:ea46 with SMTP id a640c23a62f3a-c599c20ddf0mr128756966b.1.1797711782526;
        Sat, 19 Dec 2026 12:23:02 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a43ec17sm61144766b.2.2026.12.19.12.23.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:23:02 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: sashiko-reviews@lists.linux.dev
Cc: sashiko-bot@kernel.org,
	linux-hyperv@vger.kernel.org
Subject: Re: [PATCH net v2 2/2] hv_netvsc: fall back to one queue when a sub channel fails to open
Date: Sat, 19 Dec 2026 21:23:03 +0100
Message-ID: <20261219202303.1688925-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-279621@kernel.org>
References: <20261218155018.993217-1-julius@bairaktaris.de> <20261218155018.993217-3-julius@bairaktaris.de> <sashiko-outbox-279621@kernel.org>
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

On Sat, 19 Dec 2026 15:50:44 +0000, sashiko-bot@kernel.org wrote:
> - [Medium] hv_netvsc: one-channel fallback leaves rss_key zeroed for
>   later ethtool -L

Fixed in v3 by a new patch 2: every rndis_device starts with the key of
the device info it is made from, and the device info made at probe
carries netvsc_hash_key. ethtool -L combined 1 followed by combined N
reached the zero key without this series too.
https://lore.kernel.org/all/20261219201701.1672758-1-julius@bairaktaris.de/

> - [Medium] hv_netvsc: failed __netvsc_detach() in netvsc_subchan_setup()
>   wedges device

That is the state every netvsc_detach() caller (set_channels, change_mtu,
set_ringparam) leaves when __netvsc_detach() fails: TX disabled, XDP
removed, the old device kept. netvsc_subchan_setup() only logs the error
instead of returning it. ip link set down and up recovers the device,
since netvsc_open() enables TX again.

> - [Medium] hv_netvsc: early rndis_set_subchannel() errors race with
>   netvsc_sc_open()

On those returns a conforming host sends no sub channel offer: after a
send failure it never got the request, a status other than
NVSP_STAT_SUCCESS means it allocated none, and a grant above the request
is outside the protocol. netvsc_sc_open() does not run then.

> - [Medium] hv_netvsc: orphaned unopened subchannels break CPU offline
>   when none open

A sub channel whose vmbus_open() failed stays on the primary's sc_list,
and vmbus_channel_set_cpu() refuses to move a channel that is not open,
so hv_synic_cleanup() fails the offline. That is in the vmbus core since
3a7f7785eae7 ("drivers/hv: add CPU offlining support"), and a failed sub
channel is left in the same state without this series.

> - [Low] hv_netvsc: duplicate subchannel offer causes double
>   napi_disable() deadlock

vmbus_process_offer() accepts a second offer with a sub_channel_index
already on the sc_list, which only a misbehaving host sends. Without
this series netvsc_sc_open() already enables or disables NAPI k twice on
such an offer, since 9448ccd85336 ("net: hv_netvsc: fix loss of early
receive events from host during channel open."). The check belongs in
vmbus_process_offer(), which the series does not touch.

Julius
