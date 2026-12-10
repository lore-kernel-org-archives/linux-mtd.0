Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49C09606A681
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 10:51:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qYYsJTPi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rfFJZKx0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oo2C8wCN9B1fABHdMX7lMv0Wncw+5DNgGC7PXnDCAyE=; b=qYYsJTPinRsGqPVZxrx0dSrHet
	N4G2N1a6RMwVIS8ou8oy02fXzolMA0v7VXGG4w3sRCcmM9lLyMOhG2K5PuAG0NW4A4eEazIZyG862
	KmEG6pRfaXvF5HKJLOMMomER9WhXvr9GaXCIJEmu2cMy4VTPZCzgWJnbDAx61qBy3j7LYNBP0RbT7
	op8dUjkq4kYwZRAx09HXTtccCZ11VpAMllMYRlsBStnVJ82SNl96roDZXc5Vxb2ljDXstb+PDoxoJ
	7n/DvdWUPrvwyCjXY3Oi+JSBmkFrawNsbyn9w19+tN5gI6zUpsJgJ3eQDY8tVHmVUoVq+SrdGySdq
	0tHCzIEw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbka-0000000Ecro-08Kp;
	Thu, 10 Dec 2026 10:51:48 +0000
Received: from mail-ua1-x936.google.com ([2607:f8b0:4864:20::936])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbbkX-0000000EcrJ-1RNq
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 10:51:46 +0000
Received: by mail-ua1-x936.google.com with SMTP id a1e0cc1a2514c-9851592ada1so443863241.0
        for <linux-mtd@lists.infradead.org>; Thu, 10 Dec 2026 02:51:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796899904; cv=none;
        d=google.com; s=arc-20260327;
        b=WF0VIr75sxgJQ7y5Ceb3vhqtksTeMtmy3HwH9f+a143wEtlk1BNL51jvezvv8Z/s1d
         /gmGAJcAmy0C0zptIEilsBSRoTbw+p/FSwSS6Lim4whMhMMd2NI1+JcgYwwjCLKXiw7+
         4/Scokut+TbJbsPMeA/LZGjHGmW2lQ60hk1EYt0HQ16GRAdmnnVDmW76rTcg1NE6LqDe
         manyij9AvxWTAlY1t+yEk2MuDmhTvid1u5wrf0aADmQLcIg1duOQZp5FsziHzppKUEMe
         l6MCF1w5YF8LQmLxDWQKJTxIKgU2M/M3vuwikuv0T0IRGqYHAPGTrcMJYpQk0AcUJalv
         jKfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ir/M0oEgiGKPQ2EITYWsWFPwAoDDVZP02ZUU3hdEPQw=;
        fh=IqXtPs5LLjcBw7YXFxrMjo0WFhQRCJNmuULZa+n36Po=;
        b=OOwt9FM0We/0u4lzaRS0LtpoQk4RNABRjfSiNZNSPz58MYaEt5PpwLljkdO+jeEgWM
         oQJoC+76IdyMRL0WQzHglhjuhLmtgyozKzeozySClHlO52LylwAIQjJZrqA32cxQoZOC
         SGqS1bzgQQWW9W2+8u7LzDIgLHs1FETbxB4Va3mU1kdiNNaXTLW/0mxGt6R/u1QzPxNJ
         nCrKGvSjuJ7Xc7A/2OUB/1Hdgx2Nke8CnQMuA2swv54sTse22NQm0c2LuGnreBrz4r0h
         CA7xYvkVFbm3Pvxo5/bfPyiIYngbsLmGpqrh6muQZYdibd79cylaugd534nJ4Dse/lc6
         GfgA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796899904; x=1797504704; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ir/M0oEgiGKPQ2EITYWsWFPwAoDDVZP02ZUU3hdEPQw=;
        b=rfFJZKx0wMKYC8VxBw2vShtT3asjCv2qsu6fpVT+26mIWOsY/AHUQWvdZjUUfTsFAL
         +Mo/I62qnkVi6+qie7BpGE1f3JpChoDNIJlI4MOAab9sr7MkzrbLl562Bn3yOIq9ZIW/
         yu52OkmXWsGbpeZsWpMfxsy5+StTf8kIP/U+5OyUqqZCYdmiyFA/I93hxEEHz3bB4D2g
         G8I4pLbU07x+/mg/7OKLWwqmMMOFKRcqwouoGZ7OUti/sP0Ia2bpkgvN1OZNq+FEX6P+
         9oX5SpVWh/+RBCwoX8CZ/9DXaBYjoiTHDIqhiBnB9YforEO9BCT3AmaEMhG+n1akmKj5
         jm7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796899904; x=1797504704;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ir/M0oEgiGKPQ2EITYWsWFPwAoDDVZP02ZUU3hdEPQw=;
        b=zRBcBiycNMwdKJ0e9kBzlPlMPqgBvyik10hJw9DGGqDKuh7/YojyG0LSeuh/ILHD4V
         j3uqpRFop8sqTQb+joJMVpTc2FSRVKVsnoUgD4RTtZfcWxt3p32Lo8wwyG6uMLdqj5Og
         D2Y/9HnJ1uJuLyOnfRsoQbFSAxw0S+T1SD/3tnozbwnuretI4rdelRN++OFwIaoLNbP0
         aDgcmTgLtzPSbyNwt9kbX/01DXFlzBozY2OlMIzroRvte4h5yiA9pV5nlr7hGW64g0FC
         JBsPrF6QLck52Q0WmK43H9lMT8+iimAu2yNEVFcVW2YXyv+zlSOEhOw7Rh18i921YxT6
         rcww==
