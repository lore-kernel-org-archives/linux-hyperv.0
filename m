Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796059197;
	b=MFOKeffl6BT0Cdg/4DWg0PtC7e/B5izJMvtjVI4+dWyDwYGWfj+NWjXoEP9m+rfI8ju4
	 ZtOgaW4RYpYw3Wb1QT2g4EJx/SR1zKguCvAOJhI6y6k1Wfuw48vg26uQozlpZVXUEdrHY
	 IjHyKnToilFK8x2PnffCsWrOdIs11nRvW+rsTi5ip7MGX8lcfbN8Bkc16hj9tCLmqTdAP
	 TXC8I/iQmyTlBbo03eONg3sHUTt7FXC8TU5VC1mxmyH+x6TZBOlFXeaqn7tUjUezGJkt5
	 GraxAut70ikHknG8gm9gTPDmw9eCOpUR9xYCPROiaexWGCPVgVr7L6ILd8x1OY6TfTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059197;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=3465nuXuYGj7OzU8sDf6uUWVE6/GkJ+FsS6K4OUMudA=;
	b=oLwBDujKnhBCIHFL5esSzUXE3tFjTYaWtc+UmBaXNRDnKjjrM2/0yQDCczmUV/1wy357
	 zzznofCJdhto9w+gPSMR0OY8EoY+tRn0Cox65Ij2CfDBMEIkd/5tZwP3mgqyuE+F2uwp/
	 tMT++sNB+dQ20mbAjjpKLDePabE5tV04ERPVftUDDLLjgLq/eahiY9+rxPvjJWhpulVZ1
	 PDPKcEJ4yrBsZjMNz6MgLDoJk7yL5ptv/RxXVvNI30y03wtFP4gNXp/bKV/btkcf0bi7+
	 l9wGJfC0XIk+qXo+sHczloPx3IubgfduC02XooC4jx2GjGF0EPBDA9GxcQ4ryf2k/DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="Ik2RP/hk";
	arc=none smtp.remote-ip=209.85.128.227
