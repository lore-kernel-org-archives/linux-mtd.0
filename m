Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 568B4606A31D
	for <linux-mtd@archiver.kernel.org>; Thu, 17 Dec 2026 10:54:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iD17UZCE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=amVtuCDc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UY+IXZk3EmHBI9K/0DR86BRlXiGfx/hiTKl0CjUhNwo=; b=iD17UZCEyUJEA9bMQlMLMLmLdK
	xaKpvl4bg/Njy137KJV37kcsJ2FefOUQfZkb354W3f8AiuDhKHPCk1n5MKdJIEfYiphh/MlW+Nipy
	cpDVTgdlbqtGSpIClwjjeguqmLhVh2+NUZNIEqvgauah8IHfrPoVnTU0YfDRZrHmOLJT+Y1mqXcM5
	5ZaDRkHbfX1ff/cwFlSpH5vyr4lUmb0wS/hGmH28+AZZXnwZK5kCY+oIkFueno9Z1tvoB4Pao+0+h
	H0KljoQCW2V9ZU5EDS+DWdL58DqhiOZfzsoO83bSBQjc77c1D1Z7MoiPNmHyZW7iO8Zu16UTcVgam
	i4fTFbqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe98N-0000000GUJ6-3eAL;
	Thu, 17 Dec 2026 10:54:51 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe98M-0000000GUIi-3Z3K
	for linux-mtd@lists.infradead.org;
	Thu, 17 Dec 2026 10:54:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E3E1262319;
	Thu, 17 Dec 2026 10:54:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45EC71F00936;
	Thu, 17 Dec 2026 10:54:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797504889;
	bh=Wk7LBzjMTvtPeDh+Q9EYVE6P+gA0UM/tBW/kubu0oEk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=amVtuCDcKYWB0X+9cWX7F3hLy9i7/ARCQ9LvXapvcGkX/TIfqVmW7hAlyijW6Pc3d
	 aAEITN9xjhaf3GuziRd0okja93pSHPdQnfa3vdshRgwwsbgYcUUdSRKUpdTKrv20Jo
	 kDyYUEPEEPm6fRdJ/8im1+lKSSQiwWLACkrY4I55nNZtjgVIgAQZgRW9zv5wecnExB
	 /pxZZis/WRPbAKu30nQnIr6UDP6apFA1BE7165akugDhpt5ESegpOz+aSDNxPb2gNJ
	 Fk2y1VkDjIKG7vRUfMr8fIl/gzC2fWb6af8uo/UuOgns1Bg/9eFF1V5hEy9lPFgj9N
	 +F0N6VD/qiFAA==
Message-ID: <sashiko-outbox-275086@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] mtd: spi-nor: spansion: fix the die count of 2
 Gb parts
To: "Eric Yun Lin Chiang" <ericyunlinchiang@gmail.com>, pratyush@kernel.org, mwalle@kernel.org
Cc: miquel.raynal@bootlin.com, tudor.ambarus@linaro.org, richard@nod.at, vigneshr@ti.com, linux-mtd@lists.infradead.org, takahiro.kuwano@infineon.com
In-Reply-To: <20261217-b4-spinor-dice-v2-v2-1-c3c9f1ade589@gmail.com>
References: <20261217-b4-spinor-dice-v2-v2-0-c3c9f1ade589@gmail.com>
 <20261217-b4-spinor-dice-v2-v2-1-c3c9f1ade589@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 10:54:48 +0000
X-BeenThere: linux-mtd@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux MTD discussion mailing list <linux-mtd.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-mtd/>
List-Post: <mailto:linux-mtd@lists.infradead.org>
List-Help: <mailto:linux-mtd-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-mtd>,
 <mailto:linux-mtd-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIG10ZDogc3BpLW5vcjog
