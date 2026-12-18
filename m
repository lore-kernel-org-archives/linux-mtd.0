Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECCDC60A2618
	for <linux-mtd@archiver.kernel.org>; Fri, 18 Dec 2026 10:13:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zm3xHxtU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=y0yjVODJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Xq0kTZeOpLgTflXeKoN/DmkEIOgUCe3TUhdHrHLsGkA=; b=zm3xHxtUE2vgNeXpP7vRx5MkQl
	ZeONYJ0T04mpLSzLkQhMEUvTBgZMb3c/thQHgWBIYgf7Dy6IHzeZAqOxdQ1W3Faq2g+rPRjF2p+4Q
	ymIkYfkWTCNaaoMseZF77mHIjq/WEMggQmSfbs1SBdsIwhNwNFbd/ldcR4xh8/ymptP7QFR0uE6Cj
	SLuY4CtdlXMwBrVthkJN/BNenkS1De1T8F8Q4zPmXNBBiU/2ucY9iNE2TYErqm03oFnY5OlgxuH7Z
	z3IF+svzA8rbzjC3Ocsv/R9WxHF3cg/7IgblMeDZMaAhzp2zYFFrC0Hii/kSZltljGMuuTgzzxD4U
	jW8MG89w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUyA-00000001zwc-0dQj;
	Fri, 18 Dec 2026 10:13:46 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUy7-00000001zwD-2H9F
	for linux-mtd@lists.infradead.org;
	Fri, 18 Dec 2026 10:13:44 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 23A3BC072B8;
	Fri, 18 Dec 2026 10:13:59 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 337376054E;
	Fri, 18 Dec 2026 10:13:41 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 724F6103C1D10;
	Fri, 18 Dec 2026 11:13:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797588820; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=ExQih1SSYd4z8G7mlwUumJaC6Ye0azjp7rnvzcgjPmA=;
	b=y0yjVODJ9w8tQpZ1DHKSZowATjsM+izcLVGs9Nv0oA9iwAYwh9eDED8+8olmRmnB3Tie/J
	eE1D3/XwnvsXJRzuOOdya+SEziLhMPZuzasg3zuulnfDdZRBjzTnTVN5ln7W/qbjwgvLej
	Uh5tCjQwbyiZWsn0/VF/oIbmn3B6ugT+vIpivTkoP/h06hZpFIdP0IB7ufdAw92T8HQEVW
	rEjvH9oC0l/1S0c1s9A9a7ongAKQ1U74YoYWOQgxoIpJlZpr1BNmCZuzvw4wfkj+10wfFT
	2J/4qw4ZzfMsJb8nFjQt5Aanvy9hKzSRjY7H0H94mOcN2ubKdusulmvuZKHwow==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: "William A. Kennington III" <william@wkennington.com>
Cc: Pratyush Yadav <pratyush@kernel.org>,  Michael Walle
 <mwalle@kernel.org>,  Richard Weinberger <richard@nod.at>,  Vignesh
 Raghavendra <vigneshr@ti.com>,  Takahiro Kuwano
 <takahiro.kuwano@infineon.com>,  linux-mtd@lists.infradead.org,
  linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH] mtd: spi-nor: release read lock and yield between
 read chunks