Received: from mail-yw1-f227.google.com (mail-yw1-f227.google.com [209.85.128.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C589606A69D
	for <linux-hyperv@vger.kernel.org>; Mon, 30 Nov 2026 17:19:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C589606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Ik2RP/hk
Received: by mail-yw1-f227.google.com with SMTP id 00721157ae682-8b4e04eda5aso78550917b3.1
        for <linux-hyperv@vger.kernel.org>; Mon, 30 Nov 2026 09:19:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796059195; x=1796663995;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3465nuXuYGj7OzU8sDf6uUWVE6/GkJ+FsS6K4OUMudA=;
        b=FOENoZvjHAOuCyEl9JtOHht4eG0ZQWGlmhi5mJx9ve+sHXnenKz1PlOe53vNyFaI2H
         TO2fli9kjBYMaZw5q92f0D7cQku4enDozMw3ATCnrN5PEhJsJBp3idwkMnKK1GTuw5w/
         TShLoZlGA8id5DIOS9uKRomsHRDdHaxjrLKhaw36ABTzv9LHDevb927wu2BMIk5N9im7
         V62a/eTBWfv+KGygnPlyQg55EGVwEPn8k6OGOWC0eR3M/KmHLVIyXfecAAuoC0M2NY3Q
         lkDAwV3mbdz41xuU/zHNHkKemPtxpqLELvhl4A+Y5ROU33KnC9Ou7AAXqAhXGRMBkzQo
         1eQA==
X-Forwarded-Encrypted: i=1; AL+hErFA9E6XpWX2vMaNd2tJM+VYpu1H43lSQgAnLZtxwyKm25XxlU+pd7QeGEow3lhcSCi3Evi8NLkqfAkv1CM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ftY6A5dZ+NlsWCfeoKj+NXkQhlPqOoqxJiU/87WgEjK5GYIRj
	0DLaz5eGQEysEe0A/hJ5GDzcKvqdh08h3rtpv2/Nt03aQIrdyxSi/dP2mq9Vw/5Dzg20PG8RKLg
	+OuVaP+BRgVQ20VGV6fyHc1oes8Jceiq2Oo5GjQj+9k9xqY0FHtexcooffjauig2Xxjn7NRQVof
	WA/FKQEN6/cqID5ri/07ImETiGS9JvsnbwH2LlfKxGSrQMwvDYOjWby0lVNDxwBRzVWaSK1hcPz
	cxqZvmLaW3tUzkp
X-Gm-Gg: AZFdTZe0eloSO+yaJDAPwlN/2NbyNpjoGHF/vwSV9abcab3ktPYbI4uWh7z1gtTx4hC
	+mLPB32bY1+Yn8+vFjbbM+Vz5PPQiZmx/NMzFkqVYF0dUdf0/S2QiAFYhM85n++a5OHVzTlS+Jf
	QxTaRWCy5VJQOUC/WaCEuDmvg8PJuTGwlPDCVwO2yfkiWT/aV4dc7vzkADi5pqylGn1QJOR7EJ4
	YIAqHg+IHvhdLHqMSyGf1UaBkKGNpxE1/cTbrXvnJgZydPg2iul8Kn5PDdQUe6YYVTv8FHuV/Wo
	cDGlFbOy4Jx75JxXpfJkouH6d5gcN/LSGMgtPHtB12BQGajVMseQfFJV2Q8V8ABNd+CpODSuQ1z
	PG/AZgrzygMYkdL4mqF7ZNNH7vz7L20drlJXfNeU6iP/Y4rpApAWbikrvAFp0l0HtQZC8Gw1dq6
	QI2wFuoAXFyTk8E68O8aBoVy+/SWJvgxlrv6M=
X-Received: by 2002:a05:690e:4807:b0:679:bad8:7dd0 with SMTP id 956f58d0204a3-67df43f5f3fmr10758729d50.27.1796059195377;
        Mon, 30 Nov 2026 09:19:55 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id af79cd13be357-949bb3baaa8sm274485385a.15.2026.11.30.09.19.53
        for <linux-hyperv@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 30 Nov 2026 09:19:55 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-lf1-f72.google.com with SMTP id 2adb3069b0e04-5c157b6cb9fso500220e87.0
        for <linux-hyperv@vger.kernel.org>; Mon, 30 Nov 2026 09:19:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796059192; x=1796663992; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3465nuXuYGj7OzU8sDf6uUWVE6/GkJ+FsS6K4OUMudA=;
        b=Ik2RP/hkHJNTgGD/8q/nmAbrUyGexh0vq6ArlrjoYlnQBI+aVf+fNkAtyEsa9OaNis
         gDlpyHyHjay73KSAcjO/I8ID/gGtO1CwNIp4L6MZ+xjo6YXYEvlQ1opSo11zsixgH3UX
         HiaQE6sMm9fJt/k/p/1D/yAb9tmKj8kHGcOgA=
X-Forwarded-Encrypted: i=1; AL+hErGgxBariQ8aqkMlMEn3D0IGn+CPc5MZHmf63R+URcL0QG84oVLbdL6h+UVYUOjpZZ5QxQRc0asItMoMG6w=@vger.kernel.org
X-Received: by 2002:a05:6512:3c8e:b0:5c0:c5e:3ca with SMTP id 2adb3069b0e04-5c1bc7f974bmr10582166e87.37.1796059192280;
        Mon, 30 Nov 2026 09:19:52 -0800 (PST)
X-Received: by 2002:a05:6512:3c8e:b0:5c0:c5e:3ca with SMTP id
 2adb3069b0e04-5c1bc7f974bmr10582140e87.37.1796059191771; Mon, 30 Nov 2026
 09:19:51 -0800 (PST)
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127152730.99319-1-dwmw2@infradead.org>
In-Reply-To: <20261127152730.99319-1-dwmw2@infradead.org>
From: Zack Rusin <zack.rusin@broadcom.com>
Date: Mon, 30 Nov 2026 12:19:37 -0500
X-Gm-Features: Aa3M54olYykNFaPAH6Av5uX9AW7ilQw7L1-WosYB32YxQ3V-NSxjvgq7P-RR32E
Message-ID: <CABQX2QO40gGGqQEPCqaUmtR=Rv4yyXiMVwYvuHKVTn7Fx1rb0A@mail.gmail.com>
Subject: Re: [PATCH v3 00/15] KVM: x86: Exit handling for Hyper-V hcalls,
 register intercept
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
	Liran Alon <liran.alon@oracle.com>, Arbel Moshe <arbel.moshe@oracle.com>, 
	David Woodhouse <dwmw@amazon.co.uk>
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="0000000000003144f40661819eb5"

--0000000000003144f40661819eb5
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 10:27=E2=80=AFAM David Woodhouse <dwmw2@infradead.o=
rg> wrote:
>
> From: David Woodhouse <dwmw@amazon.co.uk>
>
> Add KVM_CAP_HYPERV_FORWARD_HCALL. As with KVM_CAP_XEN_HVM and
> KVM_CAP_EXIT_HYPERCALL, KVM_CHECK_EXTENSION returns a bitmask of
> features and KVM_ENABLE_CAP takes the subset to enable. The first
> feature, KVM_HYPERV_HCALL_FORWARD_UNKNOWN, surfaces unknown hypercalls
> to userspace through the existing KVM_EXIT_HYPERV_HCALL exit.
>
> A second feature, KVM_HYPERV_HCALL_RET, allows userspace to choose
> whether/how the kernel should complete the hypercall, populating a
> 'ret' field with one of:
>
>   KVM_INSN_COMPLETE   finish the instruction, as now
>   KVM_INSN_GP         inject #GP(0) at it
>   KVM_INSN_UD         inject #UD at it
>   KVM_INSN_RESUME     do nothing; resume the guest as userspace left it
>
> Hyper-V needs to do this in some cases, for example HvCallVtlCall and
> HvCallVtlReturn are supposed to raise #UD when they are refused.
>
> Further features will follow for HvCallVtlCall and HvCallVtlReturn on
> VMs with planes, so that KVM can handle VTL transitions in the kernel.
>
> Also add KVM_CAP_X86_REG_WRITE_FILTER for trapping control register
> writes (CR0, CR4, XCR0, IDTR, LDTR, etc.).
>
> Add KVM_CAP_X86_MSR_EXIT_INSN to allow MSR exits to gain the same
> ability to COMPLETE/GP/UD/RESUME so that they can be handled by
> another plane too. The existing 'error' field was already a u8 there,
> so userspace can just opt in to using the new KVM_INSN_xxx values in
> place of the existing 'non-zero means #GP' behaviour.
>
> The VMware hypercall series=C2=B9 needs to fault its instruction too, and
> with more than #GP. As posted, it has its exit carry a vector, an
> error code and a fault address for KVM to inject. It can use the same
> model, and the complex faults can be injected with KVM_SET_VCPU_EVENTS
> followed by a ret of KVM_INSN_RESUME.

My unposted v4 drops the exception fields and any non-zero ret leaves
the instruction alone.  I think with your numbering, that would give 1
and 2 a different meaning for VMware.

Could VMware take just 0 (complete if the linear RIP still matches)
and 3 (resume as userspace left it)?  KVM_RUN could fail with -EINVAL
for anything else, leaving 1 and 2 available for #GP(0) and #UD.

z

--0000000000003144f40661819eb5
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
2SIMuM8/fjS+izANBglghkgBZQMEAgEFAKCBxzAvBgkqhkiG9w0BCQQxIgQgdYaDUh6RPRBQW08W
gyuXnVJqm793TQgXoijGJ3zcOtgwGAYJKoZIhvcNAQkDMQsGCSqGSIb3DQEHATAcBgkqhkiG9w0B
CQUxDxcNMjYxMTMwMTcxOTUyWjBcBgkqhkiG9w0BCQ8xTzBNMAsGCWCGSAFlAwQBKjALBglghkgB
ZQMEARYwCwYJYIZIAWUDBAECMAoGCCqGSIb3DQMHMAsGCSqGSIb3DQEBBzALBglghkgBZQMEAgEw
DQYJKoZIhvcNAQEBBQAEggEAC5aBshBnjvj3MZhJY7FxIzWI60gNohOpKsbNAnhn4RkaZ5wXhOf0
3sfYr1PbTezRmU9Bc7KUMuduI7L/WuuZpiyfcoQT0Z+Sfw1+HyWfEyoSSdvamonv1Qz/oTcEOHIf
bXNwMY+AZeX0CB2yVw+vgrvRRMUw53l66vXRJibJlN0xzaSsF26uITQ+dfiHFgWcFf/s7v135Bfo
xmY3e6BA/DDmWFfA7aMx/lMfihc4n3FZ2xJ/on6bDFzxzWMNbo8Z58D98Av6VW+h2CocwKTb9qgR
qjroJ71TvhvYKXtTKQPeHXYLglm4AnohdklNYy7YziCBc8x5NQS33Ej6Wv+2DQ==
--0000000000003144f40661819eb5--
