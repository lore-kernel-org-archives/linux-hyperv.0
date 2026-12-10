Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796943107;
	b=p2jHGc1i7z3478cTA+gIIk03m6o5xAIZpW0n4Tw4h/aY/wRC8PfXvRarQdDDnt/rHTkV
	 VkpgBqo8Ti0UhD1OR7vCxtQ5iQw6zprBr3JobjWqrxoQas8k2WZJtsCDvdYboQYbRcTSx
	 zbugKHNBCAHmGz85Ys1aX6A7j9tinrL6HhnsYm5AaPkJZgE4FQHwujwh9T8/y6y+WGQ3r
	 mPnCOFFJOgJXXvi2d0oudmV5CzBTw3HfjlUI4CkDnIn+x7a8Prw2Az+ImqjmKfnfcVAPU
	 VoCR9h7mtUgRBhQNcgdrn/O8tCKBrOzMME77hJHu9gbtRPVBvVUuBSvN/pU09CaEgOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796943107;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
	b=FB+LWJcPd9Txol7NUW63erdi9Tcv+FECoww7AzrAE3bCOYTo8Ciee+XkFVQwtIDkU3Gu
	 sHgNZDJb0KfNCbiPxukoJxzhYdv1r9Xn+nzO1293bt+nlAES4ObM/Og1gmVB98riDmGu6
	 8qtlar7pR8SwQJpWqDIKTc1sHlW+Po461uHtx/eu509Fbcz4jzI5pc4ZaPu0MogcQVReW
	 WX9PQ3SK+EhJIrDIczJAFl1brL5EAWLZexZkQ3F6qlrisf8jEWCYYVL9D7iowJZin0FqC
	 hsXMNOz0UhOICpWS+C9vPSnMPZfqZWIMJ1RXe/AEggiYvoyhQSj162xIB/6Krr0LbuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MujmuUGU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7D98606A31A;
	Thu, 10 Dec 2026 22:51:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MujmuUGU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5529E1F00A04;
	Thu, 10 Dec 2026 22:51:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796943107;
	bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MujmuUGUu0vwNa4O7kq3/cgKdjZfyO4PLfzpMG2PXl+SX5/zqkLAYoPNiF0fr848y
	 GaTbFHRUzmbm74oSIOJmarFRWE/LTp/ZKczB7KQ4X8g85g8qD34sUqhK3iCDtF4oHa
	 7biJe3XPiAs/MjxwUWuknzN7DzsCF3gMXdkH1tGNNuzmgb2Px/RWNZDLydubgw5HSU
	 9RjXZJQdEf6VBq3ILNQEHgN0PvGfcsbRMa7AcF+d15oUeiqgfSeR1l1Cd3znPgExfz
	 JnmTYcepVYe6CrM9ff2Hk4zWG51W5iXNOpJEUEpk8P08mpmzwgWmn3Q8chKPn6Nfcv
	 f+DkiWbOrfpPw==
From: netdev-bot+sinfo@kernel.org
To: Hamza Mahfooz <hamza@kernel.org>
Cc: netdev@vger.kernel.org, Haiyang Zhang <haiyangz@microsoft.com>,
 Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Wei Hu <weh@microsoft.com>,
 Konstantin Taranov <kotaranov@microsoft.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Stephen Hemminger <stephen@networkplumber.org>, linux-hyperv@vger.kernel.org,
 stable@vger.kernel.org, Sashiko <netdev-bot+sashiko@kernel.org>
Subject: Re: [PATCH net] net: mana: use software GSO for skbs that the
 hardware can't segment
Date: Thu, 10 Dec 2026 22:51:45 +0000
Message-ID: <179694310583.3307.12064244172570558577@kernel.org>
In-Reply-To: <20261210224748.1299763-1-hamza@kernel.org>
References: <20261210224748.1299763-1-hamza@kernel.org>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
