Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796068312;
	b=cxqYSkhmma5raHoktHNE6Z/L8v1vySDCqyPkyANo7PwVzMio+icsKEqpoFQAD3+OQd70
	 aTOoJdXNhzwVyRvJTIEwXMd5r3bGTi/M/ZEmt/hQKkyRvJK5qIiAaq0fJ0tvROBb4NywO
	 B8afuLbbVr2qnjquXybDMomXhDYC1A32qKuMx9e+TtEc7Te5MThAeWLiW6X14cV1tBE5w
	 lr+mJl9AfGwABM74kF9MOvJKR9wgzYemWGrV3OXiGXcBAozMeRXJw0kqYZOgFP+3qxr2J
	 /CgU/9OfItZmsh/oteucBCPhrYX8QTs2Lg3OHttmGu7iZVfqbn6yq8BUQw9HNRXlYUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068312;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=PqRqhGEKHMdQ44qLOulOBfRkfVeGJJZ4KYHXJhup0JY=;
	b=ldBgmAQ1HQB7ya5lvlppkQDMAE4j14H54GOWxmagOVgRL4hPaCs9zOcU5rrJ8TbF3NW6
	 iJ/p0YDIvIpn1mrZnHo30BttxFQazTiAoVI9sZjMXW1eHfEhahT5PsDRLBjsWydnG1NZy
	 Bjq7j8alOUye86lOil0uivq9/F+GluTkE+Ka7yWpQQtgJ8Ny2VjIX7Q5EfqEsrjYKNP3n
	 nn79pLqRbDQQq3getvkCV1bcr6t4rWgNJzuTzbvIhI3lvdYkSCRs/Uk4v6T9UNLefxLYc
	 Nrj+Y3bwVItmbQ5YWIm8vFOZAnJCl6Cd73HREnYkvilYm9O4C5Vz8GZPI2ZqptcZKdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=R4uvknFE;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FC43606A329
	for <linux-hyperv@vger.kernel.org>; Mon, 30 Nov 2026 19:51:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FC43606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=R4uvknFE
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so143338a91.0
        for <linux-hyperv@vger.kernel.org>; Mon, 30 Nov 2026 11:51:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796068311; x=1796673111;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PqRqhGEKHMdQ44qLOulOBfRkfVeGJJZ4KYHXJhup0JY=;
        b=no1U8Ag3869qHgayGei8aHH54oOM/qs+v1OC9tx9mQbOw8xnG5ah9XLxTAFca9Telo
         HJy8gTkKnUYWKiuacsJIbS6CCFAWQceo6ChYkaXcFW1goVGPJcJ+iDI/EgkT/OCkeq8F
         8oJOpFA9CtuByeJuEy3koBpMoEkouonH0w3MB8VjrnDBAJ0rUvTPcem4Hye+5TJjGjwz
         NxW95a2uZfD4tv2g327i85ypGFYqflQs0c6b6Xko5H+7HidvErgQDpBG1bwbvgdxh28w
         Sz5DgG0CwP4jl6KBdhuSXniE4LM8Tk6R6FOrSsZJZiDs2nHgS2zHW8bCxYCPYGdVYv9i
         dzqw==
X-Forwarded-Encrypted: i=1; AL+hErEtV4d3t5zGJkeMqeVUETb0k20Izys3u4n8pBYqueE/6k10BYC7YFmnYxEPwwYbEY8htbS0dIPKUqqbb6c=@vger.kernel.org
X-Gm-Message-State: APuU4Z8zl2jylZRR3zvCb3mEpErGvO44uLHv89jwsa/putIRA4WWXt57
	zSWxbzw2KHv/EVOKkGGfDg7XTk74Kgn5AMCiu+NkMpbU7VQuA98pf59SRruH5USU1wejEmIYJrK
	nRG/EWfJuKQm4QN5O1pnByuVMB14zeUVys0RxDhA557jy2RmAAJAfgmkPM4a8tJfxGzE4/BI9tS
	fJFKb2gXVVir8zUZen50pty3uSXGP4N6bKLqQzX2EwquG/g/sv7srKc2Ix+LlplB12k6pbU9X19
	JkREn4UH8KHa2Fi
