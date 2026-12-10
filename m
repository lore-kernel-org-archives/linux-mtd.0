Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B55AB606A31A
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 01:44:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LoIitNpR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=srJE+qcT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZMDe8qRssZ7Md/gzDrBDvkwdnfK+1KvFBNPuCx8+xBM=; b=LoIitNpRw1iC5QESfLVzJ105os
	IbAs3Tpse4EoS5zTAXrU0a7l5kAiEcDtaeZNqvQmXxKTVC5J3PukvjnHidwZfUqz1AlFJTVyVAkiZ
	GJzUGDFXAPVTQGHLIPttlYPzu0sWpbbYB/XJNXGgkVKXlraWrXZxqeknDe656ud+pGs96nyPpMo3z
	/aoThWZdEp36eIh3B3j8E/dlG6/nfe6hwUHCtX9QioCJYrBcAIuoXVAFI4x45LLP8nhdkfSGNtsIg
	aBIFVRi4yTYhxUKGUZidu6I+ZKLUcARjLcUPwcgnf4cmtBJT0Cf+CmQQ2VwaWp0r8FnnGXrxzVFf4
	CQWFvc7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbTCa-0000000Dekc-2nPE;
	Thu, 10 Dec 2026 01:44:08 +0000
Received: from mail-vk1-xa34.google.com ([2607:f8b0:4864:20::a34])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbTCV-0000000Dejc-28YQ
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 01:44:07 +0000
Received: by mail-vk1-xa34.google.com with SMTP id 71dfb90a1353d-5f02042fd22so929858e0c.2
        for <linux-mtd@lists.infradead.org>; Wed, 09 Dec 2026 17:44:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796867042; cv=none;
        d=google.com; s=arc-20260327;
        b=K/ipp0x2AfKVL6ga+dH3L0p991ytHfVzSLJ7tHUVq501u92TJW2Yoviio9VeR/VkiP
         GXbmWKayyH5LaiTG7KJu+VzoyTM+lngKOZYxo6/4YiY+N/vfxj7ELE8VHIAInBjRu3zl
         zWY91e0AXMh0b40kPmMcGJQh0jKjgMQMtgMeMsYacEZG+DNue5ZfJJ3H6m5gh68qxINi
         x+jdbBRu/MugXPQpsurApQY/Lx+PTxvAmWxoPcxUajcnNe0kyvCegzDzHfqb6fzQ2M7g
         rnac0huKCU7UfUC8Z2/vuAm42fyTRSLIdwyGCbe+4bXQCIJY7OKemTujC9GkoKRlGD96
         kjBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0qhcvssmTYR6tXgQDim9Ljg+m5w9X34HoqLcQO+3iDs=;
        fh=atdw7Lt8K2FQOkH1Z/CdW0kMjZ9ag2imlZSafxHqCME=;
        b=a4XuMd7g2rsTsbQdMf3gvvYyxw4wilhCxBSQlevw42JdViAXL29zzaI6H1dQL5LykB
         r0ejv8FYkW+EKGFypbcqpx33kh8fBCATYNNmyeuIogzQP8gf/XusEog60IxcdbceT1vX
         760jCpz1KQieD7d8UlrS4Ws0YHzUXFsZYiLZtmXLmyP0HkpdjirhCgpSVw5f69KR6ZoO
         fLs07rc7obBN/wixM4m+l/1WPtclLySZfh7/RyhGY9m/VuaNUq+6zq2Pqf2yRBJqaCho
         RWZJR6jHEcUjRYq2j7cZo9JcWtqiynas/hz/38FpZWoordrbrbJmD0BcALIPU+gW/J+9
         TsFg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796867042; x=1797471842; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0qhcvssmTYR6tXgQDim9Ljg+m5w9X34HoqLcQO+3iDs=;
        b=srJE+qcTp+Jn/lHMG//mDrWKBGwys7BtIY9SKSh48QUkEzoIvbGQKHCc7gMKo1Axme
         7MLJzmmpAsOvxHOzQKkrTcQ5gcJ+AB8JrHnUHx472RQyABW+bdJ1A53paUqSs4fqvnAx
         NWl95eONMZ6cYSP1vtiKcmnIVJIJ+IGtKdIW2CNb4wUMg1yu/s4DD+wFSN4fCVoRZaq/
         BA0uZKNGDmwABfwrae3Ck1n9A6m7J+w/hVKm50pnbKmtfNiWeNy0GKNEtg3sMQUL4K8b
         eiNPfW72H8rWLtMfNT2JTXOSCpvxoXUt2eP8zugaIO3RPS3nAQ70ZmcCkSQofQO/phSR
         BFbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796867042; x=1797471842;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0qhcvssmTYR6tXgQDim9Ljg+m5w9X34HoqLcQO+3iDs=;
        b=BBu0/V1ELJztNt32VRiG2IfBgSCoKyti9O9BiQTOh9/U0g4cGkx8JpRMvTtzgDsu0J
         y8I3K4HFlQJ+diFHaZQ96zVpZFZU4usfy2pi0vHsZamS0wSSl7cgipFhncZzMTTfErul
         j/IGsmwUwWxmLCc6Zz2Idt0BRv9uEGQOT6mnftjKbeCSQUBnmzI7LWDG/MCZkc816XA2
         PiG0MoNpyia9pfu2FeJzYLJs/A5ZsZYmcdXzcmEJjTmrugDRua/TmhLPGYCCSTqmN3Ho
         W67VrHpdity/fFZjze3WE3X9kxFxEhvd/tfOpRNAiHWt/2D/MJJ3RDmGsV6EkECtM/Ib
         9uOQ==