X-Forwarded-Encrypted: i=1; AL+hErHDLMkUVDB0FSNtqOo9ucixHbVMSSyFjoprXBaWZHN3L11Prsb6MAgUg1s27RUUQGOzr+hXvpotB5s=@lists.infradead.org
X-Gm-Message-State: AB4q+uGGmlNWbdJAjMsavDCoaKJUXI43aLAjyvAk5thUPFDxdlMQEcMW
	SfAt9HUUWHP6/bITBMMKBjt2lt2HgcDNysT6LjjadkmT2sZXj41axRS+6dauP7pILjgS/fhXLCK
	yI7zdDFH7p7Sxygwuyou12d7hmcpl7LY=
X-Gm-Gg: AZFdTZct4TEHLuTriqVT5ghjpcRxBrWwJkKWBlI8V9aG/kTj+jFCiu812YIYvuO0oSj
	8hwlBG2xVBvpTk2UdZ9JKhxMcPiO+zZE5rDk/ydziD44fqdsawSX0hIV6Z/+V+ZUvx4ho6OYLX/
	jtUGiX0SfMqeomMLBuLlZq2StA4BIWKwtUYOyFIhCp4UbuWsAOp/gMMCoOp/wrRH/XLElLRDKYo
	dXLoffmZnc+LrqI5nkHg82nCRskFyj9nW0H2Zqho+K5C/tkAaApgygtZR8Fl5ye/KNNIkREECsL
	eP09qnukilSeOZafpw9YXVQw9O62RkRr1xHry4fZPhdOAMiUkNS48I4zj8kAp0Xxv2tEYe/wCLk
	3KhN7aCi8/J+1a4qWA6MTSuxIT3EtYI53LkMN+vBmMag8/9ZCvxjOWaUR5FW5nArePP6vG2A94G
	a0zAC9st+la08fMIRIF3VlY4oVmMwq1uGTpkdxTgGsE7tjENK9pUwnK15g3k46RQEstukvOL/qt
	x0OkloKjW8lvvpXKNb9Ygu25OWiZyDQNOZOJLftYV88XW2+etRx
X-Received: by 2002:a05:6102:149a:b0:7db:153e:1a13 with SMTP id
 ada2fe7eead31-7db48879377mr3351982137.0.1796899903949; Thu, 10 Dec 2026
 02:51:43 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204-submit-onenand-oob-fixes-v1-v1-0-6c68634d239b@gmail.com>
 <875wx24tc9.fsf@bootlin.com> <CADvTj4or00hPNhWjqSELJ0OMW9aMw1tquey5XYPNMTA6sMDjgw@mail.gmail.com>
 <878q1x1lfe.fsf@bootlin.com>
In-Reply-To: <878q1x1lfe.fsf@bootlin.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 03:51:33 -0700
X-Gm-Features: Aa3M54pSDPsLTvuTzVPTSNBYUtQOYAdvIYYecUt6YjlMeMtPvMPomDDDY6ETWiE
Message-ID: <CADvTj4oAjDujsQOPdudwNpphkFdFrmArsoVvtst12Dz2x=nTOw@mail.gmail.com>
Subject: Re: [PATCH 0/2] mtd: onenand: fix OOB transfer lengths and offsets
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Kyungmin Park <kyungmin.park@samsung.com>, Richard Weinberger <richard@nod.at>, 
	Vignesh Raghavendra <vigneshr@ti.com>, Thomas Gleixner <tglx@kernel.org>, 
	Thomas Gleixner <tglx@cruncher.tec.linutronix.de>, linux-mtd@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_025145_393947_64722100 
