Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797566941;
	b=1yA0dATd/5CrHe3uUfHY6kZCzNsmJprkAoGliXcY0fCpBkI40wXZ0rsVL8QfMCdzLcjb
	 u7hOFnGshghC//7HytLugcvkfSQxDsG5UklPhorMRSfk+C7Z6PcRofrnQFO23TGTquzQK
	 3GmhnatqpKD7fdf8LjzKMYjFOvsZw67TWMIdjv04FN01dFZTUsmyMjxBNOLivpriMNxSH
	 kBcjTbuJOMhReYzP+hCAdOJ30/kebu23aYOU/BCK1zwAD8v8JmphiRxgdGDhZqbyiTGuB
	 1MpjjGTdIlmuS784ty7wL//zojJd02YVYqfoJ4FXXJG3dK+OHJYIqDPpcxbrsF8sgUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797566941;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=CEkIvdT9262dEl6NVnC6pX//V5WnoLKivxDg6ei9scQ=;
	b=jppei3dzjn+NsP/9/CbJkZa5mccXjPkmJHD1NqMDISq7o/4ns6Ip8jfeXDVEMSPaZmUx
	 0uC6hOB200Rin0p9AlwDnx3KEg6HbQGlKETUmefjSypD4ZfxGXI1kMonbTyMZUvaTk0Qu
	 ShLHJyRJtR8qfJuwFuzpRgD+/FN2MmdTy/Fz/rMaF8reItBce6ieKY0ZB+DmxeSorHUOs
	 HMldlURNEh4J3VTTxPfiW0TOEvNdTk7uo/GYE3evoBGK0NzkYZr4xXluWAgLtewJUDy/9
	 3vbYkPYYoTkQp77ePN3LXc0Lw7qRl1vhqXctg21oER4c8f61qSjjlUK6WvzpKXcZeGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=Lj8fi2+C;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8D653606A31D;
	Fri, 18 Dec 2026 04:09:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D653606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=Lj8fi2+C
Received: by linux.microsoft.com (Postfix, from userid 1173)
	id 0F28620B716A; Thu, 17 Dec 2026 20:09:01 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 0F28620B716A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797566941;
	bh=CEkIvdT9262dEl6NVnC6pX//V5WnoLKivxDg6ei9scQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Lj8fi2+CMnegdaHWwmXljcXVryf7/6BfnTzgklmgzBNRjkN69s59fLCTi2qXDmlrP
	 UL15hMk+QMMfJBIL0OMeAqWIGn7WQ4HegrX91BqVnhKehGD7vgQ0goPY9wNwNAml6z
	 4VO/Xvaski4FgXZqQN1GQV/sdI5SMi4eJs5hEoAw=
Date: Thu, 17 Dec 2026 20:09:01 -0800
From: Erni Sri Satya Vennela <ernis@linux.microsoft.com>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: linux-hyperv@vger.kernel.org, Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>,
	"K. Y. Srinivasan" <kys@microsoft.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Stephen Hemminger <stephen@networkplumber.org>,
	Miaoqian Lin <linmq006@gmail.com>,
	Juan Vazquez <juvazq@linux.microsoft.com>,
	Naman Jain <namjain@linux.microsoft.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] Drivers: hv: vmbus: channel setup error path fixes
Message-ID: <aySx3ZHahyp6VfDq@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
References: <cover.1797087109.git.julius@bairaktaris.de>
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
In-Reply-To: <cover.1797087109.git.julius@bairaktaris.de>

On Sat, Dec 12, 2026 at 03:54:35PM +0100, Julius Bairaktaris wrote:
 
> Erni's series "Hyper-V: VMBus and netvsc hot-remove fixes" [1] touches
> the same error path: its patch 1/9 makes the same
> vmbus_add_channel_kobj() change as patch 2 here, and its patch 2/9
> hands a failed sub channel to the rescind handler as patch 1 here does.
> It leaves out the primary channel, the paths where the channel's
> kobject was never initialized, and the vmbus_device_register() failure.
> The two series conflict in vmbus_add_channel_work() and
> vmbus_add_channel_kobj().
> 

Hi Julius,

Thank you for CC'ing me and for sharing this patchset and your
QEMU/KASAN test coverage of the primary-channel setup failure paths.

Since my 9-patch series covers the broader VMBus rescind/close ownership
and hv_netvsc hot-remove fixes as a superset and I am about to post v2
incorporating the review feedback (including the primary-channel
vmbus_device_register() rollback and early kobject initialization paths
you highlighted) would it be okay with you if we fold those primary
setup-error improvements into the initial VMBus patches of my v2 series
and credit you with Co-developed-by (along with your Signed-off-by)
so the maintainers can review a single consolidated series?

Please let me know if that works for you.

Thanks,
Vennela
 
> Changes in v2:
> - Patch 1 is new: Sashiko found that the error path frees a channel a
>   waiting rescind handler goes on to use.
> - Patch 2: the device holds a reference on its channel instead of v1's
>   clearing of hv_dev->channel, which vmbus_match() can still
>   dereference (Sashiko).
> - Rebased onto hyperv-next.
> - v1: https://lore.kernel.org/all/20261206230514.631151-1-julius@bairaktaris.de/
> 
> [1] https://lore.kernel.org/all/20261207060510.511998-1-ernis@linux.microsoft.com/
> 
> I used Claude (Anthropic) to help write these patches.
> 
> Julius Bairaktaris (2):
>   Drivers: hv: vmbus: leave a failed channel to the rescind that claimed
>     it
>   Drivers: hv: vmbus: free a channel once when its sysfs setup fails
> 
>  drivers/hv/channel_mgmt.c | 73 +++++++++++++++++++++++++++------------
>  drivers/hv/hyperv_vmbus.h |  2 ++
>  drivers/hv/vmbus_drv.c    | 47 +++++++++++++++++--------
>  3 files changed, 85 insertions(+), 37 deletions(-)
> 
> 
> base-commit: 5195e9cbd13d14fc0ae29b4ae57399b690caa7fa
> -- 
> 2.53.0
