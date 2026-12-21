Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A54E9606A31A
	for <linux-mtd@archiver.kernel.org>; Mon, 21 Dec 2026 08:51:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fqrm8zeV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=b+NECwdV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DPpGD4Mhy93RtyoSgMvHIhs+robkfGXzyf7kxjQdxWc=; b=fqrm8zeVQk9qC5zWP54uCGj7C9
	cc94cE4gyqslbLUIebk4p0IGql/7+cvc4CPkj/PWVr0ooKLnnhnPvHq0rDyXsniOFUNOEMAH1Djg/
	1CMsSBjHNeuVMfId7ryXAA123GCubGxANGwY471dxts2LbagOcgxPzU0ZxQWSaol571JgWROvXve4
	nc3IycHTAOlG+pqfIeaW/zGn1HVZ+hPzZNtXRggqNBwvJd2ggKM53F8EvTdaaUmu7XllXaMIqKvdl
	BnWRuTeX3I7JvgN2mFPWieKU2KLMUG82Gorkrwi9NusjUh5tMW7DifDoDofaAi6FR39injG/d6J1m
	qIPAh5mw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZ77-00000007Whi-1AX5;
	Mon, 21 Dec 2026 08:51:25 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfZ74-00000007Wh5-2J4Q
	for linux-mtd@lists.infradead.org;
	Mon, 21 Dec 2026 08:51:24 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 266CF1A1B11;
	Mon, 21 Dec 2026 08:51:18 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id EDC3E60360;
	Mon, 21 Dec 2026 08:51:17 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D91AE103C1ABE;
	Mon, 21 Dec 2026 09:51:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797843077; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=FURbS+8SY04zZ1oy9El5YwbePNufCfVYwPiXtIXLSF0=;
	b=b+NECwdVVsozJKAxTaA/Z9NeswhdSQLMpSBeWdm7bZzexcpifN8/9X42qKZsBUw0vzp0Vk
	G3nhrXmF1lzk1Pwzsl3ZsZLaac4niiGozqRqQLY96NM9Dmy/0LrQYtWTwhl4LkAXrutCSq
	5EgQCNQmcyMvGiVT8WaIvj1XtXt2tv02+XPDZhCaskjV5IHq8TJ1u+8TQFy481WWW/WCM1
	JkuripUQZr8/+mA0IZRqzwzEoftINo+ld7Z48rElabvDTVXUjlaiI43t/pdF1FhIlWGmYh
	BJVJUsCPZAiAmWvF1lNDQGlpP+mvWbuLzWh0mcbu7h6Z5WnP7TwQ/6VxBTwHYg==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Ziheng Wei <zihengw03@163.com>
Cc: Richard Weinberger <richard@nod.at>,  Vignesh Raghavendra
 <vigneshr@ti.com>,  linux-mtd@lists.infradead.org,
  stable@vger.kernel.org,  linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] mtd: rawnand: toshiba: handle NV-DDR in BENAND ECC
 status read
In-Reply-To: <20261221074024.318639-1-zihengw03@163.com> (Ziheng Wei's message
	of "Mon, 21 Dec 2026 15:40:24 +0800")
References: <20261220130422.209542-1-zihengw03@163.com>
	<20261221074024.318639-1-zihengw03@163.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Mon, 21 Dec 2026 09:51:13 +0100
