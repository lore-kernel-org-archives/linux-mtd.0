Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C142606A31F
	for <linux-mtd@archiver.kernel.org>; Sat,  2 Jan 2027 06:27:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZcA2Tqty;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E7a01WHx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=e0og6a9UAI5pjIsJtsuSzrM7PF/Agw0kL2wYIF4VxeQ=; b=ZcA2Tqtye8f/VbkWVSmljbnUZm
	+Sdf2YPbNhV8jLXcIAlpG9DCYSBaZkOyDnMprEw1RDViKv2UdGSsrFEHWLHTHy+tX8UAjxfwoQNAP
	+DWtwP0d7NbRdYo1jWsqQWD9fb0OQcJa8WHbUBdaCwVazKod2bv6mQ8Bc0If1r0cLHHjOiRu6DQvO
	v1C9KP3TBZIk2Gue0Vcu+zJHtGW07hcqZMVzIIJ4B4TzKusvLtiXopJ40hY2EKpZ+cYHFd3wCuXQw
	+wxetDHb0DNlwSZHmuuLrQKzsP0wfrJE+YbAhm8pmijp3CTZ0bkNl3qJ03LRrcAWpqSHPDHI9MWH5
	zhefPLnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjsaa-00000002Ath-0Pv6;
	Sat, 02 Jan 2027 06:27:40 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjsaY-00000002AtV-0BPu
	for linux-mtd@lists.infradead.org;
	Sat, 02 Jan 2027 06:27:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 28DD3601C8;
	Sat,  2 Jan 2027 06:27:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A4E11F000CA;
	Sat,  2 Jan 2027 06:27:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798871256;
	bh=JqoJ7yNnVvuuzasuRz+TuMUE+dvq9NpOaCAOkGp4XBw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E7a01WHxsA0AI5DEmVCojbxsxjZstYTMEkvuFewrk/LO+0KvRZiYxdQTXppUAfS/c
	 MgKPGBWMkgIvG+fB4x/oFmUalXLowJY57ixW9l46UEW4ttdLSSeoZOF6AgBtLikhe5
	 bI91v0tpagAxVWk3lsN9tw5P817s6FBf91r6LNsa1DCqVIcZ2njf94WQoJQvNSsapP
	 XwkCn03QVp+L2p1yPUPcHP31wW8sX3ePKZlNNARqhB1UlhUbllZmNgSkSCEpjQ7+Zs
	 y8XLchaBDtnaEV9sf7M3CMsGA3f2tee4kuWvF93otD54IMdybVv8D8rqzyWSWZYc5H
	 iGHSWdZdtoAsw==
Message-ID: <sashiko-outbox-295212@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 7/9] ubifs: recovery: don't un-map a journal LEB
To: "Chung-Wei Lan" <zwwe1f@gmail.com>, "Richard Weinberger" <richard@nod.at>
Cc: "Zhihao Cheng" <chengzhihao1@huawei.com>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Vignesh
 Raghavendra" <vigneshr@ti.com>, "Artem Bityutskiy" <dedekind1@gmail.com>, linux-mtd@lists.infradead.org
