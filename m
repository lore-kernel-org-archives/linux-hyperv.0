Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416947;
	b=XXZCXJ8euZ2e8E89MIaQZa1xlWvuVa338fT4j7w0wrquElfCIJYI5N+m9p8aia8aCjJ8
	 AVkCvY1fBcpx0xrj3W5Sat7tABygS2aNjJByhdCFKxhLk3cscCtsXmlJFMRQy7K2t9fKT
	 EPL8rQXvcwUAxyPST95oylM0D3kh+twMCWH4kd4entJ7UD2uXnVfnoTUKVWaou4hAHmfY
	 HoVffzlZl/t6lecLdK+eqTKkrTHFGULJjT/wNOAyY1EcTaL1wKM+K9EXQbhWN1Go+VF+U
	 a0VlhBY1TSgmI9do5SGGfM7/ls8WBkWUga5QRe+7D56kTm1zyEzLr07IDFZX/dxbg+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416947;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Message-ID:
	 In-Reply-To:References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Priority:Importance:X-Mailer:
	 X-Originating-Client:X-MBO-RS-META:X-MBO-RS-ID;
	bh=kvBvUJPNZKmQd1E/0r0hIkmwdqaJOApOM55UplMrdp4=;
	b=eHYE68FIijlw9zLQ/IN3RM75/FFaphlqKbDzXaXTIbr+LvWnIS1UakJXdF+PjVYipWJg
	 OwOpPlsAE+Ek63c8M/KOiyFr4LPdCmWMSwAS8/89vSkJeR8pJJ/SBsfHwuxBdzhdA+nlI
	 G+Smc7HagrwseXrod13lTnVtZm/KJr9ywz8bpmncZcWNo34Lji0k/Tau9ULAuswun9Hcp
	 CAYvhutnL1URXBZJqV6S7zailHTm8gCYBuE3fOg5GQdw0U/FGe0k2P4fWg6cTIYkMHdDn
	 1iJ3FjiK/6l2/CK1c3Io0eR7UAgm8MUmxBx2V5o1X1Ts5/8Z3CQHRPdlWMVoRGIr8kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=ZUhMCsqb;
	arc=none smtp.remote-ip=80.241.56.161
Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AA5C606A324;
	Wed, 16 Dec 2026 10:29:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AA5C606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=ZUhMCsqb
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jq9BQ4641zKm8x;
	Wed, 16 Dec 2026 11:29:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797416942;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=kvBvUJPNZKmQd1E/0r0hIkmwdqaJOApOM55UplMrdp4=;
	b=ZUhMCsqbkhTGqfNslLpYWCZlagDAIK6eDgIizqi6INO/WxLwU5ILVNju0OVMbcfcDe2kS2
	PlZuLcUH4RjDGsWh4x4hPy1AOgu1nRS+8mLfthoc9tpQov5OFdCod4+hT7f7HAoO91cMrL
	CE2mt3PAWaI6gypW2hdlRZp03NtdY7SojbQsH8tpwo/2Db9Ep1oJwwtchgXDP2w5Grvw66
	+m1/QL80jgJ1VB7xFQCWj19MS+BqUTWj3cKpl80GINI1FA2suQuaTeYumY8cRtNKvuGSJx
	EGPi0dLPSB6yFXD8Ufjw0ZlhXczEFINnLrdOsvwgebbNemDI4QojqmyRj125OA==
Date: Wed, 16 Dec 2026 02:29:01 -0800 (PST)
From: Roman Kisel <vdso@mailbox.org>
To: Naman Jain <namjain@linux.microsoft.com>
Cc: linux-hyperv@vger.kernel.org, linux-kernel@vger.kernel.org,
	akpm@linux-foundation.org
Message-ID: <2129646696.1123689.1797416941316@app.mailbox.org>
In-Reply-To: <9e3cae51-69c7-4fd9-b131-7e2c7756aff4@linux.microsoft.com>
References: <20261216053633.3889036-1-vdso@mailbox.org>
 <9e3cae51-69c7-4fd9-b131-7e2c7756aff4@linux.microsoft.com>
Subject: Re: [PATCH] mailmap: add entry for Roman Kisel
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
X-MBO-RS-META: 7r5mbkepug5zi1mdx451kmho765g1geq
X-MBO-RS-ID: 0261a5ec821e4163788


> On 12/15/2026 9:47 PM PST Naman Jain <namjain@linux.microsoft.com> wrote:
> 
>  
> On 12/16/2026 11:06 AM, Roman Kisel wrote:
> > Map my personal email to my business email (now defunct).
> > 
> > Signed-off-by: Roman Kisel <vdso@mailbox.org>
> > ---
> >   .mailmap | 1 +
> >   1 file changed, 1 insertion(+)
> > 
> > diff --git a/.mailmap b/.mailmap
> > index 3b79640629dd..9716a9900b45 100644
> > --- a/.mailmap
> > +++ b/.mailmap
> > @@ -1066,3 +1066,4 @@ Zhu Yanjun <zyjzyj2000@gmail.com> <yanjunz@nvidia.com>
> >   Zijun Hu <zijun.hu@oss.qualcomm.com> <quic_zijuhu@quicinc.com>
> >   Zijun Hu <zijun.hu@oss.qualcomm.com> <zijuhu@codeaurora.org>
> >   Zijun Hu <zijun_hu@htc.com>
> > +Roman Kisel <vdso@mailbox.org> <romank@linux.microsoft.com>
> 
> Hi Roman,
> The rows are alphabetically sorted in .mailmap, please move this
> accordingly.
> 
> Feel free to carry my review tag in the next version.
> 

Hi Naman,

Will fix in v2.
Much appreciated!

> Regards,
> Naman

Cheers,
Roman
