Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618001;
	b=lniOTNJcSJ4naxFjqYYdUNjN4R42ndHIgpSvoCJz0mo9y57NHMhcCydsO2iSeVRdS8O+
	 //zhc2cs3VtLNOqf822GwQbh/dpA7q5UtMhlCKH6JhbkNVed/x65EhPrVzxCdt5u4uzHF
	 J7+ZakAkAgIUYMXi0v9RpawIQPlRCifL5F3DMhQzAr7Ea/BnKROtfDygLfutrFp8rx9Hj
	 /sJca4FdQCjKYgvMJwgsfpg6v/8AfI3f4wGVxQitpF6jF/fBRSbjL2qPa8GOKZ3INiRPR
	 wXdePZBI3GGkVUSzImfm6nb0TmjAxC6+LdK4u26wrM4AZc/dhW3HcdoJfD3eO1RhR/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618001;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=ORIKpaKp2LyRTbQkvU5za7cT0bw63GpCJoaxtdq3dBY=;
	b=WsQtnquBnMQwlWxhofc5LimfTUw4kqGo6mDTuaKRIIF7lVw9iGXtwRG1MjfOMdnP+jE9
	 l85KsxJ6RF/Kd9hj0vFuASfUsFIXvbSkPSKgd7GW5LqAHbH527EfI5wgixgCD57GSarjo
	 THP2vrYujt6UpQrKUOly/UAsQwphRQoU6ly7IFTvMqzdW94AMNIDC9f1fxonge66f6Sr+
	 S0Fgm4jbljieYu9sLJxMBmTAzQz5ezDXaN2tsH0zXUH7uBb5sma4ldnp7ABQy0usV9OYO
	 k3mApVy1oHAASnWMuV02fLZOZld00eWUchbLikgkPpA4cKNpOHI4dQmq+CuLs+oDXbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=VTHDhifV;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DE666606A339;
	Mon,  7 Dec 2026 04:33:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE666606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=VTHDhifV
Received: from [10.95.64.55] (unknown [52.172.102.187])
	by linux.microsoft.com (Postfix) with ESMTPSA id 246C620B7178;
	Sun,  6 Dec 2026 20:33:13 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 246C620B7178
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796617998;
	bh=ORIKpaKp2LyRTbQkvU5za7cT0bw63GpCJoaxtdq3dBY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=VTHDhifVZr4hXJyaFWL6Va4SuLDalPilVz07Lo+7vcBu4zrxzJ4zsadlQn/owyiM1
	 5tRoEb/eahiWqkQ7HHDFmKkf6lPJfFvqfGEi0l/NpzcoOc4dlLRJRFaDGgN0/Lvj02
	 9eCnguOKe9wnbdNOacnsa/T4ENYumgiZobhsTNR8=
Message-ID: <762d0243-ec02-4049-96ca-27f0cc6fec8c@linux.microsoft.com>
Date: Mon, 7 Dec 2026 10:03:11 +0530
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] mshv_vtl: Add a per-CPU transition statistics ioctl
To: vdso@mailbox.org
Cc: hargar@linux.microsoft.com, skhan@linuxfoundation.org,
 rdunlap@infradead.org, mhklinux@outlook.com, muislam@microsoft.com,
 ssengar@linux.microsoft.com, anbelski@linux.microsoft.com,
 linux-hyperv@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, corbet@lwn.net, decui@microsoft.com,
 wei.liu@kernel.org, haiyangz@microsoft.com
References: <20261203054302.3544702-1-namjain@linux.microsoft.com>
 <580714666.62719.1796457238593@app.mailbox.org>
Content-Language: en-US
From: Naman Jain <namjain@linux.microsoft.com>
In-Reply-To: <580714666.62719.1796457238593@app.mailbox.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/5/2026 1:23 PM, vdso@mailbox.org wrote:
> Hi Naman,
> 
> I do remember num_vtl0_transitions was shared through a /proc-based interface
> but maybe that part wasn't upstreamed. The new interface is above and beyond
> that by any measure.
> 
> LGTM.
> 
> Signed-off-by: Roman Kisel <vdso@mailbox.org>

Hi Roman,
Thanks for reviewing. Yes, there were couple of challenges in
upstreaming that interface, so we had to move to this new approach.

Would you mind sharing your review on v3 please. I had to solve AI
review comments on this one.

Regards,
Naman

