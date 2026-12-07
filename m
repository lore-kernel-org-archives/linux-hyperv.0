Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626666;
	b=nS+0NkxHyS/FfiIcbSKXmBcsdi5uGHgt3j8ar8XZZ2i8NiRVsrmXhTTib/GD1Jn1i50I
	 MezCc26N2Rch5vgJJLsvvVLFtZy6p55AEUESiSYnJYrvplkGIf7HSMowxIe62v38d9YKz
	 sCeTeCplK8I0qGK2AOhbaa+2/6Q67ZJFsPxaIdjkcfv7LhicPagHWkLfS1OjLn7qsTZQn
	 w5jMtm3om/6036ZRGvkV7Hhx6GfwdGyZpRgCSMjr4Sv0NIRDLN31FUf0pCihuhzqXageG
	 q9CqZ+VOvy310nFYQzwn37gTpPHzI1A5BVy2qGYvcHj6FHDd6EAHJJsuruVLvQ6y5tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626666;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Message-ID:
	 In-Reply-To:References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Priority:Importance:X-Mailer:
	 X-Originating-Client:X-MBO-RS-META:X-MBO-RS-ID;
	bh=LL15P8xtGJxhsf114H9yVzaoO4dJ6ISuD4ebsPCYLnM=;
	b=Ge1fhTlM+cCljZ7Ph6xJY1+3ELTcxE79vVNyKdboGG8ZhPp+jmtTskXKygTZ0y6sCWDu
	 AAAomDlU/ytVTBSFlUJfY1UR6AquZDg+YUvYhB9wfC1fqLzjlW4uqoJ49kLTpRFlMtZao
	 esQn+DIAKdGvr3NS6ONGqjvTxP/8RHr/+sm1Q83VCbeVpXu8S7H6mL/CcMaeeahOU+wga
	 Uobi0d76DiWsD/2DJceKLk6ZwzOpV2QwgfrtAy9OKOmrdf6dSDfHQzKMup+7N4+Q4n9u5
	 SrLVyoO2T8fZTwaKZOzO+Y2jbzE9xTsmEd0GzGIBYtmDssy3rvSDzaOFXri0amCL8cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=ewGu86tW;
	arc=none smtp.remote-ip=80.241.56.152
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F689606A31D;
	Mon,  7 Dec 2026 06:57:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F689606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=ewGu86tW
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jjXwk6QRKzKqQp;
	Mon, 07 Dec 2026 07:57:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796626662;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LL15P8xtGJxhsf114H9yVzaoO4dJ6ISuD4ebsPCYLnM=;
	b=ewGu86tWcOLHBXVDVISTUifPJfFqUFU08GNoXzrI3g+KSxSWBnJbyrPBZeJs+WWJwQOlNP
	bnhT9waTwoFQYakJApdiXD/0oGSM+gYYG4QF+5ioirU2S9OsVUQbS14r2HdvK3Wuzlzd9D
	86esulU06jDgM0/3eKlhxVkG9e8Pafcl8/1KFbnZm7Ya9IPn+1h7GdHBMvoj+Wehtw3G1o
	WvB54CmtADbYoY3GC6f11dPmdF8g3NlHyK1lrZTyS22kbF4TzUrLYl9PvNs1SAfq4/xXs3
	o4VbNhf5MpuN9NzCS7mHDHAdvw1BLyM8HCjcSx8oI1LHN0MZQ9p43cRm2cRQVQ==
Date: Sun, 6 Dec 2026 22:57:42 -0800 (PST)
From: vdso@mailbox.org
To: Mukesh R <mrathor@linux.microsoft.com>
Cc: haiyangz@microsoft.com, linux-hyperv@vger.kernel.org, wei.liu@kernel.org,
	decui@microsoft.com, mhkelley58@gmail.com,
	linux-kernel@vger.kernel.org, kameroncarr@linux.microsoft.com
Message-ID: <472177804.152401.1796626662453@app.mailbox.org>
In-Reply-To: <632435437.63501.1796458861988@app.mailbox.org>
References: <20261204025836.3855312-1-mrathor@linux.microsoft.com>
 <20261204025836.3855312-4-mrathor@linux.microsoft.com>
 <632435437.63501.1796458861988@app.mailbox.org>
Subject: Re: [PATCH 3/3] x86/hyperv: Handle hypercall timeouts on hw
 confidential VMs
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
Content-Transfer-Encoding: 7bit
X-Priority: 3
Importance: Normal
X-Mailer: Open-Xchange Mailer v8.54.538
X-Originating-Client: open-xchange-appsuite
X-MBO-RS-META: ryziwuk15axqzsdnd9tt9u1acygzjjpn
X-MBO-RS-ID: f97e759960bcde505e8


> 
> LGTM.
> 
> For the series,
> Signed-off-by: Roman Kisel <vdso@mailbox.org>
> 

I meant to say:

For the series,
Reviewed-by: Roman Kisel <vdso@mailbox.org>

Sorry about that :)

Cheers,
Roman
