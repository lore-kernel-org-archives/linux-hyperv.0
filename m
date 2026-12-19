Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797711779;
	b=P3UKeEVzZxBc03+ZqMD9r1iOktkufVjITcGJVUD0PtXvj4XAyVpoN7Xr/xjhpfDPNPlT
	 PuN9G4a32mXmLMvOJwLhA61DokDoC9QfsdCv1LefTKT5p1FAiZKVXCZLb9u+ZGT41Q2Wq
	 RoFQ9EPFdkNAPOMhcQL6rac9CaK4rBRG4XGo+Z8tileFUChSZk7nNEWDEqzGGWzS1C0AT
	 TDiC5+3Yeh+oNfnSs0+DFC+oQrlQLOgHmgAvNVtzx9KdhLqI+YQEuO4XK/VQWUKDn2Ysb
	 /9bdRQnkUkxtOdSJmRrpYNzmwK2PyX5EvegS6Gcwlw0gSyqrBVPx/ia5Cf3pqEnSuzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797711779;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=4VP+Y/CBHagLx+UGjbTTwqYzlPKSSPAbEJKKWoC+f6U=;
	b=0oOLbd5NbJFzrGANuFUyJ9NOEn8kzGElEDPqcz6nTmG5M9IgBHYjvfAV3X3bcaBpfsKv
	 HZgMMOCeNb6a1En7siAHUMi8p2tgBCGfVAQ/NzovUCmDmWKJcuZRuVOpucVW8AQy+aCQf
	 h1xXR7QUx+b1XjjQDgM4kek5TmVwZgdP7qSXWNR1MLb7B5241nywUA8tSO4ZMcQe/W9es
	 iqE0MLpGkCz+hhl+wIGoEh29zG4U8OXZOdQfdrqCuY3RXrL+CWessvW3n4sPGIhZDMdrl
	 gkSiHw1+sGLCBh0g7+6ce0r9OF6WpsYMIwH76pwK5DO9zKHsV3nT90q8iNc5EYV2s/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=jwUYUkUo;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D32AD606A333
	for <linux-hyperv@vger.kernel.org>; Sat, 19 Dec 2026 20:22:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D32AD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=jwUYUkUo
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6bc91681ccbso3854723a12.3
        for <linux-hyperv@vger.kernel.org>; Sat, 19 Dec 2026 12:22:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797711777; x=1798316577; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4VP+Y/CBHagLx+UGjbTTwqYzlPKSSPAbEJKKWoC+f6U=;
        b=jwUYUkUoVFa9lig6asBHUk5Vq2hQTdnt0p0UjnfEE3IzeFEUnKBw+El4N9ltiRHNHZ
         aF+tXSy87V+ka2lELrdNnvCi9+tsI5ZTv8g9QkUy5Po2E8pXgcQ1QxDboqrcpMs9Rw52
         zR7EJi6LJSjS9u2eQZvngsSYMv3lE54qkX+SS/db5uJ1+VBbHFs0ixbxoVXXMHbpf9L8
         St5TZTJCtFRxw4aniSO5EI+7QqQYmA/KhNAQz+5CtliEzup5Iveph7MEj4ByBood8Cxc
         JlTSPXrLJJdNPtlUqmQDesRD4sRKlZcWsfkHdxdrfulTPogcz8PmjDLTm3UUSdl8lspV
         +Slw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797711777; x=1798316577;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4VP+Y/CBHagLx+UGjbTTwqYzlPKSSPAbEJKKWoC+f6U=;
        b=xbSYpi1K7giGHTY/zZskoiWGOk0whdPfTQDlSXKeEbS56dAXj4RvlsNNeslcFMGXyE
         eee2A166qtGGX1xK0sSoResZ88oItR/GB36+Uubb9CQAAXCTyw4TsEegmw2IJHENbFB5
         E/fepOMaQ9IfwOPM2y0uN7zOgB55t+e/GLaJuav+9D4zB2izgCGaOYSv8RCYQakTqTgu
         fkMTSTu6zqkOZjji84+AcWe+G7hwl5VyChosqADBJn26K2IbggUhfNUpDQSNpbK1I4wb
         gtwEdqId3hURNAJfkrJZW9RaVRv2iHh58yR/mY//uKdR56tCN3b5gYZZAEQipSLV1LDU
         6TgA==
X-Forwarded-Encrypted: i=1; AL+hErETvUVY4rYYQ1UrvExNeOseQ3qNqoaGGcXSNANGIG9k0oaB/nPG7WtXF3b2G5p+5CQ6mjNpPBREimkn7MI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFA7Xh9g1vDRENZreDRP3dzQPF9/aLmRHinQle6ydnNKcvpEvtq
	hKLozL7QDLhkgFFbxMvbFjnMpCh95xJ6/tOHIK7J5prDKHYufu5KPpnwSiw/7SIXFg==
