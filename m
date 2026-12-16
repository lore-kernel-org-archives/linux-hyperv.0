Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400028;
	b=fU1UeYVd7rKKUZd34U0p2MMyJsTsGByyPnwQ68Zwk+DQOFFfF7wfttQPCxStVwCmEkLA
	 FxjF5brGhg1bawBF4P8LNCUbYsQDEbMeLGLmUKkZ3a4VpzcIT8629KgQGMPoDiexkhQqf
	 6gSy+alP7pTGOy0OuKS3vwWm6jxTKdF98i7a52RqA4J16oRy+86rKvNxc7hpB5Q+esmXy
	 lt2qYApG0y2dNtXKKgQyguMJ85TfWrIqXhRAWh3Cj04rHaW5wwVcrdCZpzmqkHU2eLe9W
	 3zcoG5EKWVhj2JLEuKYm4Yd6nNJWBufob14RDhuYAYFbbs3olP3gUwXwToqJLNQ5SFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400028;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=oMj83d0MuxRaaZcZfnUNiXeHa++GNPJk7vCJrQNgcUI=;
	b=CwesgqDl7n2skUj/J+PnA6vF18Q+v64rtvkicOvyqiwRNBqwTc1PWl1cvuLsILMdvZNv
	 onV62wqYBWDQnf5PY1G0+sM5gCeiR44OR4+4HK3jGQuNjKb2zSpsYfXYdw1AMpcrh0eq+
	 YSleSGM85S5KTuCxdvkS3KAJ3ekOGdai00QBXuVFtxNkpXrdGuVScxeAXL78WhtLHfonP
	 nD3pNxYA2CnGgveSeP+Nphu8Zq+WN+9ae2pe43j71TW6sn2wz+DykriL9qua/nzVNQDIv
	 G3oAT+TXNkTqIfWBz03Y7eoABESdCpdU/+/4ZoqJqsGzy50DeXfQ3l7D9v6/hhUgiGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b="KjUBbI/G";
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5D755606A332;
	Wed, 16 Dec 2026 05:47:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D755606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=KjUBbI/G
Received: from [10.95.65.78] (unknown [52.172.102.187])
	by linux.microsoft.com (Postfix) with ESMTPSA id E864220B716D;
	Tue, 15 Dec 2026 21:47:05 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com E864220B716D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797400027;
	bh=oMj83d0MuxRaaZcZfnUNiXeHa++GNPJk7vCJrQNgcUI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=KjUBbI/Gl8GiR9odIe58PrExWpR+zwE53iJVTAPTzH/toDZfvnm1TBOTu1Vq6scu9
	 0m0CRrBww/vaaQHh8AI7gmTlkwNOzDsz0KtOBvzPZNfPWvgVMsIcml87R5Mg9BhWhn
	 W7wwUzPZfCYWft9rVs43ixPRaZRvlt9CqHR+zkF8=
Message-ID: <9e3cae51-69c7-4fd9-b131-7e2c7756aff4@linux.microsoft.com>
Date: Wed, 16 Dec 2026 11:17:03 +0530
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
Subject: Re: [PATCH] mailmap: add entry for Roman Kisel
To: Roman Kisel <vdso@mailbox.org>, akpm@linux-foundation.org,
 linux-kernel@vger.kernel.org
Cc: linux-hyperv@vger.kernel.org
References: <20261216053633.3889036-1-vdso@mailbox.org>
Content-Language: en-US
From: Naman Jain <namjain@linux.microsoft.com>
In-Reply-To: <20261216053633.3889036-1-vdso@mailbox.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/16/2026 11:06 AM, Roman Kisel wrote:
> Map my personal email to my business email (now defunct).
> 
> Signed-off-by: Roman Kisel <vdso@mailbox.org>
> ---
>   .mailmap | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/.mailmap b/.mailmap
> index 3b79640629dd..9716a9900b45 100644
> --- a/.mailmap
> +++ b/.mailmap
> @@ -1066,3 +1066,4 @@ Zhu Yanjun <zyjzyj2000@gmail.com> <yanjunz@nvidia.com>
>   Zijun Hu <zijun.hu@oss.qualcomm.com> <quic_zijuhu@quicinc.com>
>   Zijun Hu <zijun.hu@oss.qualcomm.com> <zijuhu@codeaurora.org>
>   Zijun Hu <zijun_hu@htc.com>
> +Roman Kisel <vdso@mailbox.org> <romank@linux.microsoft.com>

Hi Roman,
The rows are alphabetically sorted in .mailmap, please move this
accordingly.

Feel free to carry my review tag in the next version.

Regards,
Naman
