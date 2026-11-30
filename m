Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796064145;
	b=lNMPinBw1KK02/cw67HEsccFwpyKt3YSufAUtzO2OWqjDB7R76L+niQBsXNdMqBv7hyG
	 x6vF6MzK+QqydMX13ClMB2PB+F2cF9/Z0zo4OcoiRBWtuVVqa7qKsFQlw5Vt1hwx0ByHa
	 FQfmULU1hw86ERCl5BK01H6+Gv6BNNxtXlUV/1jaY2L+zCSVFbPl7EZlW3Pa7vltdkN5/
	 syIJvD25pANCk7DLTIO1Mz/BVG1k8CianB6rm2VFB0mNtOgAJzoSoPIpPQlf0ICENVm1/
	 iPE/SYBznlUBWGNlCqCjA3zVGG4pjXHUs8Qo43g2U3soFPK8ZRex9/IhTb4asvIc45Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796064145;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:User-Agent:MIME-Version:
	 X-SRS-Rewrite;
	bh=0XcznW72dWOmjo7BogqvWVvXaNWH1FVrgRrwRYEt4Xo=;
	b=axcydQoPq6jKRAj0Aq0riR4he9qXyrKjZaQ0L1phN58qN6kXQ/X7CaBgjFgOlGAA73V9
	 dSkyyuqqyUFrLd6f+khj+wuzpT2nLqIaj6cXtQZQhwj0f50Ih3wzoVX1pHlDfI8wWun1I
	 MTSK+oO0zooS32sdIf0j1jGQF29aF1tU+p5Y5I07liABudRRtSgRGkExlKAHMGn0YDXNN
	 i02esSF0nrGwodKWLi9eHiFhS8sePJx5oSY+P/NAl16ljsuqEOuGivmXeAyOUVwabl2a0
	 DIOispxazQTU2Qw3OhwwmujzR6ab1XtQoriQX0N7b8Y2F4zb4ysR53IbA7F7poud+QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=none smtp.mailfrom=casper.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=IdRNK5AV;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51365606A31C;
	Mon, 30 Nov 2026 18:42:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51365606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=casper.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=IdRNK5AV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=MIME-Version:Content-Type:References:
	In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=0XcznW72dWOmjo7BogqvWVvXaNWH1FVrgRrwRYEt4Xo=; b=IdRNK5AVP5+1lVvkm/kUTk9wZI
	hFew7R7TR7GKHvQITSr71I9omwLPNPgdDivv0m0AwSW+CEu6h1uo09nVrK5kpQGUB/tXWPh0PSNhL
	XDPjEiBE/2+bLp1MqX0XVp0nT93ewybRdYNpde6uydM7e8tYy05AXTnZZdf56fBpoY5mJ1WqhA1UU
	i2sXs/C0VqZIqcgtcxDuTY/nS5iqy70csYy/f1gqBCEmwHWYFMtA2nnsZXW7ZAoG973REDtI9fYRK
	c+in92BpAuivjRklFtm7LYkM33NXi3xHIUjajXB58Icjca54wBNb/i9PfYwObPeRviK8RUR8mTPbc
	tnxde8/g==;
Received: from 54-240-197-227.amazon.com ([54.240.197.227] helo=freeip.amazon.com)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY6KR-0000000Gfyr-0X40;
	Mon, 30 Nov 2026 18:42:19 +0000
Message-ID: <f8048aeb500567332c8b434bc695996eca764dc9.camel@infradead.org>
Subject: Re: [PATCH v3 02/15] KVM: Define what completing an exit does with
 its instruction
