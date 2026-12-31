Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798699063;
	b=fBiC8aZQZyAKFkzXICt1nm24XefbadbaEG5UpJMqsfDnQ5oGl02CcrvBVOSFgsIKqrkz
	 E7XvwL8/SPa6SvghtvZt/j6Ah1wE8+qIg15KygEkAqmeg3qVtjn44Hn922/H5hTAv58pK
	 xBesfnN0Q+ZQXw5IufKRW03xo3yX0Uh2yHD0sUeunYWo7OtSCLGFsT4h34iBwR90TL9Xh
	 fmNMSKXZOlEeLkrkZrrmhAWKurmEhJiBu4OJXrd3Ab+egk0aAFp8ppTwIbX5HJwFxHDN0
	 +FjE1wBPr4l945BoSSzNSMbxik43BVr/HKr23SL+6pLBdeOSYIKrYKpuHYT9NcydBEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798699063;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Status:X-Spam-Checker-Version;
	bh=ZgoO5euJEg3S0SIqItz49r6cuwxH9du6PUzB5tXVmqI=;
	b=22kSZLQPQ7N17NPY9wl8xPkiW8U/8moP2BL6dVnP9UMamIILf2a+919FvoRwsgyR7i1e
	 dRkqEoly6JeJcIqPhHl0IMZaM2zTM0hcrQ2vaIbD+eHQeIZy8nBBZ62yTDI4Oc2Zkd9yw
	 rQWMpYmUKit/gJD3r5h4IIwRvZU84TBLu7gydDk5QYjxPLzccx2HaOeanqoK0B+vXDUFa
	 VuO769jgY8/Vf3FGPHJIMC3bzqEXQPkNp0Atx+dL3au7a9t/WeG6hsaTG/0wOzdUyC5Dx
	 r9ga7FpkNzRF7fcAQdG36A7fJ6+6QAqut2ZOtctoxjjTbyRS9mifqha9pmi31adt8BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=WrgUPD96;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B1C8C606A685
	for <linux-hyperv@vger.kernel.org>; Thu, 31 Dec 2026 06:37:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1C8C606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=WrgUPD96
Received: from weh-cvm-dev-vm.y50bckvjo0hefgfnzfztsfttff.phxx.internal.cloudapp.net (unknown [20.169.55.37])
	by linux.microsoft.com (Postfix) with ESMTPSA id 2387220B7194;
	Wed, 30 Dec 2026 22:37:36 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 2387220B7194
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1798699056;
	bh=ZgoO5euJEg3S0SIqItz49r6cuwxH9du6PUzB5tXVmqI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=WrgUPD96vCaukuChcrh4ori/U1pomoSNMKlKogSw4L2a+df8vpIfcxRoOPJL/+jwU
	 Lay9IIjzIV/vxtQRNsSf2g2rSrgSgcnuY42e0P8M1Fj8euy6xTyIn0GhKrj018tSQq
	 Pw6A54IxJcfRiXvzcBk8oKJbOp/RiTMHEGp8xrn0=
From: Wei Hu <weh@linux.microsoft.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-hyperv@vger.kernel.org
Subject: Re: [PATCH v9 10/13] mshv: wire SEV-SNP partition ioctls
Date: Thu, 31 Dec 2026 06:37:24 +0000
Message-ID: <mshv-snp-v10-reply-p10-weh@linux.microsoft.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-290234@kernel.org>
References: <20261026141512.2987985-1-weh@linux.microsoft.com> <20261228101345.4087506-1-weh@linux.microsoft.com> <20261228101345.4087506-11-weh@linux.microsoft.com> <sashiko-outbox-290234@kernel.org>
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Thanks for the review.

> - [Medium] mshv: redundant O(N log N) heapsorts and 512 KB alloc in
>   host-access ioctl

V10 removes the second sort of the backing PFNs. The ioctl only
operates on tracked pinned SNP regions, whose PFNs were checked at
admission. Once the GPA sort rejects repeated GPAs, the second sort
can't find another duplicate. The GPA sort still needs its scratch
array. The large-page validation and completion accounting stay in place.

> - [Medium] mshv: 2M host-access ioctl splits 128-page requests into 16
>   hypercalls
> - [Medium] mshv: per-page region lookup and lock churn in
>   mshv_gpfns_to_host_pages()

I timed MSHV_MODIFY_GPA_HOST_ACCESS directly for a permission-release
request on Hyper-V 10.0.29708.1003, separate from launch and teardown.
Each revision completed three maximum-sized requests per mode: 65,536
base pages (256 MiB), with no THP for 4 KiB and verified THP for 2 MiB.
Each 4 KiB request submitted 144 helper batches for 65,536 entries.
Each 2 MiB request submitted 16 helper batches for 128 entries. Those
counts include neither teardown nor internal hypercall retries.

Median v9/v10 ioctl elapsed time was 62.53/37.94 ms for 4 KiB
(61.84-63.01/37.22-38.26 ms) and 58.55/33.88 ms for 2 MiB
(58.54-58.65/33.78-34.09 ms). The bitmap-update loop alone took about
2.7 ms of CPU per request in both modes. Different Linux bases mean
these results don't isolate the effect of removing the sort. They also
don't separately time the page lookup and reference handling. I'll
leave batching, staging, and lookups unchanged in v10.

> - [Medium] mshv: MSHV_PT_ISOLATION_SNP leaves isolation_host_type unset
>   in create_partition

The creation encoding matches the 6.6 and 6.18 Dom0 SNP paths:
isolation_host_type stays zero and isolation_type is SNP. SNP creation
and boot passed with that value on the tested Hyper-V build, so I'll
keep it unchanged.

Thanks,
Wei
