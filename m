Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796245471;
	b=oRsT2+ogbMYiEIasjkhiul1dy9xsAPTBcX5Lcv6vp3lGJ+pdmUpVFX+KM/XtQosNIZGk
	 /f8kR5aJehNHkvwiFv1bv6FmaqyRKbjMNi8HZ0CKiRz3J1X1PFxtAUdAebTUzoKnhbTH0
	 wOO8u7/FFV5IOHjaVOEddA6g+Vme2DPrnfs0HkResy7aeEHgfubUo7N2gBJrOnS1jyXRl
	 VR/LBfJiot+oc62qy+z9ZYcSU1+zJrtlzEjezu41tqfT9XUYAw9TQrRcfRks7BcTQAjlS
	 QV93DxGxtuDvZQdHvJ68SCb28lFDwbVIZj4btssKC90tDGASVn0S6RKuXioWY5Z8xXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IMLxRGXu3w+/9GSWnnMrp200pn3E/CURWnJtjseoowY=;
	b=imvwZZxl9bxvo/c74yrSLN75O6TpQBkoSjSJW02igKCmiI+D4qNF1byL3Gb/zRv74sZM
	 UnBdpmnwFLc775aS7u3cWosHUcEnan/3qSYI48E97ygPQOno7p1B9lFysixvpNTP73oIB
	 Zx9Ozj3flp2qUgbsBfnpeL4NYUgm9nbchzzh+IOSmsckVdWDxS+E1EHWFA08J/nxNanQ8
	 se83RXFKFfKar9i55AJ4Y/FS/Wpfno7a/1Ja7S+lGJCoO0PyxEGLx4AM5WBurqAcfPbi1
	 yEeSm2DB9p2hovbmm02MkhlaOCCIbBM0imRhb6uS1iLQFx5y+kjOnBSJ70HwLE1yhHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=MwnvL670;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17ACE606A6B1
	for <linux-hyperv@vger.kernel.org>; Wed,  2 Dec 2026 21:04:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17ACE606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=MwnvL670
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8b9c51097e2so5559413b3a.1
        for <linux-hyperv@vger.kernel.org>; Wed, 02 Dec 2026 13:04:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796245470; cv=none;
        d=google.com; s=arc-20260327;
        b=sEGe8Fr0x+2CuOMSoTM5DWHc0ZiP8z4sulsw890BLsBng9TFP/YwJkLXbaJ7ta3Qjh
         LiVLcNubHYfmXoOhDzmJv/mhjdONM8XRybcX0t2jaGogG2+9N2uIqoNKqXl+fvsNbD23
         ntpbVOZhhohJGfKCe7SGJfrjkGWtZOl1+0N8aYvmGSyvgHECEldeV2K6bxkIscphU/IC
         Bq5p7/ZqyTMfr/naV03l58I1+Tv46fpD62k/l+YvTqpPVa6rojr2LNq5WzSQr11XQAcf
         p1YdW2fYokgeovZG3fCWkUQDCAFU+kkyj0QFbiVUHD7OQswmvYv0jKRHhvq7ymp0c/fP
         zvXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IMLxRGXu3w+/9GSWnnMrp200pn3E/CURWnJtjseoowY=;
        fh=5bXe/qUQo5Th/Aqq7hd8R2bocQmnLPTdIQhWh5RpC/g=;
        b=ky7VVjEP/5Tv6+BXBWlZhvPUAVUN+Iglwu6CrX323tPG+fAw54x++/OdJLLo67AS7t
         4fYfRMzfSBjESyywNMZF8p1I6sNKUfZqlDulBEkxaymZ0BPMG7Nv2tz+ujQrUfgODVfe
         7X0FEuPJ9LoZ+ODj8Sr5nlNCrVes29+q+4i+PjmAdQffXf64hiJFM1nTtxtZmyvJ8WDN
         V69j7fgp+0LVsGX9i79ldfOViom38PfpCDDvYwvgX0CTDQ9THNOIi/7hOXwrJSJpcaos
         i5Ga4ChHhO3QcdivRNBdECn5T5P4ybX3rb3sJlgEpdJlpUAjpoDMSnLS8kO6GKrmFpaX
         apaA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796245470; x=1796850270; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IMLxRGXu3w+/9GSWnnMrp200pn3E/CURWnJtjseoowY=;
        b=MwnvL670sKYj373CzZlHMU+G2mb0hnDBc+2fXHx+njQp/AaEWHgMkrtrLliz/xruni
         0/y62eBCaXU2PPWECvvy6g8oO5v8Mx1RtT9GK9fgggnYmCKG6fukcdEbVJIOSbFX3ph3
         CfH3ZXHQtjesrfSzP+kBSQLTreFXq5O0xTTc21JhrUWgY7SvZY77hkdJH/++1IGJyDXU
         BOgXfRW3i8CWxuo3LbpkaHOmUePQxrUiPggbcbA97oURe1k97nlTEfUp+9BhyLbD9djo
         rsXWc0+OHsci/hPZA529XlZ+CcI5yWIFbZYysFaKUFs7SfND5KNnXaqayXKSWQx6NB8a
         Bjcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245470; x=1796850270;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IMLxRGXu3w+/9GSWnnMrp200pn3E/CURWnJtjseoowY=;
        b=WokpHDuvaU4fcnoBSAbU2UpdxAuCTqcEJGKMMZ0N2BePtsO0EAGvrho3PTv2XVqugK
         fweT8xNMi4OsXHKGoXU661iVxt3LjzVBOBYd4gqG7aAuqYFkoK6rFyfjSWj3X6svXosT
         YPEAVui0CJ1ctu6SqNSQ61eRyN8rLr945V+4P7Na/lqXuEwDgeE30aK93DUwb0/5qs37
         eW4fb5AWrtU/IkJ0b/HjEW3PNBc0PpMEk23IZBEPc7IlWu65e/e6eHtk45QqfdRUGhNE
         XYAmBr+gPrOHToy+6ozrs0mX+HraSFbjpyj5U2RSmVFyCz8V05knGrxZftHetTEGNYQb
         oN7w==
