Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797965759;
	b=gnoyxkeFaBYXeoFcZ2ThZI7sZ3EYZg8+vV4cwaXGIzCDqkuLmyfTV9CHog6f/NrG6TWi
	 GHlMW3QeV34B8fRQzPfrubp+uK8ZkOmZxQMWynPiYiJpt5qfsXZQN/SdKtdJbTspozlBL
	 G8vZ1Az82cpX4ZB2EV0NWJ3Lx6KrgXTr8DcjPVGKfk3ryvg1nFWp+jwP9NXX8OJYEoUDo
	 jjDVqzBRS6my+3pReC0iVLIpqt7ES0f5+5gCB9A74Ghujd0gE0LvnHlSC3GLmt5Q0tJDD
	 FO9E/Wkz6WKo5XzyBx9JvYCMISNTt8crUv2p1QUkLF8fN3k0AQxlAq3BkBoakSdVtkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797965759;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=N5cKxu+1OWVVn2J8zL2dY96flCYk390SS0KdMGxfC/M=;
	b=rxbrlI3LkY04NmNpO1fLdi7fB7Y19bd1g13qTmDDHbGEEPlfEdjRRV2OVaQRintb5RNy
	 MyqEB88fJO0skIqQBXIRAyR6Hy9cKDE8f7tiB1Ir0+qYELJLKJFGkttz5yKZ+60SmsX5f
	 dCUs7JNXfZcySmJhzQcOUsSaP+4xVAa/DXNDG3UhndXbpxzUXEEUzWrEBW7edukCITwnv
	 frM/t3pT86KH51UgLMAhNIKGu/0qzSUcJWh2UtQBz6rV5WSA4V4nYAcPIU8eWnbGPIfNT
	 nuUlc98RLRS+YE6i3sHK4Y6Gvrobba9SWxKrUntVGU4CqFIaCUggx5+fBxjP9LLbGCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jmibFymq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D88A606A31A;
	Tue, 22 Dec 2026 18:55:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jmibFymq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6B011F000D9;
	Tue, 22 Dec 2026 18:55:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797965759;
	bh=N5cKxu+1OWVVn2J8zL2dY96flCYk390SS0KdMGxfC/M=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=jmibFymqAufTTATnkMPil0XFcRcdyJy1gm0zS3yMkRX3lIK9dethgPIXHYW0IplZF
	 vvk68xQYY42iyPQ+vo3ALDi9h38Mnn4m/jOh5RoKhQt+rNZRS/Mcn01pI/B0lz4gWo
	 OrzwMnSOgfEZXXZIbyIEIza1QKN9xdOqYUE6XsDQyUW3D7u5INh8z6m0FQoxyuNyYS
	 bEKSwkgGSvH03bExoRlryWflGaKbKBs8NPjLXpldNLG/xJPmV5Yf4QLx7d9+UnWVyK
	 0b5TQ6bHARS6e97XFhXiLzmZNuFixWw4cvU3vKDTPSPKVqHQqw8p6PFlcoxlZb07a+
	 RkXGcoHH0RNhA==
Date: Tue, 22 Dec 2026 10:55:58 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Erni Sri Satya Vennela <ernis@linux.microsoft.com>
Cc: linux-hyperv@vger.kernel.org, netdev@vger.kernel.org,
 haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, juvazq@linux.microsoft.com, linmq006@gmail.com,
 gregkh@linuxfoundation.org, kys@microsoft.com, stephen@networkplumber.org,
 mikelley@microsoft.com, shradhagupta@linux.microsoft.com,
 parri.andrea@gmail.com, julius@bairaktaris.de
Subject: Re: [PATCH v2 7/9] net: hv_netvsc: do not touch queue/NAPI
 association outside sub channel setup
Message-ID: <20261222105558.4eefa7d6@kernel.org>
In-Reply-To: <20261222125904.95118-8-ernis@linux.microsoft.com>
References: <20261222125904.95118-1-ernis@linux.microsoft.com>
	<20261222125904.95118-8-ernis@linux.microsoft.com>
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

On Tue, 22 Dec 2026 04:58:58 -0800 Erni Sri Satya Vennela wrote:
> The subchannel OPEN callback sets queue-to-NAPI links outside RTNL and
> before it knows whether the channel opened.
> 
> Set the links under RTNL after the OPEN attempts, and only for channels
> that opened. During removal, clear the links for all registered NAPIs
> before deleting them.


Acked-by: Jakub Kicinski <kuba@kernel.org>