In-Reply-To: <20270102061205.4041-8-zwwe1f@gmail.com>
References: <20270102061205.4041-1-zwwe1f@gmail.com>
 <20270102061205.4041-8-zwwe1f@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 06:27:36 +0000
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
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gdWJpZnM6IGZpeF91bmNs
ZWFuX2xlYigpIHBhZGRpbmcgYnJlYWtzIGF1dGhlbnRpY2F0ZWQgR0NIRAogIHJlY292ZXJ5Ci0t
Cgpjb21taXQgOGQyMTFkNzM0NGI0OWVmN2I2OGYwZjIwZDAzZDdmNGY1NTA0NDg4NgpBdXRob3I6
IENodW5nLVdlaSBMYW4gPHp3d2UxZkBnbWFpbC5jb20+Cgp1YmlmczogcmVjb3Zlcnk6IGRvbid0
IHVuLW1hcCBhIGpvdXJuYWwgTEVCCgpUaGlzIGNvbW1pdCByZXBsYWNlcyB1Ymlmc19sZWJfdW5t
YXAoKSB3aXRoIGFuIGF0b21pYyB1Ymlmc19sZWJfY2hhbmdlKCkKd3JpdGluZyBvbmUgbWluX2lv
X3NpemUgb2YgcGFkZGluZyB3aGVuIHJlY292ZXJ5IGRpc2NhcmRzIGFsbCBub2RlcyBpbiBhbgp1
bmNsZWFuIExFQiwgYW5kIGFkdmFuY2VzIHNsZWItPmVuZHB0IHRvIGMtPm1pbl9pb19zaXplLgoK
PiBkaWZmIC0tZ2l0IGEvZnMvdWJpZnMvcmVjb3ZlcnkuYyBiL2ZzL3ViaWZzL3JlY292ZXJ5LmMK
PiBpbmRleCA1YzlkYmYwYTA4MDYwLi5kYzRhYWQzYzA1MjE5IDEwMDY0NAo+IC0tLSBhL2ZzL3Vi
aWZzL3JlY292ZXJ5LmMKPiArKysgYi9mcy91Ymlmcy9yZWNvdmVyeS5jCgpbIC4uLiBdCgo+IEBA
IC01MDIsNiArNTIxLDEwIEBAIHN0YXRpYyBpbnQgZml4X3VuY2xlYW5fbGViKHN0cnVjdCB1Ymlm
c19pbmZvICpjLCBzdHJ1Y3QgdWJpZnNfc2Nhbl9sZWIgKnNsZWIsCj4gIAkJZW5kcHQgPSBzbm9k
LT5vZmZzICsgc25vZC0+bGVuOwo+ICAJfQo+ICAKPiArCS8qIFNlZSAnZHJvcF9sZWJfY29udGVu
dHMoKScgKi8KPiArCWlmIChlbmRwdCA9PSAwKQo+ICsJCXNsZWItPmVuZHB0ID0gYy0+bWluX2lv
X3NpemU7CgpbU2V2ZXJpdHk6IE1lZGl1bV0KQ2FuIGFkdmFuY2luZyBzbGViLT5lbmRwdCB0byBj
LT5taW5faW9fc2l6ZSBicmVhayBHQ0hEIHJlY292ZXJ5IG9uCmF1dGhlbnRpY2F0ZWQgZmlsZXN5
c3RlbXM/CgpXaGVuIGEgcG93ZXIgY3V0IGNvcnJ1cHRzIHRoZSBmaXJzdCBtaW5faW9fdW5pdCBv
ZiBhIEdDSEQgTEVCLAp1Ymlmc19yZWNvdmVyX2xlYigpIGRyb3BzIGFsbCBub2RlcyBpbiB0aGF0
IHVuaXQgc28gcmVjb3ZlcnkgcGFkZGluZyBkb2VzCm5vdCBjb25zdW1lIEdDSEQgc3BhY2UsIGxl
YXZpbmcgZW5kcHQgPT0gMC4gIEFkdmFuY2luZyBzbGViLT5lbmRwdCBoZXJlCmxlYXZlcyBjLT5q
aGVhZHNbR0NIRF0ud2J1Zi5vZmZzIGF0IGMtPm1pbl9pb19zaXplIGluc3RlYWQgb2YgMC4KCkR1
cmluZyBtb3VudCwgdWJpZnNfcmN2cnlfZ2NfY29tbWl0KCkgc2V0cyBjLT5nY19sbnVtID0gLTEg
YW5kIGNhbGxzCnViaWZzX2ZpbmRfZGlydHlfbGViKGMsICZscCwgd2J1Zi0+b2ZmcywgMikgd2l0
aG91dCByZXNlcnZpbmcKdWJpZnNfYXV0aF9ub2RlX3N6KGMpLiAgV2l0aCBubyBzcGFyZSBlbXB0
eSBMRUIsIHRoaXMgY2FuIHBpY2sgYSBkaXJ0eSBMRUIKd2l0aCBscC5mcmVlICsgbHAuZGlydHkg
PCBjLT5taW5faW9fc2l6ZSArIHViaWZzX2F1dGhfbm9kZV9zeihjKS4KCm1vdmVfbm9kZXMoKSB0
aGVuIHN1YnRyYWN0cyB1Ymlmc19hdXRoX25vZGVfc3ooYykgZnJvbSB0aGUgYXZhaWxhYmxlIEdD
SEQKc3BhY2UsIG92ZXJmbG93cyBHQ0hELCBhbmQgY2FsbHMgc3dpdGNoX2djX2hlYWQoKSB3aXRo
IGMtPmdjX2xudW0gPT0gLTEuClRoYXQgdHJpcHMgdWJpZnNfYXNzZXJ0KGMsIGdjX2xudW0gIT0g
LTEpIGFuZCBwYXNzZXMgLTEgdG8KdWJpZnNfbGViX3VubWFwKCksIGZhaWxpbmcgdGhlIG1vdW50
IHdpdGggLUVJTlZBTC4KCkV2ZW4gaWYgdWJpZnNfcmN2cnlfZ2NfY29tbWl0KCkgYWNjb3VudGVk
IGZvciB1Ymlmc19hdXRoX25vZGVfc3ooYyksIGEgZnVsbApmaWxlc3lzdGVtIHdob3NlIGRpcnRp
ZXN0IExFQiBoYXMgb25seSBjLT5kZWFkX3dtIGJ5dGVzIG9mIGZyZWUgcGx1cyBkaXJ0eQpzcGFj
ZSB3b3VsZCBzdGlsbCBmYWlsIG1vdW50IHdpdGggLUVOT1NQQy4KCi0tIApTYXNoaWtvIEFJIHJl
dmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNzAxMDIwNjEyMDUuNDA0
MS0xLXp3d2UxZkBnbWFpbC5jb20/cGFydD03CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBs
aXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRk
Lwo=
