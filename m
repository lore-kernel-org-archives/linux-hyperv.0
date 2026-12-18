Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797564111;
	b=BE2MaBkJJjXINpW9XyHd9mpnMyK3sQdpHuRpWv/BQOiNEZ+q8VVUbOIo9/4nmTQ0R0M+
	 x2rutF+vVapf4AM2BPe7//4BKKHNB6kC3tPJMvMBwuLBY/DAjTsN8BrFElxDAYNUahsL3
	 4qiOkGmoh/4nVxfcXknNhcPbmBurLRewHd5MEniMr2qLfGBtwVE9vlR1ELDMzG76wYkIH
	 xaslBLsbImSLJnwB4EJizpTDUyhHLJ8DTFsUYEdA+nJ93iiQ+FEqZQuzB7QYsH/apipla
	 mOMEtaOsDNH32cQbVibtOpqvOZDMKxMdS7iiA3JUL1M8C0JsXOgn9rfYB+TptkzpDJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JK6hNZ5vGSm0ZLrde4Ecg/9HrKu8ajRdT90K+AfeB80=;
	b=Ip6MLhNCp5JHbSnG3pYnguuQPIfTuGEYT/2dZIKIZumMaYWMMHowF7HTqC4ViaONuCKO
	 6jjB9hVn9QtEs+D3oCnur+Pan8uuEFL0yt6tJiHEIAiWWgS4uWnSbQ7QEJw0i/HbnkmJT
	 mwcjcnaUlxtIkllWSy1HOaHdYnOFtb5O7WNXIHRdjMDclQoqA0iZpd8BZbGuPjWY+FWp6
	 ue575GLRrJdQLWHJX3tWO4yPQqzPeDT2qgrdm8Gl+nWCT7OBQ+rkyxRgMXYsg1/kIgtt5
	 bNwJyXK+jg8D7dA0W4qLN/bjJAQobQh52SIhNIeib6E4Ppo/8n/d1dVzBE8tAvuyRQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NDNgda5R;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24B4C606A338
	for <linux-hyperv@vger.kernel.org>; Fri, 18 Dec 2026 03:21:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24B4C606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NDNgda5R
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-387486ad5abso2538824eec.0
        for <linux-hyperv@vger.kernel.org>; Thu, 17 Dec 2026 19:21:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797564110; cv=none;
        d=google.com; s=arc-20260327;
        b=LIQDFhnFVQ6D5p9uqHHLHLxDsM11IrpyB2PXExRwwQQL6ZFJ6Ho2zypuA2q639Kx0s
         XT7BADgjge4Jv/oFBUypX2YPiMvq/or4+Uuj4Vd+e6v5fVCG3jE6vIHk967+NQ6fi4ln
         D0Jo5DRH/rhLfFcX3m7OnQ18IOQM4Nmp48IE36DnWKzcAZ3tUFaBXhQlC6p6Km8XmRLK
         Qq4p9cs0iWKZy2BPfP8GdQD16uYdlGqTYYJYiTe1p0Etvc16mzSy673BaFHQzBp50QAk
         yaNj1NUBLtpNIhrTnbRibnXqGTH14FKv71+QKhtjvxRRGe/Fk4dNZhdkpbLl3LjF5w3y
         MicQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JK6hNZ5vGSm0ZLrde4Ecg/9HrKu8ajRdT90K+AfeB80=;
        fh=QGOfyCsM5RSefJx24Mw785sk6bgLejme6V4e3UzyRf0=;
        b=pmojqDKUj0keiUIA2QspEMfGyBw6WX+667ICvf3VHKghoRiU3bM1czjPXNXmGVLKwq
         FWlVqK5ho5CfjCeCFoph+H0NpTdp/y0XoTWcoGgbpw9LT38PI7JIbIkE2YA6NVRGvBDw
         ZAbIhwp2Vk/IhLHyBzVb/OifY4TjgqPW0sCGnN4oH0dJ+gYzzd/qOU3/03mTgif0OKnA
         jdOlTCy9EA7BEy5E2xEMmst2Za7m4039LZfci6tmXNdvdtQ7NcA7IVBF6SBKGQYp/am/
         s+aPkPsqCy1FXgoi+liqw/fc0xh8VZzTuj7nt8u4WaUiw/3I17iDdMQLI3ehbmRab6jz
         gA3A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797564110; x=1798168910; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JK6hNZ5vGSm0ZLrde4Ecg/9HrKu8ajRdT90K+AfeB80=;
        b=NDNgda5RIfH9/IzWFXNjpYK+w+mRgePifaJoHysEzMxjsWPTgDgAPobVl5Uo+X6OZg
         1gh6hTmPrU++YXC1D5nrGU4p3jW+OzuOUooJz080VnVlNDbo68GHjsk6yPtb/H8tshCY
         7LBynqxfRQ/Vh9dUUHMhcGTyVKxQFgxh84CQeHdosoevkhfi3ZSVj5NH9i1CfBuxQTMj
         LChdW4Q2+AzeY1LQ5ctrMFM5ShIIENalqrcaG30oM4lpJj7f6p0r/fhgHqn20ONMM6E6
         NzOQpot7FvnkxD44Apfj5t79Tk3O/y2CnFG1qKIt/LNHloWk97CKlbO6PtGPoLTd0DX+
         1ppw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797564110; x=1798168910;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JK6hNZ5vGSm0ZLrde4Ecg/9HrKu8ajRdT90K+AfeB80=;
        b=oLZVXXT2KF3nLOH0ljapVmymH+p95+yDSZOYyF/5DrJRbwmJLxlbUTHncnS5CGbaGq
         LzuVBOu5StNTyQ7bItSiAyry6Cq0pVK2kvNqbROQXSzaf8Spsinbe/PdzJrbhdFH3cdw
         ZFDkB0QPxS/xroA+f28c+nICWqUeBkqesx2vEohtiiOu989BWyh3Yv0uiMJBgwf9anJM
         qPN+dW/b11tWtebKziORYaRmGBls6YCrsGG1W+8H1y8oJbytHv5Rnw0YdhYOH8TfWkdq
         XLQsC/0xZjR8cG7fE4cxZbK8O/ic2fh4asAEcraAgpXlYijAUXAFSNy4bW8EGwJ5fM4m
         CfHA==