X-Forwarded-Encrypted: i=1; AL+hErEGyTaLfS4z65FR+guJDA4Jujl25kKE1b6VZX/9sb136081RSF9SNO9gpaCzJjirjQeOwlJgNjinFv8vmE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8hQGB4kFrw7dVSrbV23XzdzcP2PBSPWqMfaPMWaivG4C7QpscS
	Lc05qHrDBI96UQ8sUoq8jh9w7kf+MPaapX5p5B1nQ7cXv13oMZb5jckEUOLvvWyvr49gLyt2vgY
	vAiUF0JyAvej+5+hVFeCRhGNtKMPyGmQSj/JA7PR5
X-Gm-Gg: AZFdTZeNfY4DKF4LpSiSwAebyCT8oa+Fyqufpr9jKbampfAzQNciv3uL9QsyJmYM4Zv
	wAFlWW1NF3FHWVjZlaEqUSWewoeQDrGzg1bfoxZQahEjpabs5LF+JSIbrPXtBCaG8F8IeahI6A7
	D4yShlyP/KsWzH8uV270b7looV/oqihI/eUnFTRnYDdBABtxtyEY5lEd955B236+NLDs82WekCU
	ikb7l+Ox8nSKxYnNgZj+u9z5IHdEpNKS/Ik2IVzfvkpq3kfMTyW2pmR+sqFhT6fXwMSbTjkf9MB
	hTvIJV228LZv5UDlr0u3+qdWLabLGpWyTVN8TnTq314mdomieNliFzVUkgSjbvXScZRTR7VuGBq
	E/PZxevhE9nKDExJB6w5t3X+Brle9543OZIUafE0RB2oUJI8tRtTpg9G9FxsqANdoKIeV
X-Received: by 2002:a05:6a20:7350:b0:3e2:86b6:9bed with SMTP id
 adf61e73a8af0-4014d75e099mr48330500637.57.1796245470203; Wed, 02 Dec 2026
 13:04:30 -0800 (PST)
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124-late-2026-mmap_prepare-v2-0-0b0d99d655f9@kernel.org>
 <20261124-late-2026-mmap_prepare-v2-6-0b0d99d655f9@kernel.org>
 <CAHC9VhSmBBCFSsG8jXm7fKfPEBLY+sSy4mca3-iwMK2H_Niq8w@mail.gmail.com>
 <axAEv-44Uw5tOsBE@gremlin> <20261202084730.7045b3b9b45fa43a89a9d3ca@linux-foundation.org>