X-CRM114-Status: GOOD (  28.17  )
X-Spam-Score: -1.9 (-)
X-BeenThere: linux-mtd@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux MTD discussion mailing list <linux-mtd.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mtd/>
List-Post: <mailto:linux-mtd@lists.infradead.org>
List-Help: <mailto:linux-mtd-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mtd>,
 <mailto:linux-mtd-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCBEZWMgMTAsIDIwMjYgYXQgMzoyNuKAr0FNIE1pcXVlbCBSYXluYWwgPG1pcXVlbC5y
YXluYWxAYm9vdGxpbi5jb20+IHdyb3RlOgo+Cj4gT24gMTAvMTIvMjAyNiBhdCAwMjo0NDo0NyAt
MDcsIEphbWVzIEhpbGxpYXJkIDxqYW1lcy5oaWxsaWFyZDFAZ21haWwuY29tPiB3cm90ZToKPgo+
ID4gT24gV2VkLCBEZWMgOSwgMjAyNiBhdCAzOjU04oCvQU0gTWlxdWVsIFJheW5hbCA8bWlxdWVs
LnJheW5hbEBib290bGluLmNvbT4gd3JvdGU6Cj4gPj4KPiA+PiBPbiAwNC8xMi8yMDI2IGF0IDIz
OjUzOjMyIC0wNywgSmFtZXMgSGlsbGlhcmQgPGphbWVzLmhpbGxpYXJkMUBnbWFpbC5jb20+IHdy
b3RlOgo+ID4+Cj4gPj4gPiBBIHNwYXJlLW9ubHkgcmVhZCB0aGF0IGVuZHMgcGFydHdheSB0aHJv
dWdoIGl0cyBsYXN0IHBhZ2UgY2FuIGNvcHkgbW9yZQo+ID4+ID4gYnl0ZXMgdGhhbiByZXF1ZXN0
ZWQuIFNlcGFyYXRlbHksIE9uZU5BTkQgdXNlcyBsb3cgYml0cyBvZiB0aGUgbWFpbgo+ID4+ID4g
ZGF0YSBhZGRyZXNzIHRvIHNlbGVjdCBzcGFyZSBieXRlcywgc28gYSByZWFkIG9yIHdyaXRlIGNh
biBzdGFydCBhdCB0aGUKPiA+PiA+IHdyb25nIHBvc2l0aW9uIHdpdGhpbiB0aGUgc3BhcmUgYXJl
YS4KPiA+PiA+Cj4gPj4gPiBMaW1pdCB0aGUgbGFzdCByZWFkIHRvIHRoZSBieXRlcyBzdGlsbCBy
ZXF1ZXN0ZWQuIFRha2UgdGhlIHNwYXJlCj4gPj4gPiBvZmZzZXQgZnJvbSB0aGUgT09CIHJlcXVl
c3QgYW5kIGhhdmUgdGhlIGJhZC1ibG9jayBtYXJrZXIgd3JpdGVyIHBhc3MKPiA+PiA+IGl0cyBv
ZmZzZXQgdGhlcmUgYXMgd2VsbC4KPiA+PiA+Cj4gPj4gPiBTaWduZWQtb2ZmLWJ5OiBKYW1lcyBI
aWxsaWFyZCA8amFtZXMuaGlsbGlhcmQxQGdtYWlsLmNvbT4KPiA+PiA+Cj4gPj4gPiAtLS0KPiA+
PiA+IEphbWVzIEhpbGxpYXJkICgyKToKPiA+PiA+ICAgICAgIG10ZDogb25lbmFuZDogbGltaXQg
dGhlIGxhc3Qgc3BhcmUtYXJlYSByZWFkIHRvIHRoZSByZW1haW5pbmcgYnl0ZXMKPiA+PiA+ICAg
ICAgIG10ZDogb25lbmFuZDogdGFrZSB0aGUgc3BhcmUtYXJlYSBjb2x1bW4gZnJvbSB0aGUgT09C
IHJlcXVlc3QKPiA+PiA+Cj4gPj4gPiAgZHJpdmVycy9tdGQvbmFuZC9vbmVuYW5kL29uZW5hbmRf
YmFzZS5jIHwgMTMwICsrKysrKysrKystLS0tLS0tLS0tLS0tLS0tLS0tLS0tCj4gPj4gPiAgMSBm
aWxlIGNoYW5nZWQsIDQwIGluc2VydGlvbnMoKyksIDkwIGRlbGV0aW9ucygtKQo+ID4+ID4gLS0t
Cj4gPj4gPiBiYXNlLWNvbW1pdDogNGU1NDU3ZmNiYzE0ZDIxZTdjMDA0YzMxNTllNzhmYzYzODM4
MDI5ZQo+ID4+ID4gYmFzZS10cmVlOiBnaXQ6Ly9naXQua2VybmVsLm9yZy9wdWIvc2NtL2xpbnV4
L2tlcm5lbC9naXQvbXRkL2xpbnV4LmdpdCBtdGQvbmV4dAo+ID4+ID4gY2hhbmdlLWlkOiAyMDI2
MTIwNC1zdWJtaXQtb25lbmFuZC1vb2ItZml4ZXMtdjEtMTBkYjM0N2NmNGJjCj4gPj4KPiA+PiBQ
cmVyZXF1aXNpdGVzIGFyZSBub3QgcmVsZXZhbnQuIFRoZSBvbmVuYW5kIHBhdGNoIHNldCBzaG91
bGQgYmUKPiA+PiBpbmRlcGVuZGVudC4gUGxlYXNlIGJhc2UgYWxsIHlvdXIgc2VyaWVzIG9uIG5h
bmQvbmV4dCBvciBtdGQvbmV4dCwgbm90Cj4gPj4gb24geW91ciBvdGhlciBzZXJpZXMuIE90aGVy
d2lzZSB3aGVuIEkgYXBwbHkgdGhlbSBpdCBjcmVhdGVzIGFuIGFic29sdXRlCj4gPj4gbWVzcyBh
bmQgYSBsb3Qgb2YgY29uZmxpY3RzLiBPcmRlciBhbmQgcGFjZSB0aGUgc3VibWlzc2lvbnMgaWYg
bmVlZGVkLgo+ID4KPiA+IEkgYmFzZWQgdGhlc2UgdHdvIE9uZU5BTkQgcGF0Y2hlcyBkaXJlY3Rs
eSBvbiA0ZTU0NTdmY2JjMTQsIHdoaWNoIHdhcwo+ID4gdGhlIHRpcCBvZiBtdGQvbmV4dCB3aGVu
IEkgcG9zdGVkIHRoZW0uIE5laXRoZXIgcGF0Y2ggZGVwZW5kcyBvbiB0aGUKPiA+IG10ZGNoYXIg
c2VyaWVzIG9yIGFueSBvdGhlciBzZXJpZXMuCj4gPgo+ID4gSSByZWNoZWNrZWQgYm90aCBwYXRj
aGVzIGZyb20gbG9yZS4gVGhleSBhcHBseSBjbGVhbmx5LCBpbiBvcmRlciwgdG8KPiA+IG5hbmQv
bmV4dCBhdCA5MWQ2N2U5Y2I5MDcgYW5kIHRvIG10ZC9uZXh0IGF0IDkyMWFlN2I3ODRlZCwgd2l0
aCBubwo+ID4gb3RoZXIgcGF0Y2hlcyBuZWVkZWQgZmlyc3QuCj4KPiBJIGRvbid0IGtub3csIHRo
ZXkgcHVsbGVkIG1hbnkgb2YgeW91IG90aGVyIHBhdGNoZXMuIFRoZSBkZXBlbmRlbmNpZXMKPiBu
ZWVkIGZpeGluZy4gWW91IGNhbiBtYXliZSByZXRyeSBzaW5jZSBJIHVwZGF0ZWQgdGhlIHRpcC4g
WW91IHByb2JhYmx5Cj4gZG9uJ3QgbmVlZCBkZXBzIGF0IGFsbCBpbiB0aGlzIGNhc2UgYWN0dWFs
bHkuCgpJJ20gY29uZnVzZWQsIG5vbmUgb2YgdGhlIG1ldGFkYXRhIHNwZWNpZmllcyBhbnkgcHJl
cmVxdWlzaXRlcyBpbgp0aGlzIHNlcmllcyBhdCBhbGwuIEkgZG91YmxlIGNoZWNrZWQgdGhpcyBh
cHBsaWVzLCB0aGUgbWV0YWRhdGEgZm9ybWF0CmlzIHNsaWdodGx5IGRpZmZlcmVudCBoZXJlIHNp
bmNlIEknbSB1c2luZyBhIHByZS1yZWxlYXNlIGI0IGJ1dCBub25lCm9mIHdoYXQgaXMgc3BlY2lm
aWVkIGhlcmUgaXMgYSBkZXBlbmRlbmN5IGFuZCBzaG91bGQgd29yayBmaW5lIGluCm9sZGVyIGI0
IHZlcnNpb25zLgoKV2hlbiBzcGVjaWZ5aW5nIGEgZGVwZW5kZW5jeSBpbiBiNCB5b3Ugd291bGQg
c2VlIHRhZ3MgbGlrZSB0aGVzZToKcHJlcmVxdWlzaXRlLWNoYW5nZS1pZApwcmVyZXF1aXNpdGUt
bWVzc2FnZS1pZApwcmVyZXF1aXNpdGUtcGF0Y2gtaWQKCj4KCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBt
YWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9s
aW51eC1tdGQvCg==