In-Reply-To: <20261218095406.4156626-1-william@wkennington.com> (William
	A. Kennington, III's message of "Fri, 18 Dec 2026 09:54:06 +0000")
References: <20261218095406.4156626-1-william@wkennington.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Fri, 18 Dec 2026 11:13:37 +0100
Message-ID: <87fqvuc2we.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_021343_755360_BBA14CD4 
X-CRM114-Status: UNSURE (   9.60  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gMTgvMTIvMjAyNiBhdCAwOTo1NDowNiBHTVQsICJXaWxsaWFtIEEuIEtlbm5pbmd0b24gSUlJ
IiA8d2lsbGlhbUB3a2VubmluZ3Rvbi5jb20+IHdyb3RlOgoKPiBXaGVuIGEgY29udHJvbGxlciBz
cGxpdHMgYSBsYXJnZSByZWFkIGludG8gc21hbGxlciBjaHVua3MgKGZvciBleGFtcGxlIHZpYQo+
IHNwaV9jb250cm9sbGVyX21lbV9vcHMuYWRqdXN0X29wX3NpemUoKSBvbiBhIHNsb3cgU1BJLU5P
UiBidXMpLAo+IHNwaV9ub3JfcmVhZCgpIGN1cnJlbnRseSBob2xkcyBzcGlfbm9yX3ByZXBfYW5k
X2xvY2tfcmQoKSBhY3Jvc3MgdGhlIGVudGlyZQo+IHdoaWxlIChsZW4pIGxvb3AuIENvbmN1cnJl
bnQgZmxhc2ggY2FsbGVycyB3YWl0aW5nIG9uIG5vci0+bG9jayBvcgo+IG5vci0+cnd3LndhaXQg
c3RheSBibG9ja2VkIHVudGlsIHRoZSB3aG9sZSByZWFkIGNvbXBsZXRlcywgYW5kIG9uCj4gbm9u
LXByZWVtcHRpYmxlIHBvbGxpbmcgY29udHJvbGxlcnMgbm8gc2NoZWR1bGluZyBwb2ludCBvY2N1
cnMgb3V0c2lkZSB0aGUKPiBmbGFzaCBsb2NrLgo+Cj4gTW92ZSBzcGlfbm9yX3ByZXBfYW5kX2xv
Y2tfcmQoKSBhbmQgc3BpX25vcl91bmxvY2tfYW5kX3VucHJlcF9yZCgpIGluc2lkZQo+IHRoZSB3
aGlsZSAobGVuKSBsb29wIGFuZCBjYWxsIGNvbmRfcmVzY2hlZCgpIG91dHNpZGUgdGhlIGxvY2sg
d2hlbmV2ZXIgbW9yZQo+IGNodW5rcyByZW1haW4uIFJlbGVhc2luZyB0aGUgbG9jayB1bmNvbmRp
dGlvbmFsbHkgYmV0d2VlbiBjaHVua3MgYXZvaWRzCj4gZGVwZW5kaW5nIG9uIG5lZWRfcmVzY2hl
ZCgpLCB3aGljaCB3YWl0aW5nIGZsYXNoIGNhbGxlcnMgZG8gbm90IHNldCBhbmQKPiB3aGljaCBJ
UlEtZXhpdCBwcmVlbXB0aW9uIG9yIHNsZWVwaW5nIFNQSSB0cmFuc2ZlcnMgY2xlYXIgYmVmb3Jl
IHRoZSBsb29wCj4gY29udGludWVzLiBGb3Igc2luZ2xlLWNodW5rIHJlYWRzIChyZXQgPT0gbGVu
KSwgdGhlIGxvb3AgcnVucyBvbmNlIHdpdGggbm8KPiBleHRyYSBsb2NrL3VubG9jayBvciBjb25k
X3Jlc2NoZWQoKSBjYWxsLgo+Cj4gRm9yIFJXVyBmbGFzaGVzLCBzY29waW5nIGVhY2ggaXRlcmF0
aW9uIHRvIHRoZSByZW1haW5pbmcgKGZyb20sIGxlbikgcmFuZ2UKPiBhbHNvIG5hcnJvd3MgdGhl
IGxvY2tlZCBiYW5rIHNldCBhcyBjaHVua3MgY29tcGxldGUgYW5kIHBhaXJzIGV2ZXJ5Cj4gc3Bp
X25vcl9wcmVwX2FuZF9sb2NrX3JkKCkgd2l0aCBpdHMgbWF0Y2hpbmcgdW5sb2NrLgo+Cj4gU2ln
bmVkLW9mZi1ieTogV2lsbGlhbSBBLiBLZW5uaW5ndG9uIElJSSA8d2lsbGlhbUB3a2VubmluZ3Rv
bi5jb20+CgpGaW5lLCB0aGUgaWRlYSBhbmQgdGhlIGltcGxlbWVudGF0aW9uIGlzIG9rYXkuIEl0
IG1pZ2h0IGludmFsaWRhdGUgbXkKcmVjZW50IGNoYW5nZSBpbiB0aGUgTnV2b3RvbiBkcml2ZXIg
c2luY2UgdGhlcmUgd291bGQgYmUgbm8gbG9uZ2VyIHRoZQpuZWVkIGZvciBpbmRpdmlkdWFsIGNv
bnRyb2xsZXJzIHRvIGNhbGwgY29uZF9yZXNjaGVkKCkgaW4gdGhvc2UgY2FzZXMuCgpUaGFua3Ms
Ck1pcXXDqGwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmlu
ZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