c3BhbnNpb246IDIgR2IgZml4dXBzIGxlYXZlIGRpZSAxIHVuY29uZmlndXJlZAogIHdpdGggbl9k
aWNlID09IDEKLSBbTWVkaXVtXSBtdGQ6IHNwaS1ub3I6IHMyOGh4X3RfZml4XzJnYl9kaWNlKCkg
bGVhdmVzIG5fZGljZSBhdCAxIG9uIDIKICBHYiBwYXJ0cwotLQoKY29tbWl0IGY1YmU3ZTkzMDg3
ZGVlYTk5MmJjNmFlZTJlODUzNzBhZWZiYjBiMTEKQXV0aG9yOiBFcmljIFl1biBMaW4gQ2hpYW5n
IDxlcmljeXVubGluY2hpYW5nQGdtYWlsLmNvbT4KCm10ZDogc3BpLW5vcjogc3BhbnNpb246IGZp
eCB0aGUgZGllIGNvdW50IG9mIDIgR2IgcGFydHMKClRoaXMgY29tbWl0IHJlcGxhY2VzIHRoZSB1
bmNvbmRpdGlvbmFsIG5fZGljZSA9IDIgYXNzaWdubWVudCBpbiB0aGUgczI1aHhfdAphbmQgczI4
aHhfdCBwb3N0LVNGRFAgZml4dXBzIHdpdGggcGVyLWZhbWlseSBoZWxwZXJzIHRoYXQgY2xhbXAg
bl9kaWNlIHRvIDIKd2hlbiBTRkRQIHJlcG9ydHMgbW9yZSBkaWNlLCBhZGQgdGhlIGRhdGFzaGVl
dCBkaWUgMSByZWdpc3RlciBvZmZzZXQgZm9yCnNpbmdsZS1kaWUgczI1aHhfdCBwYXJ0cyBtYXRj
aGluZyBTUElOT1JfUkVHX0NZUFJFU1NfVlJFRywgYW5kIHdhcm4gd2hpbGUKa2VlcGluZyBuX2Rp
Y2UgYXQgMSBvdGhlcndpc2UuCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL210ZC9zcGktbm9yL3Nw
YW5zaW9uLmMgYi9kcml2ZXJzL210ZC9zcGktbm9yL3NwYW5zaW9uLmMKPiBpbmRleCBiMWIxNGVk
MGZkNDY3Li5mZGNjNDUwNWQ3MTRiIDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvbXRkL3NwaS1ub3Iv
c3BhbnNpb24uYwo+ICsrKyBiL2RyaXZlcnMvbXRkL3NwaS1ub3Ivc3BhbnNpb24uYwoKWyAuLi4g
XQoKPiBAQCAtNjMyLDExICs2NDEsNzUgQEAgczI1aHhfdF9wb3N0X2JmcHRfZml4dXAoc3RydWN0
IHNwaV9ub3IgKm5vciwKPiArc3RhdGljIGludCBzMjVoeF90X2ZpeF8yZ2JfZGljZShzdHJ1Y3Qg
c3BpX25vciAqbm9yKQo+ICt7Cj4gKwlzdHJ1Y3Qgc3BpX25vcl9mbGFzaF9wYXJhbWV0ZXIgKnBh
cmFtcyA9IG5vci0+cGFyYW1zOwo+ICsJdTMyICp2cmVnX29mZnNldDsKPiArCj4gKwlpZiAocGFy
YW1zLT5zaXplICE9IFNaXzI1Nk0pCj4gKwkJcmV0dXJuIDA7Cj4gKwo+ICsJaWYgKHBhcmFtcy0+
bl9kaWNlID49IDIpIHsKPiArCQlwYXJhbXMtPm5fZGljZSA9IDI7Cj4gKwkJcmV0dXJuIDA7Cj4g
Kwl9Cj4gKwo+ICsJaWYgKHBhcmFtcy0+dnJlZ19vZmZzZXRbMF0gIT0gU1BJTk9SX1JFR19DWVBS
RVNTX1ZSRUcpIHsKPiArCQlkZXZfd2Fybihub3ItPmRldiwgIlNGRFAgZGVzY3JpYmVzIG9uZSBk
aWUgYXQgcmVnaXN0ZXIgb2Zmc2V0ICUjeCwgbm90IHRoZSBkYXRhc2hlZXQncywgdXNpbmcgZGll
IDAgb25seVxuIiwKPiArCQkJIHBhcmFtcy0+dnJlZ19vZmZzZXRbMF0pOwo+ICsJCXJldHVybiAw
Owo+ICsJfQoKW1NldmVyaXR5OiBNZWRpdW1dCkFzIHJlcG9ydGVkIGJ5IFRha2FoaXJvIEt1d2Fu
byBvbiB2MSBbMV0sIGlzIGl0IHNhZmUgdG8gbGVhdmUgcGFyYW1zLT5uX2RpY2UKYXQgMSB3aGls
ZSBwYXJhbXMtPnNpemUgcmVtYWlucyBTWl8yNTZNIHdoZW4gdGhlIGRpZSAwIHJlZ2lzdGVyIG9m
ZnNldCBkb2VzCm5vdCBtYXRjaCBTUElOT1JfUkVHX0NZUFJFU1NfVlJFRz8KCkFsdGhvdWdoIHRo
ZSB3YXJuaW5nIHNheXMgInVzaW5nIGRpZSAwIG9ubHkiLCB0aGUgcmVnaXN0ZXJlZCBNVEQgZGV2
aWNlIHN0aWxsCmV4cG9zZXMgdGhlIGZ1bGwgMjU2IE1pQiBhZGRyZXNzIHNwYWNlIGNvdmVyaW5n
IGJvdGggZGljZS4gIFdpdGggbl9kaWNlID09IDEsCmN5cHJlc3Nfbm9yX3NyX3JlYWR5X2FuZF9j
bGVhcigpIG9ubHkgcG9sbHMgZGllIDAncyBTVFIxViwgc28gcHJvZ3JhbSBvcgplcmFzZSBvcGVy
YXRpb25zIG9uIHRoZSB1cHBlciAxMjggTWlCIHJldHVybiByZWFkeSBpbW1lZGlhdGVseSB3aXRo
b3V0CmNoZWNraW5nIGRpZSAxIFdJUCBvciBlcnJvciBiaXRzLgoKVGhlIG90aGVyIHBlci1kaWUg
bG9vcHMgKHZvbGF0aWxlIHF1YWQgZW5hYmxlIGFuZCBwYWdlIHNpemUgZGV0ZWN0aW9uKSBhbHNv
CnNraXAgZGllIDEsIGFuZCBzMjVoeF90X2xhdGVfaW5pdCgpIGxlYXZlcyBvcGNvZGVzLmRpZV9l
cmFzZSB1bnNldCBzbwpzcGlfbm9yX2xhdGVfaW5pdF9wYXJhbXMoKSBmYWxscyBiYWNrIHRvIFNQ
SU5PUl9PUF9DSElQX0VSQVNFIG9uIGEgZHVhbC1kaWUKcGFydCB0aGF0IGRvZXMgbm90IHN1cHBv
cnQgY2hpcCBlcmFzZS4KClJldHVybmluZyAtRU9QTk9UU1VQUCBoZXJlLCBtYXRjaGluZyB0aGUg
bWlzc2luZyB2cmVnX29mZnNldCBjaGVjayBpbgpzMjVoeF90X3Bvc3Rfc2ZkcF9maXh1cCgpLCB3
b3VsZCBhdm9pZCByZWdpc3RlcmluZyBhIGhhbGYtY29uZmlndXJlZCBmbGFzaC4KClsgLi4uIF0K
Cj4gK3N0YXRpYyB2b2lkIHMyOGh4X3RfZml4XzJnYl9kaWNlKHN0cnVjdCBzcGlfbm9yICpub3Ip
Cj4gK3sKPiArCXN0cnVjdCBzcGlfbm9yX2ZsYXNoX3BhcmFtZXRlciAqcGFyYW1zID0gbm9yLT5w
YXJhbXM7Cj4gKwo+ICsJaWYgKHBhcmFtcy0+c2l6ZSAhPSBTWl8yNTZNKQo+ICsJCXJldHVybjsK
PiArCj4gKwlpZiAocGFyYW1zLT5uX2RpY2UgPiAyKQo+ICsJCXBhcmFtcy0+bl9kaWNlID0gMjsK
PiArCWVsc2UgaWYgKHBhcmFtcy0+bl9kaWNlIDwgMikKPiArCQlkZXZfd2Fybihub3ItPmRldiwg
IlNGRFAgZGVzY3JpYmVzIG9uZSBkaWUgYW5kIHRoZSBkaWUgMSByZWdpc3RlciBvZmZzZXQgaXMg
bm90IGtub3duLCB1c2luZyBkaWUgMCBvbmx5XG4iKTsKPiArfQoKW1NldmVyaXR5OiBNZWRpdW1d
CkFzIHJlcG9ydGVkIGJ5IFRha2FoaXJvIEt1d2FubyBvbiB2MSBbMV0sIHNob3VsZG4ndCBzMjho
eF90X2ZpeF8yZ2JfZGljZSgpCmFsc28gYXZvaWQgY29udGludWluZyBwcm9iZSB3aXRoIHBhcmFt
cy0+bl9kaWNlID09IDEgb24gYSBkdWFsLWRpZSAyIEdiIHBhcnQ/CgpJZiBTRkRQIG9taXRzIHRo
ZSBTQ0NSIG11bHRpLWNoaXAgdGFibGUgKG9yIHNwaV9ub3JfcGFyc2Vfc2Njcl9tYygpIGZhaWxz
KSwKY29udGludWluZyB3aXRoIG5fZGljZSA9PSAxIGNhdXNlcyBjeXByZXNzX25vcl9vY3RhbF9k
dHJfZW4oKSB0byBjb25maWd1cmUKbGF0ZW5jeSBhbmQgOEQtOEQtOEQgbW9kZSBvbiBkaWUgMCBv
bmx5LiAgQmVjYXVzZSBzcGlfbm9yX3JlYWRfaWQoKSBwYXNzZXMKdmlhIGRpZSAwLCB0aGUgZW50
aXJlIDI1NiBNaUIgZmxhc2ggaXMgc3dpdGNoZWQgdG8gOEQtOEQtOEQgd2hpbGUgZGllIDEKcmVt
YWlucyBpbiAxUy0xUy0xUyBtb2RlLgoKY3lwcmVzc19ub3Jfc3JfcmVhZHlfYW5kX2NsZWFyKCkg
YWxzbyBza2lwcyBkaWUgMSBzdGF0dXMgYW5kIGVycm9yIGNoZWNrcywKYW5kIHMyOGh4X3RfbGF0
ZV9pbml0KCkgbGVhdmVzIG9wY29kZXMuZGllX2VyYXNlIGF0IFNQSU5PUl9PUF9DSElQX0VSQVNF
Cmluc3RlYWQgb2YgU1BJTk9SX09QX0NZUFJFU1NfRElFX0VSQVNFLiAgVW5sZXNzIHRoZSBkaWUg
MSByZWdpc3RlciBvZmZzZXQgaXMKcG9wdWxhdGVkLCByZXR1cm5pbmcgLUVPUE5PVFNVUFAgaGVy
ZSB3b3VsZCBiZSBzYWZlciB0aGFuIGNvbnRpbnVpbmcgd2l0aApuX2RpY2UgPT0gMS4KClsxXSBo
dHRwczovL2xvcmUua2VybmVsLm9yZy9yL01BOVBSMDNNQjY3MjQzODRBOUY2OUZBNTE0QUMyOTA2
RTZDOTM1RTJATUE5UFIwM01CNjcyNDM4LmV1cnByZDAzLnByb2Qub3V0bG9vay5jb20KCi0tIApT
YXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEy
MTctYjQtc3Bpbm9yLWRpY2UtdjItdjItMC1jM2M5ZjFhZGU1ODlAZ21haWwuY29tP3BhcnQ9MQoK
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxp
bnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
