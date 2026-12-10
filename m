Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943769;
	b=aVvYsRpj0ahx2XeRXJoQxoZOCH+kIcLmOHcFxt9aNOznCLEW2wlA2DT3JVYA2xdJJRWo
	 pD9gV69pDx8UWkgdo972gBFc2Kite9KeZXmIWMAzsifGfj6POoyo8xbBfT8DSNRFbpbn+
	 nksu158E2BNImAZaDL3uupsa1yG+p0xG/qD7/4Kv0i4MufAhUoBXPPyZR0Q7dY5YOWVDg
	 O1ws219Xpa8dbxfx+qGHTm2lRcnAMAt6BFFQJiReVJfZ/sw0zsLvC4I5jWJzg6fzqA7az
	 K80BPzX1tuEBe+96jiQUtKhegHoKEShYm6vkU2i3xabk+q3G6+tmOLwZVLmHNNoEv1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943769;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=uCvnHAHQma4kRLOruez/SswYo/aIfDYSIUmR/RqAqjg=;
	b=xDlicw+gr23sECfFSaVdIUUYz5JhkRsMlAUJMV8qO9/PJVzX2S175whV5wIqec8PwWRb
	 wt6xQmCDYBdjYeOSmGg9ziX9dJpjsk4CgkELsHZ6hRlxiOAbKykNnEIiQp7SsHawgYXBq
	 OMU0WUq8BZNA0MV7B3t2BZbzNzesxzxbAfndOvNuSJ5jk/It6YwidiUYPyopqd24mmN2O
	 GPRXt6rswPkav9o3QOT8ZQbuQg1o+UNZzE2uDNPGRK/5CshDFWwTJi7ANFh7tLEeTbdMu
	 QwXNHn00pweAVSf56gcmqOzrAxy64S7A/MxlHFf+VrQ1qpxyfAZjYsy8Jomw3Evld4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SMgJXg5X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37E75606A31A;
	Thu, 10 Dec 2026 23:02:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SMgJXg5X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D3691F0092B;
	Thu, 10 Dec 2026 23:02:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796943768;
	bh=uCvnHAHQma4kRLOruez/SswYo/aIfDYSIUmR/RqAqjg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SMgJXg5XS0rkNap4F0bbEYhtEiZDq/hcjNiGXhUYe3srGl8g/vAbPX7hgU4WEruIQ
	 uPkSZibuBGh9tXIksDDydWXdEco6+tFivvd+ufpmkvgVlcpyi8E75OfD/u3LGrV79N
	 I8hIs9ihAIzqL7OeOw7JtpfvYRygTrjZdR/kilgQCqI1ZAhshrsB74rWn79ZaiXjC5
	 X/Pi68hanmMeC2/Ygp+OitD+/Qn/nnvwnFsYoceSEGNCl9lLEKZvLClWuAP2RHQXBC
	 etAVc5LYSviKheC+PHnNDXiixKbioTS+OukSQT63p4o5kDhKWGCHgA+b79AnP44yCT
	 KdWe/GmVD8fFQ==
Date: Thu, 10 Dec 2026 18:02:43 -0500
From: Hamza Mahfooz <hamza@kernel.org>
To: netdev-bot+sinfo@kernel.org
Cc: netdev@vger.kernel.org, Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Wei Hu <weh@microsoft.com>,
	Konstantin Taranov <kotaranov@microsoft.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Stephen Hemminger <stephen@networkplumber.org>,
	linux-hyperv@vger.kernel.org, stable@vger.kernel.org,
	Sashiko <netdev-bot+sashiko@kernel.org>
Subject: Re: [PATCH net] net: mana: use software GSO for skbs that the
 hardware can't segment
Message-ID: <de63d12e-bf6b-429b-8581-c3d9b57ddecf-hamza@kernel.org>
References: <20261210224748.1299763-1-hamza@kernel.org>
 <179694310583.3307.12064244172570558577@kernel.org>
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
In-Reply-To: <179694310583.3307.12064244172570558577@kernel.org>

On Thu, Dec 10, 2026 at 10:51:45PM +0000, netdev-bot+sinfo@kernel.org wrote:
> Hi!
> 
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
> 

This was initally found by Sashiko, but I was able to reproduce the
issue on actual hardware where it's symptoms range from stoping the SQ
to dropping packets.

>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.
> 

This was tested on a Azure Standard_E372is_v7 VM (with a MANA NIC
attached by way of SR-IOV VF).

Hamza

> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
> 
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> -- 
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.