X-Gm-Gg: AZFdTZfZlPkzbOfFWfBeXMkp9P6gsAeiVoMPYsyrBldKkA2G1qReIxnFbk0Nh+TSVX6
	a6H5OpfVr+Fa9+z64QHaJ/pqECiuIXDujTsaT8dnr0tn3vYa4NdANz+80FYHQo86RzFNYl4x40/
	PsuqHEurJqw6nuhRMIQQm7e8QDKdBkFiIMCTzsDkF57kg2m8qYIO1wCoGku17vRQBve0mNSJHFl
	cS/Xrm6V0COQE93fu5WuLFv6C+XMQZqYpBq4jqdgBI4g83hjkCOj89bmuhl2Ie9ytxIksrA56Zg
	LIEVPjWTYLt8l7eiO01jYMdgj3cb9ozvcjIv95rMZPcR5DcvDEM+85hj13Ph4V7fMl+8HhOeWvM
	MHFmGwJMSWeNtm6BNW5Pjfr+zV7UNDLMdx91PrArgwvurT4fc2CrW2LxyZDQb653Fl4iUaZZvXU
	IDYIUhNXHqAsgD1Kjl8Ru72tSaPVXju34kEwM=
X-Received: by 2002:a17:90b:3cc7:b0:3b3:c6b1:2277 with SMTP id 98e67ed59e1d1-3b41c93cdc8mr24213538a91.32.1796068311369;
        Mon, 30 Nov 2026 11:51:51 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b420017844sm9460387a91.3.2026.11.30.11.51.50
        for <linux-hyperv@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 30 Nov 2026 11:51:51 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-lf1-f69.google.com with SMTP id 2adb3069b0e04-5c161813a6fso3909886e87.3
        for <linux-hyperv@vger.kernel.org>; Mon, 30 Nov 2026 11:51:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796068309; x=1796673109; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PqRqhGEKHMdQ44qLOulOBfRkfVeGJJZ4KYHXJhup0JY=;
        b=R4uvknFE/UM0VXnenqeXt0OSZdCm4g8CRcVr+0M4NtffDZkubiuvlZmhpdn3jWEf3j
         R5y9L5tWxQ6O2lFU2NzXSbdUlRDvYLFI7dVV51bUqK3sMWGjJq6xzem+uEfcQTEFB8w1
         xZ0KkGmyQWECf8hUD7KiqtK4xktHFMD58q+6w=
X-Forwarded-Encrypted: i=1; AL+hErFr4FtYBwNf1VlVhvY9DDjNnH0J8cqHr1RK8QRpTiaOUBhYxPgfz0exVE03A7DeaDH77Wb0SgNFBmuhjTI=@vger.kernel.org
X-Received: by 2002:a05:6512:3baa:b0:5c0:169:2787 with SMTP id 2adb3069b0e04-5c1bc806f97mr10270187e87.14.1796068308473;
        Mon, 30 Nov 2026 11:51:48 -0800 (PST)
X-Received: by 2002:a05:6512:3baa:b0:5c0:169:2787 with SMTP id
 2adb3069b0e04-5c1bc806f97mr10270149e87.14.1796068307994; Mon, 30 Nov 2026
 11:51:47 -0800 (PST)
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127152730.99319-1-dwmw2@infradead.org> <20261127152730.99319-3-dwmw2@infradead.org>
 <CABQX2QOCgjK6iBWhetqYELxecJVERUp9=2k3aCeXeH4e+2QcCA@mail.gmail.com> <f8048aeb500567332c8b434bc695996eca764dc9.camel@infradead.org>
In-Reply-To: <f8048aeb500567332c8b434bc695996eca764dc9.camel@infradead.org>
From: Zack Rusin <zack.rusin@broadcom.com>
Date: Mon, 30 Nov 2026 14:51:35 -0500
X-Gm-Features: Aa3M54oGO3Viar70BzIpiaR74F-bM1DiCTYwHcSc9jhw41TZLAJ-QEQbX8Zo5mE
Message-ID: <CABQX2QPxMBJ6jT6t+sWOZCyia-fNaBf2YnEubr_=x97QCo6ngQ@mail.gmail.com>
Subject: Re: [PATCH v3 02/15] KVM: Define what completing an exit does with
 its instruction