X-Forwarded-Encrypted: i=1; AL+hErEkAucecBQ1OwuRGTVyQYdqyANuQsxFtv2lo95nS1EY91pG/krszxpVDAmEr/zNcwnQFoqvL1vhA+pOFBY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGi+DrI8I1yjrVSl1yHi8TPYM0BFXI8nqfHIOZlvaNlbEge2M05
	mNvL/aJyRBR0PwfmPcc7DRJVPxSQCILkxUHnVYUnHIkY8MbH9uNvjC8s7MtIVdMj2uBL6s0c3uo
	6VvlxhKKZmsHIJ6xMEHw2pyN0vUxcWKs=
X-Gm-Gg: AZFdTZfm5ntMH1s1+D7/pwDzyOgf9lXrljgRxrtds4zV85Nye9w7dABgrFD8ARL00JI
	0ZPEtVxrzXQLaZ2Fx9Xmlya90MNEiTeGhnb3N/RuDNvoVgqU3imd5c36+uLoJPl0FQLIOdNEhCv
	HtHvuaLCP95uJdrmveVMAgTRSC9/XxuFYmIFaV/YevolckV6RNmShQ6rtO38e5y4t39DpmeLzPX
	jSKGqq6A2xn1nH9FSphg0BDOonqFAPMqKFIZoVl6aCULqwpkjEBn0bj47+7JCUwmqMnHiuCZJpg
	yCNNxG2Ds3Ncrcj/0atMu98XTwg/oGe3LHZwsz2GvZl5gA3kR5/qvvxSgncxocMNQHssut+Zwvi
	sn2w/WDDpaB3slrK4piEO+Z7uNvbR3nutWb465wbv1YrAr6Wvhwf8JqTkwiGPFTz4R+qJ3byq+V
	11
X-Received: by 2002:a05:7301:e22:b0:387:43db:4d6 with SMTP id
 5a478bee46e88-38a84d4023bmr994843eec.5.1797564110060; Thu, 17 Dec 2026
 19:21:50 -0800 (PST)
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208153708.130491-1-tiala@microsoft.com> <179748894334.62896.6855413115132089696.b4-reply@b4>
In-Reply-To: <179748894334.62896.6855413115132089696.b4-reply@b4>
From: Tianyu Lan <ltykernel@gmail.com>
Date: Fri, 18 Dec 2026 11:21:34 +0800
X-Gm-Features: Aa3M54rFGRTx0C7Pmq9cBAaeqEP5G5XKZRSp1NdN7WwTwIGER78E3ufFklIwEgM
Message-ID: <CAMvTesC2mWkyf9oJCrgF8ogvDi85HVt-P0xxc095TqO1NTSgKQ@mail.gmail.com>
Subject: Re: [RFC PATCH 1/1] PCI: hv: Keep MSIX table decrypted in the CoCo VM
To: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Cc: bhelgaas@google.com, haiyangz@microsoft.com, wei.liu@kernel.org, 
	decui@microsoft.com, lpieralisi@kernel.org, kwilczynski@kernel.org, 
	mani@kernel.org, robh@kernel.org, Tianyu Lan <tiala@microsoft.com>, 
	linux-hyperv@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-pci@vger.kernel.org, mhklinux@outlook.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 2:29=E2=80=AFPM Manivannan Sadhasivam
<manivannan.sadhasivam@oss.qualcomm.com> wrote:
>
> On 2026-12-08 23:37 +0800, Tianyu Lan wrote:
> > MSIX table should be decrypted in the CoCo and hypervisor
> > may get guest interrupt information to emulate
> > interrupt deliver.
> >
> > MSIX table locates in the PCI Bar and these MMIOs are mapped
> > as decrypted now in the CoCo VM. PCI device with T-Disp support
> > in CoCo VM may support decrypted MMIO and so the MSIX also may
> > be mapped as decrypted in the MSI core code.
> >
> > To keep MSIX table to be mapped as decrypted in T-Disp case, remap
> > the table in PCI Hyper-V driver and T-Disp capability check will be
> > added in the future.
>
> No sob? Please read Documentation/process/submitting-patches.rst
>
> - Mani

Hi Manivannan:
     Thanks for your review. Will add in the next version.


--=20
Thanks
Tianyu Lan
