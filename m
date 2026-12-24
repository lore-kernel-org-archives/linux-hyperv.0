Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798103973;
	b=nYfWr+6osBs6sLZLNFFd24LMuwJrwAp9La96ftfj4DQ031BOO8dWywmdO8WargYtDPJh
	 GazyxgsQVSqIDG/xUOFOQxFsv3VVXoPw9UU6Woc67GuHehGkP0b5/2YDx31BFX3Y/FX1z
	 aNpwpCcejvhdDOdr4vlqA43tE84S+dJWzgt2lzbTlAEaQzKA9OFJfuCMBGelfaIhTOsbP
	 Auv41kOX07jvU3NPS8Z7yZsaUlSw/ZeLt5DdhunLSwT1sf3J7x91mVd749Ps2eR/S/7/E
	 DZ2nSsw9+6rbDw7RXf6XrYrxisgAA//h02zMHSCEhHl9WL2q7k3RPk4DxE3jbG31+Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798103973;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=XRazep5wfXw1K0vSzUHfq9flRLRb1Orj+tfwO0XtFSQ=;
	b=gb6zeCwmqi0sO0niS+u/qrvin5p1OV4H/Q1yEgtde/RJw3t3A/dDnGsq6fngf3xdCE0k
	 g41l+pr37xtnsVz0r7RHEngaV9ZLuFSB1O/fjOZ1Rz5BAAtEdRCeSsoNopwDUHRbNrYJx
	 uaCml3sH2KMOA/xPtOo+CYuukwhAJWdQiDFJUon76QegOGCn4FvrX7ac5/R2N98ddzoEr
	 y0uSeYXqhzi7aGYLeFNB2/+HB5lBCYbeew+eH0Iy3woBx6drIO0UYIjx3erQjBl+litL/
	 JA3GXbNWTEH+Et7bH1Ib8lj9ZgTFxkkET6n3ncFNFN1wBR0GU7oxhW6mRxVm7Acm0dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=lxpN5LjL;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A7BDD606A31A;
	Thu, 24 Dec 2026 09:19:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7BDD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=lxpN5LjL
Received: by linux.microsoft.com (Postfix, from userid 1173)
	id 8608A20B716A; Thu, 24 Dec 2026 01:19:24 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 8608A20B716A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1798103964;
	bh=XRazep5wfXw1K0vSzUHfq9flRLRb1Orj+tfwO0XtFSQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=lxpN5LjLE/Wn3OkFpRUR15bD4ZoVi1YqLIk2UTFpZDoSEDqOwND13OAWW3QFgOW22
	 ZT2yJpUlU3nEdu9tYj1xdLufHL4kDPZtYri41F5tkgdqdL/iXZRgqay5FYP+FDvj9W
	 3JxFbeJKqvnz7KB/Zv0D0e2MpxhloUJTFmUPU2vI=
Date: Thu, 24 Dec 2026 01:19:24 -0800
From: Erni Sri Satya Vennela <ernis@linux.microsoft.com>
To: linux-hyperv@vger.kernel.org, netdev@vger.kernel.org,
	haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com,
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
	kuba@kernel.org, pabeni@redhat.com, juvazq@linux.microsoft.com,
	linmq006@gmail.com, gregkh@linuxfoundation.org, kys@microsoft.com,
	stephen@networkplumber.org, mikelley@microsoft.com,
	shradhagupta@linux.microsoft.com, parri.andrea@gmail.com
Cc: julius@bairaktaris.de
Subject: Re: [PATCH v2 0/9] Hyper-V: VMBus and netvsc hot-remove fixes
Message-ID: <ayzjnAaTfXdmx7vB@linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net>
References: <20261222125904.95118-1-ernis@linux.microsoft.com>
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261222125904.95118-1-ernis@linux.microsoft.com>

On Tue, Dec 22, 2026 at 04:58:51AM -0800, Erni Sri Satya Vennela wrote:
> Hot-removing a Hyper-V virtual NIC during probe or subchannel setup can
> leave the guest waiting for a host response that will never arrive.
> Several waits hold RTNL, so the stalled operation also blocks device
> removal and other network configuration. Removal itself can also hang
> waiting for outstanding sends on a rescinded channel, preventing
> CHANNELMSG_RELID_RELEASED.
> 
> The overlap between setup and removal also exposes competing channel
> cleanup owners, a double reference release and subchannel close waits
> without a completion producer. Failed OPEN attempts expose NAPI lifecycle
> and fallback accounting problems.
> 
Thankyou for the review comments. I’m on leave this week and will
work through these comments and prepare v3 when I’m back.

Vennela