To: David Woodhouse <dwmw2@infradead.org>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-hyperv@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, Paolo Bonzini <pbonzini@redhat.com>, 
	Sean Christopherson <seanjc@google.com>, Vitaly Kuznetsov <vkuznets@redhat.com>, 
	Marcelo Tosatti <mtosatti@redhat.com>, Joerg Roedel <joro@8bytes.org>, 
	Tom Lendacky <thomas.lendacky@amd.com>, 
	James Bottomley <James.Bottomley@hansenpartnership.com>, 
	Thara Gopinath <tgopinath@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>, 
	Michael Kelley <mhklinux@outlook.com>, Nicolas Saenz Julienne <nsaenz@amazon.com>, 
	Nikolas Wipper <nik.wipper@gmx.de>, Mushahid Hussain <hmushi@amazon.co.uk>, 
	Sriram Nambakam <snambakam@linux.microsoft.com>, Doug Covelli <doug.covelli@broadcom.com>, 
	Jim Mattson <jmattson@google.com>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	"H . Peter Anvin" <hpa@zytor.com>, Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Paul Durrant <paul@xen.org>, Xin Li <xin@zytor.com>, 
	Francesco Lavra <flavra@baylibre.com>, =?UTF-8?B?UmFkaW0gS3LEjW3DocWZ?= <rkrcmar@ventanamicro.com>, 
	Liran Alon <liran.alon@oracle.com>, Arbel Moshe <arbel.moshe@oracle.com>
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="0000000000008fcf7e066183bd1f"

--0000000000008fcf7e066183bd1f
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 1:42=E2=80=AFPM David Woodhouse <dwmw2@infradead.or=
g> wrote:
> On Mon, 2026-11-30 at 12:23 -0500, Zack Rusin wrote:
> > On Fri, Nov 27, 2026 at 10:27=E2=80=AFAM David Woodhouse <dwmw2@infrade=
ad.org> wrote:
> > >
> > > From: David Woodhouse <dwmw@amazon.co.uk>
> > >
> > > The KVM_RUN after an exit which left an instruction to complete retir=
es
> > > that instruction.  Only MSR exits offer anything else: their 'error'
> > > byte asks for #GP instead.
> > >
> > > Define one set of values for such exits: complete the instruction,
> > > inject #GP or #UD at it, or do nothing and resume the guest as
> > > userspace left it.  Add the x86 helper which acts on them; a guest wi=
th
> > > protected state can only have the instruction completed.  No exit tak=
es
> > > them yet.
> > >
> > > Signed-off-by: David Woodhouse <dwmw@amazon.co.uk>
> > > ---
> > >  Documentation/virt/kvm/api.rst | 50 ++++++++++++++++++++++++++++++++=
++
> > >  arch/x86/kvm/x86.h             | 32 ++++++++++++++++++++++
> > >  include/uapi/linux/kvm.h       |  9 ++++++
> > >  3 files changed, 91 insertions(+)
> > >
> > > diff --git a/Documentation/virt/kvm/api.rst b/Documentation/virt/kvm/=
api.rst
> > > index e95c9cda085d..d15dddd79e5b 100644
> > > --- a/Documentation/virt/kvm/api.rst
> > > +++ b/Documentation/virt/kvm/api.rst
> > > @@ -6976,6 +6976,56 @@ to the byte array.
> > >        to complete pending operations without allowing any further in=
structions
> > >        to be executed.
> > >
> > > +.. _kvm_insn_action:
> > > +
> > > +Some exits which need completion let userspace choose what the
> > > +completion does with the guest instruction that caused the exit.  Th=
eir
> > > +descriptions say which field takes the choice, and when.  The values=
 are
> > > +the same for all of them::
> > > +
> > > +  #define KVM_INSN_COMPLETE    0
> > > +  #define KVM_INSN_GP          1
> > > +  #define KVM_INSN_UD          2
> > > +  #define KVM_INSN_RESUME      3
> > > +
> > > +KVM_INSN_COMPLETE
> > > +  The instruction completes: KVM writes its result, if it has one, a=
nd
> > > +  retires it, i.e. moves RIP past it, clears RFLAGS.RF and the inter=
rupt
> > > +  shadow, and honours single-stepping.  KVM sets the field to this. =
 RIP
> > > +  must still point at the instruction, and RFLAGS be as the exit lef=
t
> > > +  it: userspace which changes either retires the instruction itself,
> > > +  with KVM_INSN_RESUME.
> >
> > Our userspace returns arithmetic flags as part of the hypercall
> > result: a successful VMware hypercall through VMCALL returns with them
> > cleared.  Could KVM_INSN_COMPLETE allow userspace to update the
> > arithmetic flags that an exit defines as outputs?
>
> Yes, I suppose so. Although I think we're inconsistent about that,
> aren't we? For most exits kvm_skip_emulated_instruction() will consume
> what userspace sets, but if the exit is raised from the *emulator* it
> doesn't. Should we fix the latter? Or just keep quiet about it and let
> it continue to be inconsistent?

