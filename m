Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797965789;
	b=Cucg1wt22aCfa8b1fGsXlw7levMvIPVfLpGRBGWLqBlREkJuzHCbi5vGeH3pjhPff/ZH
	 3O+a+xDZGzwc9cqIxw0b30LnyTwqsX3gCafyEDn1VKoxebIquLaJ4S+Oh9nR5FekfNstk
	 kulnB9FcQ782Kqu8AN+dSkdrsPFrIRsYX+Kljq7Qm60aIbDTjLk+kY44i7snvgvC51aSV
	 LWqPx0qquKJhgn5LG/KWRciVrPxYuaLkOIE6kSTdAaz0AJoD7x0NVEv0IyQ1VYxT0y7tM
	 ItQLtapP7BVvNqoAwcHkTOyJK1DrKjjJODK2QalUGbHBG0IqFK9TDh5JoKD2qRHYHcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797965789;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=pe+Ie/Xi1NOnj2o2vacowv3tOYQ9Piaao245FlpL/WU=;
	b=FesYnzx3dqrCdJFOhM3YRShkrgU6lKQZ4OqUq65ofmQhrc48W/v+nmzv1L0QDTCQIrzU
	 vZpIxCv1MBaBKc/0WJcCrbA9Yq5Z5Euk5iarvUoqZzufMahzWsHBdkE+TQANL6hcDkNp8
	 FhpKfRMgIOe6WP6APUAuc6Ngyq2vlQMhDJnliXaT6zI97WRAH2xlPCoa66x9AWwDP7Blx
	 Z5nZwo1A4XXbXLl7G90Gnebfq257ZYe/3N9gpWIW5nr2vaewPGZEtgaCHg4oNpHFzyDbO
	 oL8TWXo8kQaNs3XfEtHj0JFJ74AQZY87zfAap7rdB7NDHrtNxUM6MZtiiqEg6nIXMlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="J4zCEa2/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C244D606A31A;
	Tue, 22 Dec 2026 18:56:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J4zCEa2/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AF581F000D9;
	Tue, 22 Dec 2026 18:56:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797965789;
	bh=pe+Ie/Xi1NOnj2o2vacowv3tOYQ9Piaao245FlpL/WU=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=J4zCEa2/sDirZX0yat4SQFeA7LRaSkYG4HoH2g/bniVdL0AiIwnGgXIzxBTVXFyOc
	 BMDji77oEVNQZIWKbcPPHRN741RH4Qe3CID2oHFvTZuv/0tJq95R8dbHMac9EEzLYk
	 6NCfm8PjVcjITdxYQvB+ICKjJuXXhkcRMIvsvMYoDbN/tNAiK2RMFv/RwNxJiGf5Hd
	 TiRdONl1xXR68JaDHXXvqaO6UJqQI65mJkckzMUhrs6Twq5zBicpDRZ4FhKl4b4eoM
	 rKM6kyi26L/j4bjmns9RjPI+YL/CM9CN+dbzT8lAgnprxkqXb9qNVeGHc2u0m0F6jX
	 hl1dX4AggHPAQ==
Date: Tue, 22 Dec 2026 10:56:28 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Erni Sri Satya Vennela <ernis@linux.microsoft.com>
Cc: linux-hyperv@vger.kernel.org, netdev@vger.kernel.org,
 haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, juvazq@linux.microsoft.com, linmq006@gmail.com,
 gregkh@linuxfoundation.org, kys@microsoft.com, stephen@networkplumber.org,
 mikelley@microsoft.com, shradhagupta@linux.microsoft.com,
 parri.andrea@gmail.com, julius@bairaktaris.de
Subject: Re: [PATCH v2 8/9] net: hv_netvsc: abort primary channel NVSP waits
 on rescind
Message-ID: <20261222105628.05d560cd@kernel.org>
In-Reply-To: <20261222125904.95118-9-ernis@linux.microsoft.com>
References: <20261222125904.95118-1-ernis@linux.microsoft.com>
	<20261222125904.95118-9-ernis@linux.microsoft.com>
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 22 Dec 2026 04:58:59 -0800 Erni Sri Satya Vennela wrote:
> NVSP negotiation, buffer setup and datapath switching can wait forever
> if the primary channel is rescinded before the host responds. A waiter
> holding RTNL can block device removal.
> 
> Check for rescind at one-second intervals while waiting for a response.
> Return -ENODEV on rescind and pass it back from version negotiation.
> Log the message type without reading the shared packet on abort, and
> check for rescind before reusing the packet.
> 
> On initialization failure, stop callbacks and disable and delete
> primary NAPI before closing a channel that opened successfully.
> Export the callback reset helper for modular builds.


Acked-by: Jakub Kicinski <kuba@kernel.org>
