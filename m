Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798812962;
	b=sQymgSDQlLV077/7j+9S0u1CuwcpA9jMcDdqMviPvK1uQWaYTazjdzPXmYXB9Pa/ydr6
	 56Jka/LDo++MRkKGU/RBqiL/cyi25UcroGqR9ekftOcEAd3MeaWBCrjdHCEUYuoCQfOcl
	 pojBfe8Uw4FfLNaOEUT0BClfAoMJfOpj/wK1S/CDzTnbAw865pFPPBSC98jxjtNlmPY6d
	 UJWahZzMxGT3WVQty2/SRTQqARnVLMyBsX9gkhX9b4vivBYTyPNsDktSGlyqEB4GT2DEe
	 CCMj1oxASAIBlHR96DNBjxaqQsLlXj/Tm2DJ9iviLJ6Iz0TuV/7cyAV5du+bL68bTjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798812962;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Cc:References:Subject:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=ZtfJ4Vz/Vh1ugY4auTHTHm/1HSROzNGzEH/RgALxMmI=;
	b=NcSh/yjynP/Vz80iAepJ+f61wfcQjR5sanYXW1BX6RynbdLosDlwYfUxmDNEQxxwrb/l
	 bnHIluJIe4/GMu+kkj8inyG9ysUvT/nER172GJzqstwe1lzJ7Tt2Z6GptLI4boaW3NR2k
	 QUXTUp7Z8dzldJNjdEEt5DDOhiXiNvZZLeAMZbIzHCS5moKnu7HBTv76k8h7HB2AJNw42
	 Tbflf5031g2YMnYYXM5GCixfSehAZHyYTapWsBOQp5Zq89gohtXr4s3JDfZC/TPiwmB7q
	 4Mo9QcIUI+/knNoxCCqZoBEqwgPRCeiX1d7Oyb4CE0q9eWPNb2072BrBKpg+ObjKNRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=u2THBWis;
	arc=none smtp.remote-ip=212.227.17.12
Received: from mout.web.de (mout.web.de [212.227.17.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D70FD606A31F
	for <linux-hyperv@vger.kernel.org>; Fri,  1 Jan 2027 14:16:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D70FD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=u2THBWis
DKIM2-Signature:  i=1; m=1; t=1798812953;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGxpbnV4LWh5cGVydkB2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:h6nxCeQ/1jOrHhVMmQ6RoC3bme1F
   ijknHs3eDsWpAaXtd3uuEGdHhDrTRFzL+cZS+TzPYoOvn6M5QrUYowD8DRdWIcsk2B1UU8uxtYY
   X401vfmRnAPcBuc2oWMCkecYhQDIan7uOnXASQWPPhBe9/hyOXNXPzfV5IGgaC89SFIyKL9SemN
   XXgjfQMFhCR0q3kEbFs7KJVmdCx+2dZOoMrGQ7nEsQuIMZ4j2/QhAA0BzN40uilcYK6olY2xmPc
   b6bFS80raWCViDqPL2eY6WQcbjbHfPuqtz5abBd/AnD9DaE9nKZ4V2y5Vp1RFQfVxe2783qx/8I
   RidRLF95iVJbKg==;
Message-Instance:  m=1;
 h=sha256:
   FHhQUmqGquRq6Bg08d25gE5Y4G2dbPg2YhtoYUiYbr0=:
   MU/QWT/tUeq2Q4pB0x0YyvhtfyBlvgaJQohVYhtqntQ=,
  sha512:
   nX8+9lA8/2DZ18XItgBXR1mV2eYNkHbisq9ayrXZNMK0iRhlRtHGZcsro0CyGze80kYDQvAGlySeeLDj8DMafQ==:
   cB+VGAj66n4yoQzJMuh5XQ4lCvDVR1kQpbLmbRnZXRGFt+n2GLtPcpgwwVYH9T2Kj/aqAcUe29O14QfaiBGnOg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1798812917; x=1799417717; i=markus.elfring@web.de;
	bh=ZtfJ4Vz/Vh1ugY4auTHTHm/1HSROzNGzEH/RgALxMmI=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=u2THBWisNEaxM7yu1PWjVbSUjiwa2kBwncjGiMjLPYER5NlWi7SbTcHyiU6YDiJE
	 PpuaYZgYpxLxBeLSFbI5HHfh2Zcvwg19MEZtI25HuVe6zcOzCl7Dc2zVG68UTEi47
	 21L8IpmveyNmLcET6PcazN6WIpgGe4XJkjcdFjubQnZMnic9EpAHSW8mJ4NRuNyYA
	 178WftaCz0s5GtvQZ0spQ8hCnkeYQjlqISCVp7kG3vOi63IsgqrxJoGz2sohZtmuL
	 WStJAXtOK22FWwylngapSSVOosoA7CgEIDfscBVQ0GKTfuoaOrSeoMV2Mt9aQ8LrW
	 0LWMVRXZq3BksDGQGw==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb105
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1N4627-1yRFnp3zOr-016eRR; Fri, 01
 Jan 2027 15:15:17 +0100
Message-ID: <be429fbb-7289-4ee0-a2f2-3795578ec3d8@web.de>
Date: Fri, 1 Jan 2027 15:15:06 +0100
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
To: Tristan Madani <tristan@talencesecurity.com>,
 linux-hyperv@vger.kernel.org, Allen Pais <apais@linux.microsoft.com>,
 Dexuan Cui <decui@microsoft.com>, Haiyang Zhang <haiyangz@microsoft.com>,
 Hamza Mahfooz <hamza@kernel.org>, Naman Jain <namjain@linux.microsoft.com>,
 Saurabh Sengar <ssengar@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>
Cc: Tristan Madani <tristmd@gmail.com>, stable@vger.kernel.org,
 LKML <linux-kernel@vger.kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
References: <20270101102355.1971008-3-tristmd@gmail.com>
Subject: Re: [PATCH v2 2/2] Drivers: hv: hv_balloon: only free ballooned pages
 on unballoon
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20270101102355.1971008-3-tristmd@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:kxYvHQnXB66Vz+7662USrldLJoJCQoekT3bHnhZ81DiRwEih0xm
 hQPCjtMImlk3Cm/YqothLl77byPqvdPKGwSGZNnPZVz2b0nWFQCcLSViT3cTm0aTl9iPq7p
 2VJAqDaSjsWPhdnlXkSsQWNDCdYRZd5mIIZQugqCH25rbOoYPc6b8z/1zyrty8BUnrAQKv4
 446x7Z+qtR2aXwhRwujlg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:2uD1PaInQ+g=;AaZmse7nfgyZ1SpBz5SIpa+d45M
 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

=E2=80=A6
> +++ b/drivers/hv/hv_balloon.c
=E2=80=A6
> +static bool free_balloon_pages(struct hv_dynmem_device *dm,
>  			       union dm_mem_page_range *range_array)
>  {
=E2=80=A6
> +		spin_lock_irqsave(&dm->ha_lock, flags);
> +		ballooned =3D PageOffline(pg) &&
> +			    page_private(pg) =3D=3D HV_BALLOON_PAGE_TAG;
> +		if (ballooned) {
=E2=80=A6
> +		}
> +		spin_unlock_irqrestore(&dm->ha_lock, flags);
=E2=80=A6

Would you become interested to apply a macro call like =E2=80=9Cscoped_gua=
rd(spinlock_irqsave, &dm->ha_lock)=E2=80=9D?
https://elixir.bootlin.com/linux/v7.4/source/include/linux/spinlock.h#L642=
-L645

Regards,
Markus
