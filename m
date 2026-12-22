Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797971207;
	b=qOLYwLxJgamKNkz5pT99u1bF0JUhaqtJLmA7NBWCvrrYxMqIoVUKqr7oGP7P5WR46fmz
	 NWhecbWWA1GWu2JkuWdYi8bYL0zkaeqyVy7tpqAdzYsznEQy6XcYI7cF9STGdqoTke5/O
	 6UL+kFVUzVb+X+wVSzSC2K/KczRsKsqZb87n5Ep4XI3jfvyPlQBuyWKdbrYcClTzqAgF3
	 rQXDp8c+SSQeYrZfQhozOg8bpKUzLH0jmPw+dH6n/+FCJkuxYVVZVvrc9axGV/DPWHeSE
	 a+I3WiL9TyqR7hRo8tOUi7yYDZk8gU/YaS6Ka44baqeASlPbH71vcSOLcVjVb4OuDbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Fijo/me7ANI1Atb8jIwF73BTbkuhv17skukFgI02krk=;
	b=AbSAu9HTSHeJS2X3vBkrgOjJK/LpITo2sSyHTBpO7bsz7YSdlxALhKelkbVHKRVW3TGD
	 lYcBaFlM7fw/94yLl5SxzhGB1silhsRj+qft8j+IzRTUM6lzCtkd6Xi0Z/7yNfAiquavw
	 bIoanPlit435dRhzRtlvEkdWLfPXeX7c4p4u206vn/Wlbj0ZzgEhA7oEVXk+U7WyQqkAt
	 rPXNUfP0Q9VOixnc/OJv+2JadgDyn7mY7Jb/6f7kGdJVZZDXcVLlhdh0TAgFsHGvRCiTs
	 2QZ+Gx7FuD5mepZbYFzmWMQjDq6yK6Qw9nO7Jf/EWgGWX46FbgYdNXe9q2Ra4u88/Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=zG1HSZd4;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE1D8606A687
	for <linux-hyperv@vger.kernel.org>; Tue, 22 Dec 2026 20:26:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE1D8606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=zG1HSZd4
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c598e3634b5so237397466b.1
        for <linux-hyperv@vger.kernel.org>; Tue, 22 Dec 2026 12:26:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797971205; x=1798576005; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Fijo/me7ANI1Atb8jIwF73BTbkuhv17skukFgI02krk=;
        b=zG1HSZd4feoCY/NymYHUDY4NWq59C4KCK2bg2CkTLT7LPC1BXAGDCVzQVH9MfhTviz
         a0tpNPNKBNQtpcC5+LhQQP63wQ1w5Wxqn3jVWJlV+UN42aDCTHF5mh9BJZBkLybb5nzq
         NxcQvGwcdWhIcbsHkjDGinCbzIGOacdJr/GKrBPfSOdz22HtfoArzYOWFPfToHM+aeUz
         5i1mHZLVFkhmqTvMZM2b6cP789ANXb0BVVq51p3N9vd9lt0Zzp9hO2iUx+tQhNrd/8eo
         pdMeVR/I/OOOZF1umtb6+2umopUoUQBCtuLuDgURXoZEMTQTseiy8vl9v6WyA+Fr+f3Y
         3UfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797971205; x=1798576005;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fijo/me7ANI1Atb8jIwF73BTbkuhv17skukFgI02krk=;
        b=ihhneFY4VHkVJHsA/VtSlYahhQhP2U+7dQWAIoLuxvK87qBjhsU1dTigMeEDZjk3dH
         c/RqutsAMBuD7pa2FuwPOt0Rpzo0+LRcxzkIPi0jwx/zv/GkzLuMvgK5lJkiBfYsKpqZ
         f5QtTpmL2BVw9t3IYLDwCl0BZ1B6mpD4hiD/f620l9YAIr7DrKMnpuxXjyJZ6E+ad+S7
         BzeFSLolXAwTMnqug0zHoUs1gqizmV6aXfhG5RJ02+QmGdNaKHJ81vCIX2lFyDIfICtD
         9DAorVpics/urEJgz1IRigyh4oZ4HkpZ048ml6HwqCld7YDLN2e24ARPITVu1b4JtDAa
         xH9w==