From: David Woodhouse <dwmw2@infradead.org>
To: Zack Rusin <zack.rusin@broadcom.com>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-hyperv@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, Paolo Bonzini <pbonzini@redhat.com>, Sean
 Christopherson <seanjc@google.com>, Vitaly Kuznetsov <vkuznets@redhat.com>,
 Marcelo Tosatti <mtosatti@redhat.com>,  Joerg Roedel <joro@8bytes.org>, Tom
 Lendacky <thomas.lendacky@amd.com>, James Bottomley	
 <James.Bottomley@hansenpartnership.com>, Thara Gopinath	
 <tgopinath@linux.microsoft.com>, Wei Liu <wei.liu@kernel.org>, Michael
 Kelley	 <mhklinux@outlook.com>, Nicolas Saenz Julienne <nsaenz@amazon.com>,
 Nikolas Wipper <nik.wipper@gmx.de>, Mushahid Hussain <hmushi@amazon.co.uk>,
 Sriram Nambakam	 <snambakam@linux.microsoft.com>, Doug Covelli
 <doug.covelli@broadcom.com>,  Jim Mattson <jmattson@google.com>, Thomas
 Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,  Borislav
 Petkov	 <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org, "H . Peter Anvin"	 <hpa@zytor.com>, Jonathan Corbet
 <corbet@lwn.net>, Randy Dunlap	 <rdunlap@infradead.org>, Shuah Khan
 <skhan@linuxfoundation.org>, Paul Durrant	 <paul@xen.org>, Xin Li
 <xin@zytor.com>, Francesco Lavra <flavra@baylibre.com>,  Radim
 =?UTF-8?Q?Kr=C4=8Dm=C3=A1=C5=99?=	 <rkrcmar@ventanamicro.com>, Liran Alon
 <liran.alon@oracle.com>, Arbel Moshe	 <arbel.moshe@oracle.com>
Date: Mon, 30 Nov 2026 18:42:17 +0000
In-Reply-To: <CABQX2QOCgjK6iBWhetqYELxecJVERUp9=2k3aCeXeH4e+2QcCA@mail.gmail.com>
References: <20261127152730.99319-1-dwmw2@infradead.org>
	 <20261127152730.99319-3-dwmw2@infradead.org>
	 <CABQX2QOCgjK6iBWhetqYELxecJVERUp9=2k3aCeXeH4e+2QcCA@mail.gmail.com>
Content-Type: multipart/signed; micalg="sha-256"; protocol="application/pkcs7-signature";
	boundary="=-plTDkP9AmBnGddsDLe9C"
User-Agent: Evolution 3.62.0-0ubuntu1~ppa1~24.04 
X-Mailing-List: linux-hyperv@vger.kernel.org
List-Id: <linux-hyperv.vger.kernel.org>
List-Post: <mailto:linux-hyperv@vger.kernel.org>
List-Help: <mailto:linux-hyperv+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hyperv+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hyperv+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hyperv+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-SRS-Rewrite: SMTP reverse-path rewritten from <dwmw2@infradead.org> by casper.infradead.org. See http://www.infradead.org/rpr.html


--=-plTDkP9AmBnGddsDLe9C
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, 2026-11-30 at 12:23 -0500, Zack Rusin wrote:
> On Fri, Nov 27, 2026 at 10:27=E2=80=AFAM David Woodhouse <dwmw2@infradead=
.org> wrote:
> >=20
> > From: David Woodhouse <dwmw@amazon.co.uk>
> >=20
> > The KVM_RUN after an exit which left an instruction to complete retires
> > that instruction.=C2=A0 Only MSR exits offer anything else: their 'erro=
r'
> > byte asks for #GP instead.
> >=20
> > Define one set of values for such exits: complete the instruction,
> > inject #GP or #UD at it, or do nothing and resume the guest as
> > userspace left it.=C2=A0 Add the x86 helper which acts on them; a guest=
 with
