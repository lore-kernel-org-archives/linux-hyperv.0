Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796068874;
	b=rvZ1JUQj92mRizB6KdGJ4YH65mHpGVnKHAehLIhdUAXzY63uwNM2KHKIgouCJCCoLqB0
	 cz3mMfv9eMkZZ0J10gjlPJDpKRwJa++1vQC45VYU365YGCqHtHNqYWovLmQR/MpRtWIme
	 IzJ+tUu0x1AhxpTqhesHWazqFtUeOqZd8/x3ZkYgFDbBNKQTl6Abl6aRsHMrZzFkswndr
	 hEZnYM2i9JX3WpRHMzwXSmqwn0wxTQnkicFaopxSQlEtdjT9AZq5dfzz8+P4tGuplovY2
	 Uq9Gw7eMB74r4NMrWEvk4faPr9qleEvMampZZxUPSShunC1Iy3DNoNn9ITjFn6yGhKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068874;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:X-DetectorID-Processed:
	 Content-Type;
	bh=h9qU7pff365A/h4Ke8n+n5O4npVY37kdLt3CxXGSYbo=;
	b=5HmfmKQY7fbhKsnKhzK+eM14kdFlebxX7eaLlu/b0AJxZbOBxTg0KeriSigUcio3bqhr
	 SEdOjg0T8VRTy81uxY4H0Bqv3dvzRqTt9XdwR9+2BpWVo8dkk/BT5RsiCg9aEut2x0Bzf
	 uO0ZGifQo7msQuQJMmqNZlwlRwF/t/bU+Zt5k8RmIA0Xeqh5KCiMHse1WnS291hzOI6Vv
	 McX7MSiDwK7WxHXEB31NzhGA98y7K5PWPSv/I5ALiS+t2abJOa6O2cPWA2dl1yhb4GY/y
	 8tou+vZfNkLB4u2WlX80xso9bqLAT4zVSrNfNzs8/vwXRyTV+lIBT4wddGlNW6PcLUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=YheVzRZ2;
	arc=none smtp.remote-ip=74.125.82.227