Right, I'm not exactly on home turf here but it seems to me that when
KVM completes an emulated MSR or register-write exit, it writes back
the decoded next RIP and the emulator's saved RFLAGS. Neither exit
defines arithmetic flags as outputs, and the hypercall exits don't use
that path, so I'd leave the emulator alone here.

> I think I can fix the Hyper-V exit to check the RIP, perhaps only under
> the new CAP as it's strictly an API change?

Gating the RIP check on KVM_HYPERV_HCALL_RET makes sense to me. If
userspace moves RIP today, VMX advances the new RIP by the instruction
length, while SVM can use the NextRIP saved at the exit.  KVM still
writes the hypercall result on both.

> > > +
> > > +KVM_INSN_GP, KVM_INSN_UD
> > > +  The instruction faults: KVM injects #GP with a zero error code, or
> > > +  #UD, and RIP stays at the instruction.  Every exit which takes the=
se
> > > +  values takes both; userspace chooses the one which the CPU would r=
aise
> > > +  for the instruction.
> > > +
> > > +KVM_INSN_RESUME
> > > +  KVM does nothing for the instruction.  It writes no result and inj=
ects
> > > +  nothing, and the guest resumes from its state as userspace left it=
.
> > > +  The instruction has not retired, so the interrupt shadow and RFLAG=
S.RF
> > > +  stay as they are and no single-step trap is raised, neither a #DB =
for
> > > +  the guest nor KVM_EXIT_DEBUG.  What the guest sees is up to usersp=
ace:
> > > +
> > > +  - with an exception queued by KVM_SET_VCPU_EVENTS, the guest takes=
 the
> > > +    exception at the instruction;
> >
> > One thing I'd mention is that queuing a pending exception requires
> > enabling KVM_CAP_EXCEPTION_PAYLOAD and setting
> > KVM_VCPUEVENT_VALID_PAYLOAD.  afaict later KVM_SET_REGS clears the
> > pending exception, so userspace has to write the registers first, or
> > mark REGS and EVENTS dirty on the same KVM_RUN.
>
> Makes sense. How about this:
> https://git.infradead.org/users/dwmw2/linux.git/blob/exit-insn-v4:/Docume=
ntation/virt/kvm/api.rst#l7075

Looks great, thanks. Just wondering now, should we also mention that
exception.pending requires enabling KVM_CAP_EXCEPTION_PAYLOAD and
setting KVM_VCPUEVENT_VALID_PAYLOAD or is that obvious?

z