X-Forwarded-Encrypted: i=1; AL+hErGFZFC+tl62VgZatVhBxUc72EKcI7JFBv/Vwr6YgmSxTdR5r9PV26kFF/4Tka1ukmJwaFZVag/hO6d+E0w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGw5c3LdyUdmqWghWZPSFwGPioedHM7UNOAuuTsV9rCWzXP2HjL
	z4aHRYx0wFLb8QCDDAdGMgcBI2nhlyQk874CRgPwF9ckQjg2m2VYSl0D4DFtS7yPOA==
X-Gm-Gg: AZFdTZdrGq3pf4YD8UQg788LjbQPuGt5yPsUlX3wUsHw3ONRKlvK7voOSv/afWU1oZI
	33lenmAHHAPkNE05MWf+YDUZ9kZrNedpwva1aIw7DUnJD2tsqSCmS3c1hFzOEiTy1+UZZJvcxQT
	wZOeM6z+Z2oEdV+cmxjPzM92FDaTzp82H6Q57sM8em4vrPAuOTsreynu13dXFAKyi2XeDwZ5fE2
	f14tvNVe2MvvWIDOm0NmixotTcnXnLw7J2tmMF5xTbXFl/Oo83u2rtARrl1HFvzd3LFMilNJ3CQ
	QdybkmzxqiXPEOWscz2MdCa7LiKaP+kmDTzvdO39qYZvvVX/1o9rFgY6WLqTfCnUQnNUx9GGcKD
	sYENf1KxYcyGCwJKKZO/L1t8QispDvqq1kos+ri6Gx3kPKG4+OI8u/dnGc/XWdvltkTV7iDMh0m
	HWGJ0yYxI31wmdZe9ZU9vupQDj9WYNcAuCTqDmX3wxWaG89259eYNlp4lVptg8M+ZoO6CuitnTJ
	XURX8IEoxiNx9rJLTxKUfbfcLyiswChKPBO0ECnAQUclvvPGB86OiNrTk6rJY6THAT7IvADzPHt
	1Nvifa9z106T1YuvmOpnoIWlZWb9z/9oyjvo0lvdFxtnHsSFk516NRBJf33RBvyCFKX0sYlUpdm
	avXOEzNwsBDFpJjSnemdE84epWgD75gYTa6sgXgdtVN0H2AYhS7yOpNEPWd6Asc2mFIIxjvqbH3
	UUwt5neEi4cg2j1tBQXRvqtZwYhtvU9clKSND+GKEQXQWkOzz2f+/tIz816uPjDxDIMbv8u38uh
	/DADP2JRpa06H8KDzPfH1ws7kyBYLWW5FxWtGnEyRfJv/Vwv19kmTbDV31FmXeHxUD7kzBnRzvB
	bs3fm/nga9vtcHp/mCg6K+Js03ekIiU=
X-Received: by 2002:a17:907:9407:b0:c3e:f39b:2286 with SMTP id a640c23a62f3a-c59ea4ce15fmr223392866b.0.1797971205108;
        Tue, 22 Dec 2026 12:26:45 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a660d0asm271165966b.83.2026.12.22.12.26.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:26:43 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev@vger.kernel.org,
	linux-hyperv@vger.kernel.org
Cc: haiyangz@microsoft.com,
	wei.liu@kernel.org,
	decui@microsoft.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	bpf@vger.kernel.org,
	gargaditya@linux.microsoft.com,
	mhklinux@outlook.com,
	mikelley@microsoft.com,
	sashal@kernel.org,
	sashiko-reviews@lists.linux.dev,
	ernis@linux.microsoft.com,
	stephen@networkplumber.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v3 0/3] hv_netvsc: fall back to one queue when a sub channel fails to open
Date: Tue, 22 Dec 2026 21:26:41 +0100
Message-ID: <20261222202642.2284585-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219201701.1672758-1-julius@bairaktaris.de>
References: <20261219201701.1672758-1-julius@bairaktaris.de>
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

On Sat, 19 Dec 2026 21:16:58 +0100, Julius Bairaktaris wrote:
> Patch 3 records which sub channels opened and falls back to one queue
> otherwise. Patch 1 makes the channel count, the NAPIs added for it and
> the XDP program references held for it agree wherever the count is
> lowered, which the fallback relies on.

Please drop this series. Erni's "Hyper-V: VMBus and netvsc hot-remove
fixes" v2 changes the same functions, and it deletes the sub channel
NAPIs and falls back to one queue when no sub channel opened:
https://lore.kernel.org/all/20261222125904.95118-1-ernis@linux.microsoft.com/

The hang that is left when only some sub channels open is in my reply to
its 6/9.

Julius