In-Reply-To: <20261202084730.7045b3b9b45fa43a89a9d3ca@linux-foundation.org>
From: Paul Moore <paul@paul-moore.com>
Date: Wed, 2 Dec 2026 16:04:18 -0500
X-Gm-Features: Aa3M54o_59D150nMQnrEuYWTzuS8nrfe8JVzNZZqJrjeM4I5-JrZ3Is85RYs30c
Message-ID: <CAHC9VhQGnnoik9ZvD4mVcuvwCXg0pz-FCzP46Ado6bwoO3-i6g@mail.gmail.com>
Subject: Re: [PATCH v2 06/13] selinuxfs: convert mmap hooks to mmap_prepare
To: Andrew Morton <akpm@linux-foundation.org>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Juergen Gross <jgross@suse.com>, 
	Stefano Stabellini <sstabellini@kernel.org>, 
	Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Nicholas Piggin <npiggin@gmail.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, Haiyang Zhang <haiyangz@microsoft.com>, 
	Wei Liu <wei.liu@kernel.org>, Dexuan Cui <decui@microsoft.com>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
	=?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Jarkko Sakkinen <jarkko@kernel.org>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Thomas Gleixner <tglx@kernel.org>, 
	Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, Jan Kara <jack@suse.com>, 
	Stephen Smalley <stephen.smalley.work@gmail.com>, =?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	Joel Stanley <joel@jms.id.au>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Jens Wiklander <jenswi@kernel.org>, 
	Sumit Garg <sumit.garg@kernel.org>, Scott Branden <scott.branden@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Arnd Bergmann <arnd@arndb.de>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Richard Cochran <richardcochran@gmail.com>, 
	David Woodhouse <dwmw2@infradead.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, xen-devel@lists.xenproject.org, 
	linux-kernel@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	kvm@vger.kernel.org, linux-hyperv@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-sgx@vger.kernel.org, 
	selinux@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-arm-msm@vger.kernel.org, 
	op-tee@lists.trustedfirmware.org, netdev@vger.kernel.org, linux-mm@kvack.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 11:47=E2=80=AFAM Andrew Morton <akpm@linux-foundatio=
n.org> wrote:
> On Wed, 2 Dec 2026 11:45:40 +0000 "Lorenzo Stoakes (ARM)" <ljs@kernel.org=
> wrote:
> > On Tue, Dec 01, 2026 at 10:53:18PM -0500, Paul Moore wrote:
> > > On Tue, Nov 24, 2026 at 9:04=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@ke=
rnel.org> wrote:
> > > >
> > > > Move from the deprecated mmap hook to the new mmap_prepare hook for=
 the
> > > > policy and status files.
> > > >
> > > > The policy file only sets VMA flags and operations. The status file=
 remaps
> > > > a single page, so use the PFN remap mmap action to do so.
> > > >
> > > > Acked-by: Paul Moore <paul@paul-moore.com>
> > > > Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> > > > ---
> > > >  security/selinux/selinuxfs.c | 24 +++++++++++-------------
> > > >  1 file changed, 11 insertions(+), 13 deletions(-)
> > >
> > > Similar to the vma_flags_t patch, I didn't see this get picked up so =
I
> > > just merged it into the selinux/dev branch.  If you are merging this
> > > via another route let me know so I can drop it.
> >
> > Andrew's taken it, but I guess similar to vma_flags_t stuff he can drop=
 it so
> > you can keep this in your tree?
> >
> > Andrew?
>
> Yep, I've dropped "selinux: convert VMA flag tests to use vma_flags_t"
> and "selinuxfs: convert mmap hooks to mmap_prepare" "because it was
> merged into selinux/dev".
>
> - assumes that the patches weren't dependent on other things in that
>   series
>
> - assumes that Paul doesn't lose the patch ;) Not a very trusting
>   soul, sorry.
>
> Traditionally when this happens I hang on to the mm.git copy until brooni=
e
> says "duplicate!", just to make sure it's safe.  I'll come up with a
> less disruptive way of doing this check-it-didnt-get-lost thing.

I'm sure Andrew sent an email when he merged the patches into his
tree, but I didn't see any comments in the patchwork series saying
they had been picked up so I merged them last night while trying to
make a dent in the review backlog.  My apologies for the confusion.

Regardless, both are now in the selinux/dev branch and will be sent up
to Linus during the next merge window.  Please note the small tweak to
the selinuxfs/mmap patch's subject line.

7826de2fcd50 selinux: convert selinuxfs mmap hooks to mmap_prepare
cae5ac463902 selinux: convert VMA flag tests to use vma_flags_t

--=20
paul-moore.com