--0000000000008fcf7e066183bd1f
Content-Type: application/pkcs7-signature; name="smime.p7s"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="smime.p7s"
Content-Description: S/MIME Cryptographic Signature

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
xdExxGNLq9uxbP924CHmyEC4CbxC51I9mrAXPS9lHdlU6xAddGvOsgF70Bl9qdvgqAzj1EpTpjqu
U64W+0sU72yqJX/gmuisptReYZIRQz6Pycuv0o1F6x8Q1ZABN/MYRSNGjuoNo4dwWnjiLlAUUBBs
/2Rq/kW1NPtxWyYb2m/6a9T+JXOO4EG9g65Va3bk1hg6QDZhrL1jSlov0AjpAl3PYyONtYcNPfvS
QOAqrLQIhWcCl/shEIMZ1qxZlnYGH4cCAwEAAaOCAdswggHXMA4GA1UdDwEB/wQEAwIFoDAMBgNV
HRMBAf8EAjAAMIGTBggrBgEFBQcBAQSBhjCBgzBGBggrBgEFBQcwAoY6aHR0cDovL3NlY3VyZS5n
bG9iYWxzaWduLmNvbS9jYWNlcnQvZ3NnY2NyNnNtaW1lY2EyMDIzLmNydDA5BggrBgEFBQcwAYYt
aHR0cDovL29jc3AuZ2xvYmFsc2lnbi5jb20vZ3NnY2NyNnNtaW1lY2EyMDIzMGUGA1UdIAReMFww
CQYHZ4EMAQUDAzALBgkrBgEEAaAyASgwQgYKKwYBBAGgMgoDAjA0MDIGCCsGAQUFBwIBFiZodHRw
czovL3d3dy5nbG9iYWxzaWduLmNvbS9yZXBvc2l0b3J5LzBBBgNVHR8EOjA4MDagNKAyhjBodHRw
Oi8vY3JsLmdsb2JhbHNpZ24uY29tL2dzZ2NjcjZzbWltZWNhMjAyMy5jcmwwIgYDVR0RBBswGYEX
emFjay5ydXNpbkBicm9hZGNvbS5jb20wEwYDVR0lBAwwCgYIKwYBBQUHAwQwHwYDVR0jBBgwFoAU
ACk2nlx6ug+vLVAt26AjhRiwoJIwHQYDVR0OBBYEFI+Az1XxL634aylecqemNI8B3e1QMA0GCSqG
SIb3DQEBCwUAA4ICAQCnVvUwRitxjbMAX/hy7ILE7exPOp91wk6BPgeQ33wyzdNUH87fGgWfp9e5
QseH4a6v+1k/d/UfSZnAmaQ02+/l9iqVqPxU8UN+DCcajAOXFUUDgT/04Klk+ZyaaK9XP+I/qdeC
0vOrZoBIOeVrjknPk+H3Vibtgz5TZgf1VVkzYVSbtxzgFmb+qnuGX3uF5gCxLpUzveLjzVxUcQRi
140uDh2gT6r7wD85MiSP4NWzwyBoCiGoecapUSOGBmIH8OLPeFNSu0tm9oMTdmP9pRd1U8vJ8KXi
HEK2s+G90bCBWKbDUYIPtNEGaNbYHR+39bfkhKh5MW7QcjY8Lps1AMg6o57ZpUzKoBaQvJDSapDE
CxGWyl+LhwqayNSyN2YJ9xdfJ/px9KWz5aQck3pcn6Btf2knvlsBwup/Bd4U1WGPtvaalI6EqTlB
5PjUxGUky8Z9HPhrAxmgC7RVpUQfyCeUboYBlq/w+ZF+bW0R65ITuJ9FLcpfvS78Byfe4k0bBnJl
SNd/GwH7Eum7lKVRYQfV6r6kBfOCH1KcOboYxFZzGGvijaPBSZK5tajkpnccTtuYB+rAqwhcSHJG
acn3OxGYi9WPM3V3cyH7C54e0tCDhade9Igbt9wJiaoGF8lUxa7fi13bsQXD2DXxoKNDBLD1skfa
ud69Jmnvttt7sZyhhzGCAlcwggJTAgEBMGIwUjELMAkGA1UEBhMCQkUxGTAXBgNVBAoTEEdsb2Jh
bFNpZ24gbnYtc2ExKDAmBgNVBAMTH0dsb2JhbFNpZ24gR0NDIFI2IFNNSU1FIENBIDIwMjMCDCqU
2SIMuM8/fjS+izANBglghkgBZQMEAgEFAKCBxzAvBgkqhkiG9w0BCQQxIgQgLSSru7Z25cZrHLAP
wGVEYsrUz77qBW5NC4ZVnqfLsAMwGAYJKoZIhvcNAQkDMQsGCSqGSIb3DQEHATAcBgkqhkiG9w0B
CQUxDxcNMjYxMTMwMTk1MTQ5WjBcBgkqhkiG9w0BCQ8xTzBNMAsGCWCGSAFlAwQBKjALBglghkgB
ZQMEARYwCwYJYIZIAWUDBAECMAoGCCqGSIb3DQMHMAsGCSqGSIb3DQEBBzALBglghkgBZQMEAgEw
DQYJKoZIhvcNAQEBBQAEggEAK5nwTMfk73eY4fz9Nh31ubg18opLFSk3bxz9WQyH52Vf0OOHrJgt
VlU2c5Vj1FFCPNKVW/4MDWdfK0O/UlFzBy7jJ6vdQ2gZ48JBGwyco2wCKw1Rv/CusagWRWwow/PW
7e+XXh94ttEh2aibwn6ihokBVnf+18Rd8x2MAxelRQyMuNj4OCiO4+VyVZ+EpEyUwedelnQ/V8i5
Qd06ZMyDXHA4gA8T0wIMQoZkwkl9Dsj5qyK0YpW05jpXMLwQmZyO9mRJ5EGXht4DYXVfs35fH2qh
r7wx4WShEyGtUdQpv0k2e6jmvIltgOyzF/PXdlqj722ADFO8iBazE3HmSWdFpw==
--0000000000008fcf7e066183bd1f--