X-Gm-Gg: AZFdTZdGwfoO/UFdxd4Ux+mWyqshqrCDHsObeq5hYq1fsLGmhDFSOcMHSr1ZtWNcQ+p
	+CNrmn1s59FQnCeqXDS9Ep4SnbHgBszuzv2jadegQmyw9Osue9r5jfPhiOCFFf6uVTgQ0TZgi1Z
	iqEaHeJW0QsaMFm/a9TseufU55ILF2vFufj5o/tYqdWkwmlRci2U8m833yKXIzPMuioNY1KlP/c
	Qd/Bur7DSrvrDe8F/zjZWzd85aPvdnIKb18HNC3qL3pDcSX/nuYtnuZefZhaWzriT/XZmMyM6gV
	NJWWoJe36FtUvyYKZSq3ArBSdKDi8zlsKq7sOejMxJgWziFXKek9ciHD3s16veTy+NuPJRCCj3s
	ZEq/wMsoL/Gc2IQnXe7i0kt5wDwyg6C2CbEsFL6YVSu+g0iV8coAKBgIsUgFrw1oGsbSeCt1cAx
	CnZ7andSMOJ8SdQgDjJvXVaEV+oUIrUoX/YPbd+aOjCPYTn0N7c0S+5M303mczZicdjFJU1XUfE
	hbNsDgA6m5lkPKhN74rVdHWp4ClJd8/BU69Br5ddwnghGO89v4bxVTzRSS9mRkab3npvKXHe3Ds
	ZktHijUrq2qqwt7zrnEoCVWLWVY5Ui6bbiidUTI0PXxMdeJRlUUS6YN1dA3R5tuSXZzB3STB6ut
	0Pj+cYJEPBzcIHyTTp51/4zUA31z4+iBcpZvI2+7S97zBuMKFgkddxb2XueTBZkhXVjwJpMAMvi
	jSzLNPA/Ea32l8YOUu0mbnPZKn087rWSkpV7p1sdOXyONhzCp1ThEQ9ehBrVGZW0S0dKMfJRp7s
	WyhIjiOBxaUhfP0MZ3h6eGSWma5IyjJItuVGSDIy2YGkgeNkTApda23MqfzBebhjDJuwbw4ihOE
	Q8ibltpfZpU44irxiRbwtcUoZ5jmRKWyvg==
X-Received: by 2002:a05:6402:c4c3:10b0:6c8:7f3a:5a09 with SMTP id 4fb4d7f45d1cf-6ce613e50e2mr753977a12.1.1797711777100;
        Sat, 19 Dec 2026 12:22:57 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce448267e3sm632672a12.22.2026.12.19.12.22.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 12:22:56 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: gargaditya@linux.microsoft.com
Cc: netdev@vger.kernel.org,
	linux-hyperv@vger.kernel.org,
	haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	ernis@linux.microsoft.com,
	stephen@networkplumber.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2 1/2] hv_netvsc: delete the NAPIs of the channels a lower count drops
Date: Sat, 19 Dec 2026 21:22:58 +0100
Message-ID: <20261219202258.1688717-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <93b9f942-2d5b-414b-82ed-973cbebce681@linux.microsoft.com>
References: <20261218155018.993217-1-julius@bairaktaris.de> <20261218155018.993217-2-julius@bairaktaris.de> <93b9f942-2d5b-414b-82ed-973cbebce681@linux.microsoft.com>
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

On 18-12-2026 21:20, Aditya Garg wrote:
> 1) cancel_work_sync() can return false here. If netvsc_subchan_work()
>     is already running, it fails rtnl_trylock() because the caller of
>     netvsc_detach() holds RTNL, and if the cancel comes before its
>     schedule_work() requeue, that requeue is dropped and nothing was
>     pending. num_chn then stays at N with the sub channel NAPIs never
>     enabled.

Right. v3 drops to one channel when open_chn is below num_chn,
as you suggest, and names the case in the commit message:
https://lore.kernel.org/all/20261219201701.1672758-1-julius@bairaktaris.de/

> 2) netvsc_xdp_set(ndev, NULL, ...) runs after num_chn is lowered to 1.
>     If an XDP program was attached while subchan_work was still pending,
>     netvsc_xdp_set() took num_chn - 1 extra references and installed it
>     on all N channels, but the detach puts it only once, so N-1
>     references leak.

Right. netvsc_subchan_work() lowers num_chn with the program installed
too: when the host grants fewer sub channels, and in its fallback to
one channel. So v3 does not reorder netvsc_detach(); instead
netvsc_drop_channels(), which every path that lowers num_chn goes
through, clears and puts the program of each channel it drops. The
order against netvsc_xdp_set() then no longer matters.

> 	if (atomic_read(&nvdev->open_chn) < nvdev->num_chn) \
> 		netvsc_drop_channels(nvdev, 1);

v3 uses this check, after cancel_work_sync() and before
netvsc_xdp_set(), which then puts the one reference left on channel 0.

Julius
