Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798822264;
	b=nqClEUiH/l7iOqad9RngV1Y9qWyD9pECuwKziri1cVXrQLkwkRXbaMVpY5qvZ+PQV+gv
	 EGJ5xbsZcLAnJKXABny0MP6xuNkNBPgSvov8GgfB+06catxRgIQwK6FLb+ybxz1Rpa0uE
	 oRNE6guptlI5/LPAUpKf61O3PTcg8xoBDnxNRTQ8peK6vAIyQA4kLdnvzWMYsjO1N8Kuc
	 0eMl2LaKqH4BZTcL3e73jfUGxjeUdcHfGxqYWNGi/8OarJ4AoZ5cKSs1vODVogM8AfSVB
	 0aBoTGF/tKzwXQRh3e4q8IOvAss7yD4xUKTuGArKFKbDJ4tQhUnkrdqBIl8MBzznSxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798822264;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=hGcfBco7ErAnpcWnxERT6pnla8XpiuJT9oboGKIaOsI=;
	b=tUwBJDTh3tKr4Aub2gXz8DLXsOlxA31maUWK7ArOOObAMKwFC+qmNtnLi3yDlAqRLHM+
	 Fw0IgNLvraEpqgX2fFrxQh8ebMJ6xiq8AyksFUm1uSLEYg9uB1lD/OErEpLxjUiHEPxSq
	 4hcM20FaWwQks9aLd13+JejCOHCVshqPFeKON6Sd9piFVSUIYq/B2PTbVzOePTTp66X08
	 te4Fb3OL7hT1vjYruwM7hBnDkAVdzxFwXlDNRwBtQsQJw+h/XJo9zW6g9LcGN83STJBx1
	 q1EqljyeawdHqiYmGZUXGRi8tBa4kw8Zsbs1L0abssmK5CKvv8WmTY/8JGSEsIfkzYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=Jn7AluZi;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F532606A31F;
	Fri,  1 Jan 2027 16:51:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F532606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=Jn7AluZi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=hGcfBco7ErAnpcWnxERT6pnla8XpiuJT9oboGKIaOsI=; b=Jn7AluZiSkDoq8wTOVvmcdlDlS
	+29a+Y+2gsFjdEOoX/MS9yufEUACjYebduF5IHf8EEWIuKFTsruCkY8hf/4kdOI4t3n1GFuhT0N7G
	wcE0CgCaqsPyMEDc0ed+jMmc5EvNNMScIOAJXE25ChlhJWDhMX4UzvM2lIRUMVKI9vAE=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xjfq5-007r9k-KB; Fri, 01 Jan 2027 17:50:49 +0100
Date: Fri, 1 Jan 2027 17:50:49 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: Tristan Madani <tristmd@gmail.com>
Cc: haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com,
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
	kuba@kernel.org, pabeni@redhat.com, stephen@networkplumber.org,
	linux-hyperv@vger.kernel.org, netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net] net: mana: prevent integer overflow in DMA buffer
 allocation
Message-ID: <78405750-db68-4cc1-961c-220aaae6406f@lunn.ch>
References: <20261231195222.4076988-1-tristmd@gmail.com>
 <7b283114-fc47-4dc5-ba2c-62526da53067@lunn.ch>
 <179880239363.2013558.4570246737821182969@gmail.com>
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
In-Reply-To: <179880239363.2013558.4570246737821182969@gmail.com>

On Fri, Jan 01, 2027 at 11:19:53AM -0000, Tristan Madani wrote:
> On Thu, Dec 31, 2026 at 10:45:37PM +0100, Andrew Lunn wrote:
> > > +	if (check_mul_overflow((u32)q_depth, max_msg_size, &buf_size))
> >
> > Why cast to u32?
> 
> q_depth is a u16, while max_msg_size and buf_size are u32. The cast
> makes both operands the same type as the result.
> 
> Mainline does not need it any more,

That was my thinking, looking at

#define check_mul_overflow(a, b, d)	\
	__must_check_overflow(__builtin_mul_overflow(a, b, d))

and

https://gcc.gnu.org/onlinedocs/gcc/Integer-Overflow-Builtins.html

Built-in Function: bool __builtin_mul_overflow (type1 a, type2 b, type3 *res) 

The types can be different.

>                                        but before v6.1 (d219d2a9a92e,
> "overflow: Allow mixed type arguments") check_mul_overflow() rejected
> operands of different types at build time. The driver goes back to
> 5.13, so the cast keeps the patch applicable to 5.15.y as is.

So this is where you need to submit different patches to different
stable trees.

https://www.kernel.org/doc/html/latest/process/stable-kernel-rules.html

See section:

Point out kernel version prerequisites:

Submit a version without the cast for mainline, and use the annotation
to indicate which versions it will apply to. Under the --- say you
will provide another version of the patch for older kernels, once this
version has been accepted.

	Andrew