Received: from mail-dy1-f227.google.com (mail-dy1-f227.google.com [74.125.82.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE005606A32F
	for <linux-hyperv@vger.kernel.org>; Mon, 30 Nov 2026 20:01:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE005606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=YheVzRZ2
Received: by mail-dy1-f227.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso4420518eec.0
        for <linux-hyperv@vger.kernel.org>; Mon, 30 Nov 2026 12:01:13 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796068873; x=1796673673;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:dkim-signature:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=h9qU7pff365A/h4Ke8n+n5O4npVY37kdLt3CxXGSYbo=;
        b=wmfirv07nHfZo+BvxKJrLDI+0762+hqDyoOM97CyH5k4d2uneJ0+u+IL6Q5uLj2r0e
         /U5uxZqhrvibpq9cY4h3YQ5+SW/q8IXc7pHJU5yk7MXghqYhiH224SGzFYGJDcTGmTi+
         4lnm0eTUnkAkLp81Mflts1UPRUaqOaU0iTPddx/ivHz+NB17dpWUsGVY/PLxcNVBFXor
         ZWzx6K/Gi46Z1qKF2Sxy3P05HTAw/sSJoUZYNwcBtAhtP9jh/A2sEUR4P8fjx0igVM0U
         sclrN4wBCd2pHgSH1AasOQ6YJAPqHAHu5NDt0WjQvHTEjqQqGQE/W0AVcCvmmH2CrwBa
         jM3A==
X-Forwarded-Encrypted: i=1; AL+hErELKTceXAw7y6Qk1OOsF8XB/sUPb51+joINPZY2O7rUmXIij+RwXiOny5G/t5NRYT9q3G8o/fJ27Dd6SKY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/zeHG4XtbJmxlDOOl//hJgLLUdY6Fc1X6MgDIab5E0PoeVr6qB
	pneD8ZaJtjpweZiT4PE912CvSpApg/GCxktknwOF7TaQnKyrDNok61AgRqLfgFQVusnZMOppFe+
	NkuDU8SfhtdaKjosnVgJZbVSwJXf+3OtU4e+ABG8TT5M7YpGd96w8+itxwVWxjBNaTpQ5HnNjv+
	2BFmFYLyMmhvS/u3lem+k0DM211uVEAFF9L59Sj/Cm3VCDVs973/pN+LgkRADtklz6WDYirp+qC
	vHHMDTf7Ro1al/3
X-Gm-Gg: AZFdTZeDMwIlcrmOtVnMd4iv1z950u3e4JOvBIJs+H/MS9m/GM/eJyHlXW34o5HUtA+
	YSTcIElKp8FxSVzCsVrP85/22W3upXZkMd/WiTji82dLGSTssNJcRFEkwuuv3KSzXXfQsPyUBJF
	eIwBHck3a2XSWppzSXlznG4tiIyqSUJP3Ty56xjUI34S4hkxINVy5HWxyLIf2ZqcK0/VyB6P2He
	QwoKrjWK4A9/fAA30m29N9m80Ii2Vu0ATO/GyTV9LjOTfmdyzwfaQ/15GOFXIVdOxSPU6e7pmPe
	h5pmt3cTG5WZCpfvW6ks929oiGpgYPKJYB4u0J+RdcFtlATIQBG9ZEjN8gXAbPGQGT+LBW3HekP
	3oBGYxJBzsKUy7vGDSevv8Es3r0FDrO3enNk9UiwtBqGvd83AswheinYqbwU2ngfJ77VLT1zr3D
	hrK6z83zaMtVlLZm+zF/OscWvVRht8/AejF+s=
X-Received: by 2002:a05:7300:f0c1:b0:386:9b72:274 with SMTP id 5a478bee46e88-3869b7211e9mr30307734eec.39.1796068872321;
        Mon, 30 Nov 2026 12:01:12 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-123.dlp.protect.broadcom.com. [144.49.247.123])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-385665f2112sm5560244eec.6.2026.11.30.12.01.11
        for <linux-hyperv@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 30 Nov 2026 12:01:12 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-lj1-f199.google.com with SMTP id 38308e7fff4ca-3ab2f8ce13dso62675171fa.1
        for <linux-hyperv@vger.kernel.org>; Mon, 30 Nov 2026 12:01:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796068870; x=1796673670; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h9qU7pff365A/h4Ke8n+n5O4npVY37kdLt3CxXGSYbo=;
        b=YheVzRZ2Qm3ypKESKLbnRshQVgy2lpekv82tYw1NJlmsCxFdSV7qjWw0XPbaYOThwJ
         xlvhTBUQ+spl1lt1ZcLpItYcTfhuTComvgPksloq0R/0A5U6YlXHqv9UEU7i0gKp3Hxb
         WLrTrFcoYcqsI8wzCVaJZWl3PQWSPQqFZkvc0=
X-Forwarded-Encrypted: i=1; AL+hErGzron+sVoaQYDV2os+pgOnPTqliNPb9fO2vu1gUzF5ClQnohhmWHFirKqXtuoVqsPiSJWZYYFiZMYA1gU=@vger.kernel.org
X-Received: by 2002:a05:651c:a186:b0:3ac:dc93:c80a with SMTP id 38308e7fff4ca-3ae7f7cbe04mr87042821fa.0.1796068869699;
        Mon, 30 Nov 2026 12:01:09 -0800 (PST)
X-Received: by 2002:a05:651c:a186:b0:3ac:dc93:c80a with SMTP id
 38308e7fff4ca-3ae7f7cbe04mr87042401fa.0.1796068869183; Mon, 30 Nov 2026
 12:01:09 -0800 (PST)
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127152730.99319-1-dwmw2@infradead.org> <CABQX2QO40gGGqQEPCqaUmtR=Rv4yyXiMVwYvuHKVTn7Fx1rb0A@mail.gmail.com>
 <64287f89f88e885448bfbcab9e93fc2a9c424ee6.camel@infradead.org>
In-Reply-To: <64287f89f88e885448bfbcab9e93fc2a9c424ee6.camel@infradead.org>
From: Zack Rusin <zack.rusin@broadcom.com>
Date: Mon, 30 Nov 2026 15:00:56 -0500
X-Gm-Features: Aa3M54q-h16CmJrhGNwY6N8DnmAFITd9ypYvFxlZ7z5uZCQ8NbKDLfLYN6wMplE
Message-ID: <CABQX2QPpZXvahSx9SUNjaoBONKOwGeehctG8V=e1aH8yCaaGJw@mail.gmail.com>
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
	Liran Alon <liran.alon@oracle.com>, Arbel Moshe <arbel.moshe@oracle.com>
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Content-Type: multipart/signed; protocol="application/pkcs7-signature"; micalg=sha-256;
	boundary="000000000000ff0534066183de71"

--000000000000ff0534066183de71
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 1:07=E2=80=AFPM David Woodhouse <dwmw2@infradead.or=
g> wrote:
>
> On Mon, 2026-11-30 at 12:19 -0500, Zack Rusin wrote:
> >
> > My unposted v4 drops the exception fields and any non-zero ret leaves
> > the instruction alone.  I think with your numbering, that would give 1
> > and 2 a different meaning for VMware.
> >
> > Could VMware take just 0 (complete if the linear RIP still matches)
> > and 3 (resume as userspace left it)?  KVM_RUN could fail with -EINVAL
> > for anything else, leaving 1 and 2 available for #GP(0) and #UD.
>
> Any reason *not* to allow #GP(0) and #UD? I'd have been OK with not
> supporting those at all, and only having COMPLETE/RESUME. But the MSR
> handling already has the #GP(0) option. Now I'm just trying to be a
> little more consistent.

No technical reason :) Our hypercalls can raise both #GP(0) and #UD,
and userspace can already queue either fault through vCPU events.