Message-ID: <87cxqvauf2.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_005122_771146_F574ABDB 
X-CRM114-Status: GOOD (  14.61  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMjEvMTIvMjAyNiBhdCAxNTo0MDoyNCArMDgsIFppaGVuZyBXZWkgPHppaGVuZ3cwM0AxNjMu
Y29tPiB3cm90ZToKCj4gdG9zaGliYV9uYW5kX2JlbmFuZF9yZWFkX2VjY3N0YXR1c19vcCgpIHBh
c3Nlcwo+IFBTRUNfVE9fTlNFQyhzZHItPnRBRExfbWluKSB3aXRob3V0IGNoZWNraW5nIHRoZSBy
ZXR1cm4gdmFsdWUgb2YKPiBuYW5kX2dldF9zZHJfdGltaW5ncygpLiBUaGF0IGhlbHBlciByZXR1
cm5zIEVSUl9QVFIoLUVJTlZBTCkgd2hlbiB0aGUKPiBjb25maWd1cmVkIGludGVyZmFjZSBpcyBu
b3QgU0RSLiBCZWNhdXNlIG5hbmRfY2hvb3NlX2Jlc3RfbnZkZHJfdGltaW5ncygpCj4gYWxzbyB0
cmllcyBOVi1ERFIgbW9kZSAwIGZvciBub24tT05GSSBkZXZpY2VzIG9uIGNvbnRyb2xsZXJzIHRo
YXQgYWNjZXB0Cj4gaXQsIGEgQkVOQU5EIEVDQyBzdGF0dXMgcmVhZCBvbiBhbiBOVi1ERFIgaW50
ZXJmYWNlIGRlcmVmZXJlbmNlcyBhbgo+IEVSUl9QVFIuCj4KPiBJbiBhZGRpdGlvbiwgOC1iaXQg
c3RhdHVzIHJlYWRzIHdpdGggZm9yY2VfOGJpdCByZWNlaXZlIGV2ZXJ5IGJ5dGUKPiB0d2ljZSBp
biBOVi1ERFIgbW9kZSAob25jZSBwZXIgY2xvY2sgZWRnZSkuIFdpdGhvdXQgZG91YmxpbmcgdGhl
IHJlYWQKPiBsZW5ndGggaW50byBhIHRlbXBvcmFyeSBidWZmZXIgYW5kIGtlZXBpbmcgZXZlcnkg
ZXZlbiBieXRlLAo+IGVjY19zdGF0dXNbXSBvbmx5IGNhcHR1cmVzIHRoZSBmaXJzdCBoYWxmIG9m
IHRoZSBzZWN0b3JzIGR1cGxpY2F0ZWQsCj4gc28gdG9zaGliYV9uYW5kX2JlbmFuZF9lY2NzdGF0
dXMoKSBkb3VibGUtY291bnRzIGJpdGZsaXBzIGZvciB0aGUgZmlyc3QKPiBoYWxmIG9mIHRoZSBw
YWdlIGFuZCBzaWxlbnRseSBtaXNzZXMgRUNDIHN0YXR1cyAoaW5jbHVkaW5nIHVuY29ycmVjdGFi
bGUKPiBlcnJvcnMpIGZvciB0aGUgc2Vjb25kIGhhbGYuCj4KPiBVc2UgTkFORF9DT01NT05fVElN
SU5HX05TKGNvbmYsIHRBRExfbWluKSBzbyBib3RoIFNEUiBhbmQgTlYtRERSCj4gaW50ZXJmYWNl
IGNvbmZpZ3VyYXRpb25zIHN1cHBseSB0QURMX21pbi4gUmVqZWN0IG5vbi1wb3NpdGl2ZSBvcgo+
IG91dC1vZi1yYW5nZSBjaGlwLT5lY2Muc3RlcHMgKD4gVE9TSElCQV9OQU5EX01BWF9FQ0NfU1RF
UFMpIHdpdGgKPiAtRU9QTk9UU1VQUC4gV2hlbiBuYW5kX2ludGVyZmFjZV9pc19udmRkcihjb25m
KSBpcyB0cnVlLCBhbGxvY2F0ZSBhCj4gMiAqIGNoaXAtPmVjYy5zdGVwcyBieXRlIGhlYXAgYnVm
ZmVyIHZpYSBrY2FsbG9jKCkgc28gY29udHJvbGxlcnMgc3VjaAo+IGFzIGNhZGVuY2UtbmFuZC1j
b250cm9sbGVyIGRvIG5vdCBETUEtbWFwIGEgc3RhY2sgYnVmZmVyLCB0aGVuIGNvcHkKPiBldmVy
eSBldmVuIGJ5dGUgYmFjayBpbnRvIGVjY19zdGF0dXNbXSBvbiBzdWNjZXNzLCBtYXRjaGluZwo+
IG5hbmRfcmVhZGlkX29wKCkgYW5kIG5hbmRfcmVhZF9kYXRhX29wKCkgaW4gbmFuZF9iYXNlLmMu
CgpQbGVhc2UgZG8gbm90IGFuc3dlciB0byB0aGUgcHJldmlvdXMgdmVyc2lvbiBvZiB0aGUgcGF0
Y2hzZXQgd2hlbiB5b3UKc2VuZCBhIG5ldyBpdGVyYXRpb24uIHY0IHNob3VsZCBub3QgYnkgImlu
IHJlcGx5IHRvIiB2My4KClsuLi5dCgo+ICAJCXN0cnVjdCBuYW5kX29wZXJhdGlvbiBvcCA9IE5B
TkRfT1BFUkFUSU9OKGNoaXAtPmN1cl9jcywgaW5zdHJzKTsKPiArCQl1OCAqZGRyYnVmID0gTlVM
TDsKPiArCQlpbnQgaSwgcmV0Owo+ICsKPiArCQlpZiAoY2hpcC0+ZWNjLnN0ZXBzIDw9IDAgfHwK
PiArCQkgICAgY2hpcC0+ZWNjLnN0ZXBzID4gVE9TSElCQV9OQU5EX01BWF9FQ0NfU1RFUFMpCj4g
KwkJCXJldHVybiAtRU9QTk9UU1VQUDsKPiArCj4gKwkJLyogRUNDIHN0YXR1cyBieXRlcyBhcmUg
cmVjZWl2ZWQgdHdpY2UgaW4gTlYtRERSIG1vZGUgKi8KPiArCQlpZiAobmFuZF9pbnRlcmZhY2Vf
aXNfbnZkZHIoY29uZikpIHsKPiArCQkJZGRyYnVmID0ga2NhbGxvYygyLCBjaGlwLT5lY2Muc3Rl
cHMsIEdGUF9LRVJORUwpOwoKQ2FuIHlvdSBmaW5kIGEgd2F5IHRvIGF2b2lkIHRoZXNlIGFsbG9j
YXRpb25zIGluIGVhY2ggYW5kIGV2ZXJ5IEVDQwpzdGF0dXMgcmVhZD8KClRoYW5rcywKTWlxdcOo
bAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
CkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5mcmFkZWFk
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