X-Forwarded-Encrypted: i=1; AL+hErF576L+jluR6gPCEcmoFjMGfRZA8vg8gaGhcZ4DyjhwrRIo/EuM958405kHcfyL+W5mGG3PC6wTNW4=@lists.infradead.org
X-Gm-Message-State: AB4q+uHml+IZs4Dw5Ph1VerX4pmnfELtD2Pntokh7WYR2Pd3K+22u1kI
	Ib0Pc50Cg+LUaU1kQqiHFmgTNDW/7XrXo+YHYq07pERXiFKSRtYqQfbcicIG5WjyhDNBnerdgGB
	U3LgrjIPznXGPaH2llqhw3Gf4QRTLB4f7dCmqLGI=
X-Gm-Gg: AZFdTZcq4MWz4HV03l9kMQSP2apcGDT2Eidp4mh3M+POSJ3SNr9uqMv/AbU1i+rAa3e
	AVZPF7lJiY0SOK9+ywl3NNkdEq6A6mF3ChK5thzvUtYqV9nrwYeiyuwnZZsGaCvUEUvtv/lRfmT
	FumwgPt3t72lcLUq2dEt8zczgdFAiNWoFodKmpFHBrWYg5kLXsH7azUqWQC7ML1Z3BSxY7xChsF
	Wwj9N1pSBS4jjK65AxIDthWABejvwo3/3Q4sLqSL515MT0oTTqq3sHCFPwdFIfrNUpFIJRvTzPH
	sz8EHDCra783rNCgR4Pkqy7NkTHT7sZJhWu8VCi8E+v6GUEOkKDXdGxRXc+IwnniX+6DqusFar5
	ksBYAZCpiNMIPCE009VvOsJiAZwS4xzELqH8Y38oG4ZPE33LjMkqmjeawbCC6dGpWYZ4RLb18t5
	0ObTSqF7ZOlTX1+lH1lwxvPqMmP5RSaUGebRyl/yjTNqnTTogEcAwNURt8r8Dpjh9b7El29valL
	pdJ6KCmXSZBc94iibjAi6KZboetS0d8H75C43/Vwj861vkF/5IG
X-Received: by 2002:a05:6122:514:b0:5f0:31b5:2d9e with SMTP id
 71dfb90a1353d-5f0532cc915mr2577821e0c.12.1796867041975; Wed, 09 Dec 2026
 17:44:01 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209-submit-mtdchar-page-chunking-v1-v7-0-8ea7696705cc@gmail.com>
 <20261209-submit-mtdchar-page-chunking-v1-v7-1-8ea7696705cc@gmail.com> <sashiko-outbox-259946@kernel.org>
In-Reply-To: <sashiko-outbox-259946@kernel.org>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 9 Dec 2026 18:43:50 -0700
X-Gm-Features: Aa3M54oiaGDpG9PabmdKNPu7MITvugT94sIsWEa9AgM2Bcr0jfWWxPamL4io59I
Message-ID: <CADvTj4orb4usZFJpAsPncgEmke8bggrgOJ2BXJBxhTZQ4UZK1w@mail.gmail.com>
Subject: Re: [PATCH v7 1/5] mtd: concat: pass each member only the spare bytes
 of its own pages