> > protected state can only have the instruction completed.=C2=A0 No exit =
takes
> > them yet.
> >=20
> > Signed-off-by: David Woodhouse <dwmw@amazon.co.uk>
> > ---
> > =C2=A0Documentation/virt/kvm/api.rst | 50 +++++++++++++++++++++++++++++=
+++++
> > =C2=A0arch/x86/kvm/x86.h=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 32 ++++++++++++++++++++++
> > =C2=A0include/uapi/linux/kvm.h=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=
=A0 9 ++++++
> > =C2=A03 files changed, 91 insertions(+)
> >=20
> > diff --git a/Documentation/virt/kvm/api.rst b/Documentation/virt/kvm/ap=
i.rst
> > index e95c9cda085d..d15dddd79e5b 100644
> > --- a/Documentation/virt/kvm/api.rst
> > +++ b/Documentation/virt/kvm/api.rst
> > @@ -6976,6 +6976,56 @@ to the byte array.
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 to complete pending operations wit=
hout allowing any further instructions
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 to be executed.
> >=20
> > +.. _kvm_insn_action:
> > +
> > +Some exits which need completion let userspace choose what the
> > +completion does with the guest instruction that caused the exit.=C2=A0=
 Their
> > +descriptions say which field takes the choice, and when.=C2=A0 The val=
ues are
> > +the same for all of them::
> > +
> > +=C2=A0 #define KVM_INSN_COMPLETE=C2=A0=C2=A0=C2=A0 0
> > +=C2=A0 #define KVM_INSN_GP=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 1
> > +=C2=A0 #define KVM_INSN_UD=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 2
> > +=C2=A0 #define KVM_INSN_RESUME=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 3
> > +
> > +KVM_INSN_COMPLETE
> > +=C2=A0 The instruction completes: KVM writes its result, if it has one=
, and
> > +=C2=A0 retires it, i.e. moves RIP past it, clears RFLAGS.RF and the in=
terrupt
> > +=C2=A0 shadow, and honours single-stepping.=C2=A0 KVM sets the field t=
o this.=C2=A0 RIP
> > +=C2=A0 must still point at the instruction, and RFLAGS be as the exit =
left
> > +=C2=A0 it: userspace which changes either retires the instruction itse=
lf,
> > +=C2=A0 with KVM_INSN_RESUME.
>=20
> Our userspace returns arithmetic flags as part of the hypercall
> result: a successful VMware hypercall through VMCALL returns with them
> cleared.=C2=A0 Could KVM_INSN_COMPLETE allow userspace to update the
> arithmetic flags that an exit defines as outputs?

Yes, I suppose so. Although I think we're inconsistent about that,
aren't we? For most exits kvm_skip_emulated_instruction() will consume
what userspace sets, but if the exit is raised from the *emulator* it
doesn't. Should we fix the latter? Or just keep quiet about it and let
it continue to be inconsistent?

I think I can fix the Hyper-V exit to check the RIP, perhaps only under
the new CAP as it's strictly an API change?

> > +
> > +KVM_INSN_GP, KVM_INSN_UD
> > +=C2=A0 The instruction faults: KVM injects #GP with a zero error code,=
 or
> > +=C2=A0 #UD, and RIP stays at the instruction.=C2=A0 Every exit which t=
akes these
> > +=C2=A0 values takes both; userspace chooses the one which the CPU woul=
d raise
> > +=C2=A0 for the instruction.
> > +
> > +KVM_INSN_RESUME
> > +=C2=A0 KVM does nothing for the instruction.=C2=A0 It writes no result=
 and injects
> > +=C2=A0 nothing, and the guest resumes from its state as userspace left=
 it.
> > +=C2=A0 The instruction has not retired, so the interrupt shadow and RF=
LAGS.RF
> > +=C2=A0 stay as they are and no single-step trap is raised, neither a #=
DB for
> > +=C2=A0 the guest nor KVM_EXIT_DEBUG.=C2=A0 What the guest sees is up t=
o userspace:
> > +
> > +=C2=A0 - with an exception queued by KVM_SET_VCPU_EVENTS, the guest ta=
kes the
> > +=C2=A0=C2=A0=C2=A0 exception at the instruction;
>=20
> One thing I'd mention is that queuing a pending exception requires
> enabling KVM_CAP_EXCEPTION_PAYLOAD and setting
> KVM_VCPUEVENT_VALID_PAYLOAD.=C2=A0 afaict later KVM_SET_REGS clears the
> pending exception, so userspace has to write the registers first, or
> mark REGS and EVENTS dirty on the same KVM_RUN.

