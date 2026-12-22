Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797965678;
	b=p0uFaWXViln2rO7ivoJbV46v5VcioGHg/6mdiYQjtrWNxflMQr+bZ0+yuSKUhzvZBeCf
	 o7kWZOOa/nD+EYiTpvSAocimXPA0uQQPKPmyRfRDhEhcNHrw2XJgp+6lQSOy3jd6JZKVn
	 8lN5bZbt5nI9DTVwZw4GDn1uvYWPwroGCUCx0HEBNBXb5jUUCw2wnq4ZV8D6r0EpmToIq
	 ud1SOPrFdJqJM2VLuwGDYZltyhJ2nF4hx9ZXJDIitFNsHeYaRhHTQ0L058UIwj2XzCb0/
	 /25uK91sTb5In3GLXae6IPtO+LrBmHfbkw3ChGLj0rnkK4ALspjt0rT+/nWvNR8f7HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797965678;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=blsnS9D9NbWxQSt3CklmQf5+TeDvDOYRrv+FxU4pHGE=;
	b=gg+y1KruHXsHotWkqR02DdoXH2/sOda3cAK0oATk9XPPVV9qkMPfAV5fbhpINDflci92
	 Sl2Y0hN+NPjCpHjlyWk4u4KNdg4uUAP/wf70jZxvggyxCODrz3nB9T5nk0bbFhQZ6mEw6
	 nbYiRU3/JFKHYilPgvJRsaC0Lhfhz83cOodn+32guuHR14DoANJgv3miBMw/Vd1IqCInJ
	 TzEqtwHs9x+AduTv166SOYl6oCGvjLVqwNnMGmLyMj5RW+aYaa1tqWOrn+0dnHwVXx6h5
	 /OODxLBwCaWSuHypQTgY8IzJDFC7gsrR3JyUxl7Uy1LQ9esES9AvARDEZEsgHRYuK1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Py7nWt/o";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B77E606A333;
	Tue, 22 Dec 2026 18:54:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Py7nWt/o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83D701F000D9;
	Tue, 22 Dec 2026 18:54:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797965678;
	bh=blsnS9D9NbWxQSt3CklmQf5+TeDvDOYRrv+FxU4pHGE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Py7nWt/oBh7w4SjGpZY/s2ylNYB/tzWY08OEEpBWYVPAJHycqS4EysFZmfMLQKpto
	 EaoVjTFGc3FeUcwRlcNySa2Ll4BI/n5EcRiWlb0V6Zp/SGl7t52NPVgZX3vtlzH9n2
	 HFcqsfv5P3RQvUbZFc5r3Zw0QW8FRMEiFzyqrEtT8vAo0FwtfILcLQ05pkwgRX9b24
	 VSlbyiFiLh5YyXKB0OI1vgz4YjBuLsVkwVcBWxA7A5Sfhg6p6Rv7pY1KGXi69e0U08
	 sQ6QG/1Br/Ar+MIRfF06Sykvlvie6m6EY9M+dpxFOxMAw9VcrKd3JXhdsoFkbvT5kJ
	 fxBUP2rwduNGw==
Date: Tue, 22 Dec 2026 10:54:36 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Erni Sri Satya Vennela <ernis@linux.microsoft.com>
Cc: linux-hyperv@vger.kernel.org, netdev@vger.kernel.org,
 haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, juvazq@linux.microsoft.com, linmq006@gmail.com,
 gregkh@linuxfoundation.org, kys@microsoft.com, stephen@networkplumber.org,
 mikelley@microsoft.com, shradhagupta@linux.microsoft.com,
 parri.andrea@gmail.com, julius@bairaktaris.de
Subject: Re: [PATCH v2 5/9] net: hv_netvsc: disable a sub channel NAPI
 exactly once
Message-ID: <20261222105436.400235b0@kernel.org>
In-Reply-To: <20261222125904.95118-6-ernis@linux.microsoft.com>
References: <20261222125904.95118-1-ernis@linux.microsoft.com>
	<20261222125904.95118-6-ernis@linux.microsoft.com>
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

On Tue, 22 Dec 2026 04:58:56 -0800 Erni Sri Satya Vennela wrote:
> A failed subchannel OPEN disables NAPI. If device removal disables it
> again, napi_disable() can hang. Primary-only fallback has the opposite
> problem: it can delete a child NAPI that is still enabled.
> 
> Clear and drain the subchannel creation callback before fallback or
> removal tears down NAPI. Track whether each NAPI is enabled so teardown
> disables it once before deleting it.

Acked-by: Jakub Kicinski <kuba@kernel.org>