To: sashiko-reviews@lists.linux.dev
Cc: Miquel Raynal <miquel.raynal@bootlin.com>, Richard Weinberger <richard@nod.at>, 
	Vignesh Raghavendra <vigneshr@ti.com>, =?UTF-8?B?TWljaGHFgiBLxJlwaWXFhA==?= <kernel@kempniu.pl>, 
	David Woodhouse <dwmw2@infradead.org>, linux-mtd@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_174403_568369_6FFFD107 
X-CRM114-Status: GOOD (  26.77  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCBEZWMgOSwgMjAyNiBhdCA1OjQ14oCvUE0gPHNhc2hpa28tYm90QGtlcm5lbC5vcmc+
IHdyb3RlOgo+Cj4gVGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSBy
ZXZpZXcgZm91bmQgMSBwb3RlbnRpYWwKPiBpc3N1ZSB0byBjb25zaWRlcjoKPiAtIFtNZWRpdW1d
IG10ZDogY29uY2F0X2xpbWl0X29wcygpIGFuZCBjb25jYXRfe3JlYWQsd3JpdGV9X29vYigpIGln
bm9yZQo+ICAgZGV2b3BzLm9vYm9mZnMKPiAtLQo+Cj4gY29tbWl0IDA1MDlmOWExNTQwNmFlN2Q2
ZDM4Y2FkZTQ3NDBkYTU2YzAyYjM3YjQKPiBBdXRob3I6IEphbWVzIEhpbGxpYXJkIDxqYW1lcy5o
aWxsaWFyZDFAZ21haWwuY29tPgo+Cj4gbXRkOiBjb25jYXQ6IHBhc3MgZWFjaCBtZW1iZXIgb25s
eSB0aGUgc3BhcmUgYnl0ZXMgb2YgaXRzIG93biBwYWdlcwo+Cj4gVGhpcyBjb21taXQgYWRkcyBj
b25jYXRfbGltaXRfb3BzKCkgdG8gY2xhbXAgZWFjaCBzdWJkZXZpY2UncyBPT0IgdHJhbnNmZXIK
PiBsZW5ndGggdG8gaXRzIHJlbWFpbmluZyBzcGFyZSBhcmVhIGluIGNvbmNhdF9yZWFkX29vYigp
IGFuZAo+IGNvbmNhdF93cml0ZV9vb2IoKSwgYW5kIGZpeGVzIGNvbmNhdF9yZWFkX29vYigpIHRv
IGFkdmFuY2UgZGV2b3BzLm9vYmJ1ZiBieQo+IGRldm9wcy5vb2JyZXRsZW4uCj4KPiA+IGRpZmYg
LS1naXQgYS9kcml2ZXJzL210ZC9tdGRjb25jYXQuYyBiL2RyaXZlcnMvbXRkL210ZGNvbmNhdC5j
Cj4gPiBpbmRleCAzNTRjYzcxY2Q3MjJkLi5kNDA5YjM1ODBhNDgxIDEwMDY0NAo+ID4gLS0tIGEv
ZHJpdmVycy9tdGQvbXRkY29uY2F0LmMKPiA+ICsrKyBiL2RyaXZlcnMvbXRkL210ZGNvbmNhdC5j
Cj4gPiBAQCAtMjQ0LDYgKzI0NCwzMSBAQCBjb25jYXRfd3JpdGV2KHN0cnVjdCBtdGRfaW5mbyAq
bXRkLCBjb25zdCBzdHJ1Y3Qga3ZlYyAqdmVjcywKPiA+ICAgICAgIHJldHVybiBlcnI7Cj4gPiAg
fQo+ID4KPiA+ICsvKgo+ID4gKyAqIExpbWl0IEBkZXZvcHMgdG8gdGhlIHBhcnQgb2YgdGhlIHJl
cXVlc3QgdGhhdCBAc3ViZGV2IGhvbGRzIGZyb20gQGZyb20uCj4gPiArICogU3BhcmUgYnl0ZXMg
Y29udGludWUgb24gdGhlIG5leHQgbWVtYmVyIG9ubHkgd2l0aCB0aGUgZGF0YSwgb3Igd2hlbgo+
ID4gKyAqIHRoZXJlIGlzIG5vIGRhdGEuCj4gPiArICovCj4gPiArc3RhdGljIHZvaWQgY29uY2F0
X2xpbWl0X29wcyhzdHJ1Y3QgbXRkX2luZm8gKnN1YmRldiwgbG9mZl90IGZyb20sCj4gPiArICAg
ICAgICAgICAgICAgICAgICAgICAgICBzdHJ1Y3QgbXRkX29vYl9vcHMgKmRldm9wcykKPiA+ICt7
Cj4gPiArICAgICB1MzIgcGFnZXM7Cj4gPiArICAgICB1NjQgYXZhaWw7Cj4gPiArCj4gPiArICAg
ICAvKiBUaGUgZGF0YSBlbmRzIGhlcmU6IHRoZSBtZW1iZXIgaGFuZGxlcyBhbGwgcmVtYWluaW5n
IHNwYXJlIGJ5dGVzICovCj4gPiArICAgICBpZiAoZGV2b3BzLT5kYXRidWYgJiYgZnJvbSArIGRl
dm9wcy0+bGVuIDw9IHN1YmRldi0+c2l6ZSkKPiA+ICsgICAgICAgICAgICAgcmV0dXJuOwo+ID4g
Kwo+ID4gKyAgICAgZGV2b3BzLT5sZW4gPSBtaW5fdCh1NjQsIGRldm9wcy0+bGVuLCBzdWJkZXYt
PnNpemUgLSBmcm9tKTsKPiA+ICsKPiA+ICsgICAgIHBhZ2VzID0gbXRkX2Rpdl9ieV93cyhzdWJk
ZXYtPnNpemUsIHN1YmRldikgLQo+ID4gKyAgICAgICAgICAgICBtdGRfZGl2X2J5X3dzKGZyb20s
IHN1YmRldik7Cj4gPiArICAgICBhdmFpbCA9IG11bF91MzJfdTMyKHBhZ2VzLCBtdGRfb29iYXZh
aWwoc3ViZGV2LCBkZXZvcHMpKTsKPiA+ICsgICAgIC8qIEEgbWVtYmVyIHdpdGggbm8gc3BhcmUg
YXJlYSBsZWZ0IHJlamVjdHMgdGhlIHJlcXVlc3QgaXRzZWxmICovCj4gPiArICAgICBpZiAoYXZh
aWwpCj4gPiArICAgICAgICAgICAgIGRldm9wcy0+b29ibGVuID0gbWluX3QodTY0LCBkZXZvcHMt
Pm9vYmxlbiwgYXZhaWwpOwo+ID4gK30KPgo+IFtTZXZlcml0eTogTWVkaXVtXQo+IFNob3VsZCBj
b25jYXRfbGltaXRfb3BzKCkgc3VidHJhY3QgZGV2b3BzLT5vb2JvZmZzIGZyb20gYXZhaWwgd2hl
biBjbGFtcGluZwo+IGRldm9wcy0+b29ibGVuPwo+Cj4gbXRkX2NoZWNrX29vYl9vcHMoKSBzdWJ0
cmFjdHMgb3BzLT5vb2JvZmZzIHdoZW4gY29tcHV0aW5nIG1heG9vYmxlbiwgc28gYQo+IGNyb3Nz
LW1lbWJlciByZXF1ZXN0IHdpdGggYSBub24temVybyBvb2JvZmZzIGNhbiBiZSBjbGFtcGVkIHRv
IGF2YWlsIGFuZAo+IHN0aWxsIGZhaWwgd2l0aCAtRUlOVkFMIG9uIHRoZSBzdGFydGluZyBzdWJk
ZXZpY2UuCgpBIHJlcXVlc3Qgd2l0aCBhIG5vbi16ZXJvIG9vYm9mZnMgZ2V0cyB0aGUgc2FtZSBy
ZXN1bHQgYXMgYmVmb3JlIHRoaXMKcGF0Y2guIElmIGl0cyBzcGFyZSBieXRlcyBmaXQgaW4gdGhl
IG1lbWJlcidzIHNwYXJlIGFyZWFzIGFmdGVyIHRoZQpvZmZzZXQsIHRoZSBsaW1pdCBsZWF2ZXMg
dGhlbSB1bmNoYW5nZWQuIElmIHRoZXkgZG8gbm90LCB0aGUgbWVtYmVyCnJlamVjdHMgdGhlbSBi
ZWZvcmUgYW55IEkvTywgd2hldGhlciBpdCByZWNlaXZlcyBhbGwgb2YgdGhlbSwgYXMKYmVmb3Jl
LCBvciBhdmFpbCBieXRlcywgYXMgbm93LgoKPiBBbHNvLCB3aGVuIGFkdmFuY2luZyB0byB0aGUg
bmV4dCBtZW1iZXIsIGNvbmNhdF9yZWFkX29vYigpIGFuZAo+IGNvbmNhdF93cml0ZV9vb2IoKSBy
ZXNldCBmcm9tL3RvIHRvIDAgd2l0aG91dCBjbGVhcmluZyBkZXZvcHMub29ib2Zmcy4KPiBCZWNh
dXNlIG9vYm9mZnMgb25seSBhcHBsaWVzIHRvIHRoZSBpbml0aWFsIHBhZ2Ugb2YgYSBtdWx0aS1w
YWdlIE9PQiB0cmFuc2Zlcgo+IChhcyBpbiBtdGRfaW9fZW11bGF0ZWRfc2xjKCkpLCBzdWJzZXF1
ZW50IG1lbWJlcnMgd2lsbCBza2lwIHRoZSBmaXJzdCBvb2JvZmZzCj4gYnl0ZXMgb2YgdGhlaXIg
cGFnZSAwIHNwYXJlIGFyZWEsIHNoaWZ0aW5nIHNwYXJlIHJlYWRzIGFuZCB3cml0ZXMgb3IgZmFp
bGluZwo+IHdpdGggLUVJTlZBTC4KClRoZSBtZW1iZXJzIGRvIG5vdCBhZ3JlZSBvbiB0aGF0LiBS
YXcgTkFORCBhcHBsaWVzIG9vYm9mZnMgdG8gZXZlcnkKcGFnZSBvZiBhIGNvbWJpbmVkIHJlYWQs
IGluIG5hbmRfdHJhbnNmZXJfb29iKCksIGFuZCByZWplY3RzIG11bHRpLXBhZ2UKT09CIHdyaXRl
cyB3aXRoIGFuIG9mZnNldC4gU1BJLU5BTkQgYW5kIFNMQyBlbXVsYXRpb24gYXBwbHkgaXQgdG8g
dGhlCmZpcnN0IHBhZ2Ugb25seS4gVGhlIGluLXRyZWUgY2FsbGVycyB0aGF0IHBhc3MgYSBub24t
emVybyBvb2JvZmZzIHRvCm10ZF9yZWFkX29vYigpIG9yIG10ZF93cml0ZV9vb2IoKSwgTUVNUkVB
RE9PQiwgTUVNV1JJVEVPT0IsIE5GVEwsIElORlRMCmFuZCBvb2J0ZXN0LCBhbGwgdHJhbnNmZXIg
YXQgbW9zdCBvbmUgcGFnZSwgc28gbm9uZSBvZiB0aGVtIHNlbmRzIGFuCm9mZnNldCBvbiB0byBh
IHNlY29uZCBtZW1iZXIuCgo+IENsYW1waW5nIGRldm9wcy0+b29ibGVuIHRvIGF2YWlsIC0gZGV2
b3BzLT5vb2JvZmZzIHdoZW4KPiBhdmFpbCA+IGRldm9wcy0+b29ib2ZmcyBhbmQgcmVzZXR0aW5n
IGRldm9wcy5vb2JvZmZzID0gMCBhbG9uZ3NpZGUKPiBmcm9tID0gMCAvIHRvID0gMCB3b3VsZCBo
YW5kbGUgbm9uLXplcm8gb29ib2ZmcyBhY3Jvc3MgbWVtYmVycy4KClRoYXQgd291bGQgZ2l2ZSBj
b25jYXQgYSBtZWFuaW5nIGZvciB0aGUgb2Zmc2V0IG9uIGxhdGVyIG1lbWJlcnMgdGhhdApyYXcg
TkFORCBtZW1iZXJzIGRvIG5vdCBzaGFyZSwgZm9yIHJlcXVlc3RzIG5vIGluLXRyZWUgdXNlciBz
ZW5kcy4KCj4KPiAtLQo+IFNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYv
Iy9wYXRjaHNldC8yMDI2MTIwOS1zdWJtaXQtbXRkY2hhci1wYWdlLWNodW5raW5nLXYxLXY3LTAt
OGVhNzY5NjcwNWNjQGdtYWlsLmNvbT9wYXJ0PTEKCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5n
IGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1t
dGQvCg==