Makes sense. How about this:
https://git.infradead.org/users/dwmw2/linux.git/blob/exit-insn-v4:/Document=
ation/virt/kvm/api.rst#l7075

--=-plTDkP9AmBnGddsDLe9C
Content-Type: application/pkcs7-signature; name="smime.p7s"
Content-Disposition: attachment; filename="smime.p7s"
Content-Transfer-Encoding: base64

MIAGCSqGSIb3DQEHAqCAMIACAQExDzANBglghkgBZQMEAgEFADCABgkqhkiG9w0BBwEAAKCCE8Ew
ggWvMIIEl6ADAgECAhANkOKMSmGXhF5eMl0rsRhvMA0GCSqGSIb3DQEBDAUAMGUxCzAJBgNVBAYT
AlVTMRUwEwYDVQQKEwxEaWdpQ2VydCBJbmMxGTAXBgNVBAsTEHd3dy5kaWdpY2VydC5jb20xJDAi
BgNVBAMTG0RpZ2lDZXJ0IEFzc3VyZWQgSUQgUm9vdCBHMjAeFw0yNDAzMTMwMDAwMDBaFw0zNDAz
MTIyMzU5NTlaMGIxCzAJBgNVBAYTAlVTMRcwFQYDVQQKEw5EaWdpQ2VydCwgSW5jLjE6MDgGA1UE
AxMxRGlnaUNlcnQgQXNzdXJlZCBHMiBTTUlNRSBSU0E0MDk2IFNIQTM4NCAyMDI0IENBMTCCAiIw
DQYJKoZIhvcNAQEBBQADggIPADCCAgoCggIBAOfSIeC0vv1xPQ+dgSxbIIrkaru6skAWJYaGFzmv
q4Kq+2wU2jxhcWlJg/JeP5jEkq/LM3pn5aaLao79j+XRmS7J1ZpJKUODJVoM4s9MQJhTMvo4qS5Z
S64g6QR7Obkz3I1Lr3aWeSBmDDEyzue+NKtuWZ1Cxy3RdXo/w5HgRc3l2AercOM3Gt1XonTzEtTb
Z/Hwc0Sn9Gz8RmGRK6Ka4hVDl8q/2l110KaV233Kh5etP0csXS8MIMdVRfRu3sc5hp13DG7lCKzK
72a2GEpI8Wpl26G6I1/LMzz/98T+FqjTqxsdquk7Cj7m2vKGLW1BorpQH7WFGPdJQXJe1hfbfiZA
CcVdCtl4nAacFacmsiArZBfX7AQGL7isvHUwwYFEtcApyGW4p2Lt+t8nvU0CANA6BHOpOz1xOP8W
mAESbUriIjyuTUf3fJ9oDNCurVqhASMJCDaWI3lYX/QAoiAzt6akqbbZxo2ujW7mGGqc0KxqE2cs
h2T79v7pC8aUtHBfwNrTR19GnZVxE0eQ7ViIQhR6mpSaUQFA9sG+cmD2G8TnCgYsLa0q8De6F61a
CBevQGHNzrbZ3JAMneveYg/Jy1XxQHDRcvrMfWKe0jjcWbdKYlaGVPm5V1ILwYz7Yv5ewo3NUrxI
GJiywe9qPhuJSDZs7VehTuI0FxGIsgKzVjgbAgMBAAGjggFcMIIBWDASBgNVHRMBAf8ECDAGAQH/
AgEAMB0GA1UdDgQWBBT3m6JO05fF9DQPQw6Bhc6RkzKv+TAfBgNVHSMEGDAWgBTOw0q5mVXyuNtg
v6l+vVa1lzan1jAOBgNVHQ8BAf8EBAMCAYYwHQYDVR0lBBYwFAYIKwYBBQUHAwQGCCsGAQUFBwMC
MHkGCCsGAQUFBwEBBG0wazAkBggrBgEFBQcwAYYYaHR0cDovL29jc3AuZGlnaWNlcnQuY29tMEMG
CCsGAQUFBzAChjdodHRwOi8vY2FjZXJ0cy5kaWdpY2VydC5jb20vRGlnaUNlcnRBc3N1cmVkSURS
b290RzIuY3J0MEUGA1UdHwQ+MDwwOqA4oDaGNGh0dHA6Ly9jcmwzLmRpZ2ljZXJ0LmNvbS9EaWdp
Q2VydEFzc3VyZWRJRFJvb3RHMi5jcmwwEQYDVR0gBAowCDAGBgRVHSAAMA0GCSqGSIb3DQEBDAUA
A4IBAQA+b8Uw53sDspdZgukU+qzLyyHkcjlxGGhHlP+zrmDLKm1wEFvCRS2pili3Hy67i8N4N5NU
vw5Rg6kv3lxb9S9Rktxk43k+tvm68pl7OxQE55ZjVY87P0lUPGwEqOOwLLyH02ZQcsfq5p5LrOH9
0JvmvZ1yy73HS+VpDAqOlytE0NSvTIRqFFkKQGQwfjvtql9YflujuNNvJztjBaHKYZsnNSg+J38o
jYq4TP3pSg3UdVH0PncVjPQyqxC9xef5Xae92Kbkzol3x7Nel3A1bwAkalrDMspvTHvey6LfiBks
FIqviTnoy7fgjaRAJgHS+RXx/cmuRd3rUAclSVVrYu8RMIIHAzCCBOugAwIBAgIQAzUotrsybJHx
HTjKOIVdIDANBgkqhkiG9w0BAQsFADBiMQswCQYDVQQGEwJVUzEXMBUGA1UEChMORGlnaUNlcnQs
IEluYy4xOjA4BgNVBAMTMURpZ2lDZXJ0IEFzc3VyZWQgRzIgU01JTUUgUlNBNDA5NiBTSEEzODQg
MjAyNCBDQTEwHhcNMjYwNzE4MDAwMDAwWhcNMjgwMTA0MjM1OTU5WjAeMRwwGgYDVQQDDBNkd213
MkBpbmZyYWRlYWQub3JnMIICIjANBgkqhkiG9w0BAQEFAAOCAg8AMIICCgKCAgEA2pYux73kdbYX
sWF8f1u6DJP91qcqaZetsyfPkZk0B+MmXmAEv0kVes5n15V2mbDThOnpoPFly0UugQO9JYqLfrtD
tKD5yL58fgrDB9Dw+LQikgrHafl6YSCds5AvUu/8hw2J6noKrcOLJpKlKn9Fl/4IB9Q3JIdLx5aa
EtTqMalIPqHFOlgrJ7s+aua8xbB8YQ9ahqYBXWRJNv3P/2b1DYtdrz1oqZPE3CcB8Pc6Gf2a1Tcm
6TAgtEx7Cf1BFcrsrMz7TWHmGQITieNb2r9UYWSc2Gp+GtYFNJCgT0JJXKUBIauPMKBLteYrL8Fo
ff/uY44dC/mDWjdCP/5x0qelPQjlBvWdHL5zvBTOj06rJ0m3HNI/hnIcDh0Qu2j9reb9rLVcdym6
bWmBM4uDEB8Zv9Ph0KTBFSy1IosyakuD1j1Os30EzjGfbi0EUXIvnOcYbTBAbM5UAzrxEHMhBvoX
Pvnx+OyvjJmc9tWxTX6AcSz+m40esbT17URBeZS18afgieiikm5TynlUYP1LciR3hSgGVzvGXnKO
02VDFR5itGWdRKZ2W5wIShNfWfhSa0D0K5UdIDt5Qc7sjzwK1Yb1sY5Tu0uA5mhIS82q1ov83uxB
sFkriNnhGv/M1NCDVLBiOMsHu73qUM+yKmgKLwF9Hfn9WI25glbAMI4S5r3hYzcCAwEAAaOCAfcw
ggHzMB8GA1UdIwQYMBaAFPebok7Tl8X0NA9DDoGFzpGTMq/5MB0GA1UdDgQWBBRcYhqbcGzn1jrT
JOZaB8O7qllDpzAwBgNVHREEKTAngRNkd213MkBpbmZyYWRlYWQub3JngRBkYXZpZEB3b29kaG91
LnNlMBQGA1UdIAQNMAswCQYHZ4EMAQUBAjAOBgNVHQ8BAf8EBAMCBeAwHQYDVR0lBBYwFAYIKwYB
BQUHAwIGCCsGAQUFBwMEMIGpBgNVHR8EgaEwgZ4wTaBLoEmGR2h0dHA6Ly9jcmwzLmRpZ2ljZXJ0
LmNvbS9EaWdpQ2VydEFzc3VyZWRHMlNNSU1FUlNBNDA5NlNIQTM4NDIwMjRDQTEuY3JsME2gS6BJ
hkdodHRwOi8vY3JsNC5kaWdpY2VydC5jb20vRGlnaUNlcnRBc3N1cmVkRzJTTUlNRVJTQTQwOTZT
SEEzODQyMDI0Q0ExLmNybDCBjQYIKwYBBQUHAQEEgYAwfjAkBggrBgEFBQcwAYYYaHR0cDovL29j
c3AuZGlnaWNlcnQuY29tMFYGCCsGAQUFBzAChkpodHRwOi8vY2FjZXJ0cy5kaWdpY2VydC5jb20v
RGlnaUNlcnRBc3N1cmVkRzJTTUlNRVJTQTQwOTZTSEEzODQyMDI0Q0ExLmNydDANBgkqhkiG9w0B
AQsFAAOCAgEAocabrh1cPd5s3vY5rnlBVQSTc7zs2ZWs67dAIltR+05WELrYClVzzUhMs/LOJPlr
EUo45UDDomXq38DxFepaPd9+iNLjXfn33EX/IG44j04lU/oF/Rg9VeQILkYLbCZ/x9wOjNHZc4SN
ydY7Dhvf/sT5aBz88u7D5+azZJ7Qf1U57wYseCH1Mt0nDrtr5y19IJ8D9xJJ33RFL6vfpHZBBAQ8
+3RqkKNxLoV2aFvQhxdhjNLDqTv3LjUIdicwPraN7JkxEu7CV2Lka7eRqJgkWL7SK0YmBjGpRafs
+icP/ON5RCCKTTb6VlX8eTG2sJJfsFhvJNCCt6xexbWzWtIrfP7NvPBvwBB737AyEGBZkS5aNizT
McURJGTv9UKvBh1LF/+tNhYtLvPCN7oecGzhCHht9jcwSkygTo3Y6YlK3QgOu+ncmiBbfeuwlLZ1
LxbYvG6hgNqXv7u6YyADbYajAQJXJ2OQen39pm3Q/AQSyLYG+B8lDglWsM8tYXPlEdrYJcksGK6F
nqIX6Bumn43rBooLJdiZp4WmfWdL2pxe+LxRDjprmqu1WprixDxULSTOKJZoqTlugs6y3Bc+if+s
gHnBBtz9WQ6MtPHkh7zONDAFIKcBmv8OqPQCx0F3Wv3OEybwMpXx0OsKgK8wLldaX1pXcMuyDgTL
Sqs0AV0OHUgwggcDMIIE66ADAgECAhADNSi2uzJskfEdOMo4hV0gMA0GCSqGSIb3DQEBCwUAMGIx
CzAJBgNVBAYTAlVTMRcwFQYDVQQKEw5EaWdpQ2VydCwgSW5jLjE6MDgGA1UEAxMxRGlnaUNlcnQg
QXNzdXJlZCBHMiBTTUlNRSBSU0E0MDk2IFNIQTM4NCAyMDI0IENBMTAeFw0yNjA3MTgwMDAwMDBa
Fw0yODAxMDQyMzU5NTlaMB4xHDAaBgNVBAMME2R3bXcyQGluZnJhZGVhZC5vcmcwggIiMA0GCSqG
SIb3DQEBAQUAA4ICDwAwggIKAoICAQDali7HveR1thexYXx/W7oMk/3Wpyppl62zJ8+RmTQH4yZe
YAS/SRV6zmfXlXaZsNOE6emg8WXLRS6BA70liot+u0O0oPnIvnx+CsMH0PD4tCKSCsdp+XphIJ2z
kC9S7/yHDYnqegqtw4smkqUqf0WX/ggH1Dckh0vHlpoS1OoxqUg+ocU6WCsnuz5q5rzFsHxhD1qG
pgFdZEk2/c//ZvUNi12vPWipk8TcJwHw9zoZ/ZrVNybpMCC0THsJ/UEVyuyszPtNYeYZAhOJ41va
v1RhZJzYan4a1gU0kKBPQklcpQEhq48woEu15isvwWh9/+5jjh0L+YNaN0I//nHSp6U9COUG9Z0c
vnO8FM6PTqsnSbcc0j+GchwOHRC7aP2t5v2stVx3KbptaYEzi4MQHxm/0+HQpMEVLLUiizJqS4PW
PU6zfQTOMZ9uLQRRci+c5xhtMEBszlQDOvEQcyEG+hc++fH47K+MmZz21bFNfoBxLP6bjR6xtPXt
REF5lLXxp+CJ6KKSblPKeVRg/UtyJHeFKAZXO8Zeco7TZUMVHmK0ZZ1EpnZbnAhKE19Z+FJrQPQr
lR0gO3lBzuyPPArVhvWxjlO7S4DmaEhLzarWi/ze7EGwWSuI2eEa/8zU0INUsGI4ywe7vepQz7Iq
aAovAX0d+f1YjbmCVsAwjhLmveFjNwIDAQABo4IB9zCCAfMwHwYDVR0jBBgwFoAU95uiTtOXxfQ0
D0MOgYXOkZMyr/kwHQYDVR0OBBYEFFxiGptwbOfWOtMk5loHw7uqWUOnMDAGA1UdEQQpMCeBE2R3
bXcyQGluZnJhZGVhZC5vcmeBEGRhdmlkQHdvb2Rob3Uuc2UwFAYDVR0gBA0wCzAJBgdngQwBBQEC
MA4GA1UdDwEB/wQEAwIF4DAdBgNVHSUEFjAUBggrBgEFBQcDAgYIKwYBBQUHAwQwgakGA1UdHwSB
oTCBnjBNoEugSYZHaHR0cDovL2NybDMuZGlnaWNlcnQuY29tL0RpZ2lDZXJ0QXNzdXJlZEcyU01J
TUVSU0E0MDk2U0hBMzg0MjAyNENBMS5jcmwwTaBLoEmGR2h0dHA6Ly9jcmw0LmRpZ2ljZXJ0LmNv
bS9EaWdpQ2VydEFzc3VyZWRHMlNNSU1FUlNBNDA5NlNIQTM4NDIwMjRDQTEuY3JsMIGNBggrBgEF
BQcBAQSBgDB+MCQGCCsGAQUFBzABhhhodHRwOi8vb2NzcC5kaWdpY2VydC5jb20wVgYIKwYBBQUH
MAKGSmh0dHA6Ly9jYWNlcnRzLmRpZ2ljZXJ0LmNvbS9EaWdpQ2VydEFzc3VyZWRHMlNNSU1FUlNB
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
MPILe6+KD0pzhUiOb1Dy0YsAAAAAAAA=


--=-plTDkP9AmBnGddsDLe9C--
