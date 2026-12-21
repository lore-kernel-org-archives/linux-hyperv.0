Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797830773;
	b=BhvZyIc/Bmnb3ptdqB5mEEreG4PWoJ9RWqcC3lmeKqWcKdmAEE0k1gfmeyWT9cFa/klV
	 6P9lD6fcjdC8qILbHfPZPuOzhdgn7s1E3IkSD7Lc/+ueFBziD5vPaSC5gUhrIb5ZChJIP
	 kQMEpwOSpXSqn8j842W4qOF0oNSCKDjCdZzIw2AH5Ph8B0vJi/GVbhJISnX60s33KYgq4
	 KxtxMiGbGyqhhsij8IGDoKsTL69zhiy8RlRZ698F1oD1hGYyT62l7EO14RQ3SR4lF1hX2
	 hCxMQh3KHNactrR+OPZT/rvfdNt5ctykIkf5Vagh4NCiQHYWoQbu3EAVe7iO8Iq/o4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797830773;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=+RkJaattVf3e8fo14Z/affKKb68qU5q6t+aSlGgITms=;
	b=ahhDtZTn2xTTKu8k/qEaS3Wj8Umj/NJG+qDyCarR4tLgawiu+Ge0rI8LAVCkKTzPn5rF
	 mRI+XqkuC0tlJTWhSxpOVoOsmkjeceY+OjtXpkbiSBfiWwShjiAsmSBg6eQ/3wGc4IDIT
	 lUKkJqp7qMGtmepIrra9mfU6hwB8kLRgN2bFNJiYAHLUuCuIH+s/qSkRQdoQQtMMl8SMv
	 mUDrSj4VgihXWBUBpkHOJu3VQ5+srJRQiw3sGiZh6fIQY+fSZ51PlYrVnY8nOj8thMsze
	 Z5SNQrWu+TLXv1LP3CNn7qWXR9qXKodisy4xJC23OV/JbQsAYaj6V3vDFuHoLTJ0zBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=CAC90O2Q;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 17295606A31A;
	Mon, 21 Dec 2026 05:26:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17295606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=CAC90O2Q
Received: by linux.microsoft.com (Postfix, from userid 1173)
	id E646220B7166; Sun, 20 Dec 2026 21:26:10 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com E646220B7166
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797830770;
	bh=+RkJaattVf3e8fo14Z/affKKb68qU5q6t+aSlGgITms=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=CAC90O2QIMvuIwskP4Ur1Bfo8RG7ovZBDIHzV5mSZOVu+06T4MHQDuq7mLRIDHnkx
	 5FZfmblwwv3OIjrPRz4IY+uyH1IWRPTzTB1aOpuV+B0SITEgmJZ/Z5in5oMK/gOASL
	 bAvaytPgRga2YNLCptkmCL5s9o6FytfUaK5aQJeY=
Date: Sun, 20 Dec 2026 21:26:10 -0800
From: Erni Sri Satya Vennela <ernis@linux.microsoft.com>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: linux-hyperv@vger.kernel.org, haiyangz@microsoft.com,
	wei.liu@kernel.org, decui@microsoft.com, kys@microsoft.com,
	gregkh@linuxfoundation.org, stephen@networkplumber.org,
	sgarzare@redhat.com, linmq006@gmail.com, juvazq@linux.microsoft.com,
	namjain@linux.microsoft.com, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] Drivers: hv: vmbus: channel setup error path fixes
Message-ID: <ayi4cil8DFdN+lbL@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
References: <cover.1797087109.git.julius@bairaktaris.de>
 <aySx3ZHahyp6VfDq@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
 <20261218132759.1870069-1-julius@bairaktaris.de>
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
In-Reply-To: <20261218132759.1870069-1-julius@bairaktaris.de>

On Fri, Dec 18, 2026 at 02:27:59PM +0100, Julius Bairaktaris wrote:
> On Fri, Dec 18, 2026 at 04:09, Erni Sri Satya Vennela wrote:
> > would it be okay with you if we fold those primary setup-error improvements
> 
> Two setup failures on the same path stay after both series. Each needs
> a vmbus interface or ordering change, so I am asking before writing it.
> 
> A sub channel offer that vmbus drops is never reported to the primary's
> driver: alloc_channel() failing in vmbus_onoffer(), and
> vmbus_add_channel_kobj() failing for a sub channel. netvsc's open_chn
> then stays below num_chn and rndis_set_subchannel() waits under RTNL;
> with your 9/9 it waits until the primary is rescinded. uio_hv_generic
> cannot take a sub channel without its kobject (hv_create_ring_sysfs()).
> Is a second per-primary callback, called at both drop sites with the
> sub channel index, acceptable? netvsc would count it as a failed open.
> 
> > so the maintainers can review a single consolidated series?
> 
> vmbus_device_register() probes the driver before it creates "channels"
> and the channel kobject; if either fails, device_del() runs ->remove()
> and the channel is freed. hv_sock keeps the channel in its socket past
> hvs_remove(), so hvs_destruct() later passes the freed channel to
> vmbus_hvsock_device_unregister(). I would stop vmbus_match() from
> matching until the channel sysfs exists and probe afterwards, with
> device_initial_probe() (honours drivers_autoprobe, not exported) or
> device_attach() (exported, ignores it). Which one, or another order?
> Both failures need an allocation failure. Should these go into your
> series or follow it?
> 
> Julius
Hi Julius,

Thank you! I will fold your two patches into my v2 series with your
Co-developed-by and Signed-off-by tags, and Cc you when I post it.

For the two additional allocation-failure cases, let's handle them as a
follow-up series after v2, since my series is already 9 patches and
these involve VMBus interface/probing changes for the maintainers to
weigh in on.

Thanks,
Erni