I suggested taking 0 and 3 and failing the rest with -EINVAL so the
VMware series stays independent of the 2nd patch. That leaves 1 and 2
free to add once patch 2 is in. If Sean is happy with the numbering, I
can take all four in v4 of my VMware series.

z

--000000000000ff0534066183de71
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
2SIMuM8/fjS+izANBglghkgBZQMEAgEFAKCBxzAvBgkqhkiG9w0BCQQxIgQgIgpne8iL8P91LfgS
tqUB8bAeanT4rROKF3c0/8xRfSUwGAYJKoZIhvcNAQkDMQsGCSqGSIb3DQEHATAcBgkqhkiG9w0B
CQUxDxcNMjYxMTMwMjAwMTEwWjBcBgkqhkiG9w0BCQ8xTzBNMAsGCWCGSAFlAwQBKjALBglghkgB
ZQMEARYwCwYJYIZIAWUDBAECMAoGCCqGSIb3DQMHMAsGCSqGSIb3DQEBBzALBglghkgBZQMEAgEw
DQYJKoZIhvcNAQEBBQAEggEAYHgbRCReHJ9cyV0TxK23w9+HhaHVsPuB6OUTgTSP8NubOqiMKYax
rANzM+jhYUmmeHdPdj+Pj7RNyAacXLyZdGsX2h5oYzPZt5u8NAsFh9g78IK+FTRr7h4XOyOg1Hkg
9l4FT4Q+KuEB1SXqckmE1CYWjaKz04PISALv6SIjMkV2EplQ649vj5+MQ4xOCf50k2F0rrNH3YEn
CaQKI1OuWPnHtQqXHrGw5VyRPuuavOEergKmKeqKkLXW8bvRiAyriBLODX6qBG6DH3BVbgtw2M3W
D+AOVnWPtI4L1trhEPlQD5iehfg8eQPWn9n2FOT0aXKPtdYszbNhsOkTNbFEIw==
--000000000000ff0534066183de71--
