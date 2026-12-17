Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BCDB606A32C
	for <linux-mtd@archiver.kernel.org>; Thu, 17 Dec 2026 08:01:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=q6A5IU4T;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XwQH+/L4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jqYcoz1qCq2pqaAIITmKsUmc1OYcjJU/D9XcsUdm0co=; b=q6A5IU4T2QnTZ7/wZ18DoLXy4R
	7UdNhs+EkDmN0uUWwdeM8vj0bbmhrRve+eo1iyiVvZydHpO2vfm28+BmuLfUMa5SLmbEcmoAX0kn9
	7co9tHG73J/SDtYtzrbZ2NaMfSm9jZ2mqqUKs0YsbgeUz32b920KrL/bjI1NRBaYS8f/JYHey/1NJ
	0Umjgg5OTyzQVAwuzStjftGGWkJZv9lBmyjA1s1F3c4tm4u+L/gmtvj55oLObmyj+okjixeSfGTLQ
	IqgGTKfG89FOCehY89ck8NqKdzELCSY3p2QQwzWxghxTiDa2NWrzcbxpOjrtdzsuu3bxXOuTHlpUT
	UmFuDGxw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe6Qa-0000000G1B3-4ABn;
	Thu, 17 Dec 2026 08:01:28 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe6QW-0000000G1Au-1MdQ
	for linux-mtd@lists.infradead.org;
	Thu, 17 Dec 2026 08:01:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5FE0B60E5E;
	Thu, 17 Dec 2026 08:01:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBD691F00936;
	Thu, 17 Dec 2026 08:01:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797494483;
	bh=KpUmm6rr6FU2bqxKLSTeGoLU+iXY1jf9/C+do/9anyA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XwQH+/L4Te1pTPJeup00p331MWB5hBxkt04GqscvwC6IjyzQLXQJwR+Eb7bJZzqdg
	 9tdFnRS8hZxcFtHEO/wtNb/381TS+vlwpFE2ykSsK3QaobOylxSDEHqs5wwWfnSOwx
	 Lx1a11tlvbA/haKWRXPdbQNts2dPKvae7O7bFDZoTqyd9lDVLsJmwdfghSMWtfPtlH
	 3maHkTCDD1PFbgnE9HYAuY5GlXVxFV/jMj89/PjbASN/iHri0fX5GqWh/2ye4q42Ld
	 dELM+n0lbhxwBbIWMpvLPyiWKmrybAFyWQBxuM875oTC7hHkuramCI9sm/khsKkcR3
	 qf4L7hFWVmIHQ==
Message-ID: <sashiko-outbox-274743@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] jffs2: fix GC thread being started on read-only mounts
To: "Shuai Liu" <847807867@qq.com>, linux-mtd@lists.infradead.org
Cc: dwmw2@infradead.org, richard@nod.at, dhowells@redhat.com, viro@zeniv.linux.org.uk, syzbot+1989e204392f8731ab08@syzkaller.appspotmail.com
In-Reply-To: <tencent_1383C526276ADC5FA4A758C4E4D99B207009@qq.com>
References: <6b221735.68e0b293.1287c7.0001.GAE@google.com>
 <tencent_1383C526276ADC5FA4A758C4E4D99B207009@qq.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 08:01:22 +0000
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
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIGpmZnMyOiByZWR1bmRh
bnQgc2JfZmxhZ3NfbWFzayBsb2dpYyBjb250cmFkaWN0cyBiYXNlbGluZQogIHJlY29uZmlndXJl
X3N1cGVyKCkKLSBbTG93XSBqZmZzMjogdW5kaXNjbG9zZWQgSkZGUzJfU0JfRkxBR19STyByZW1v
dW50IGJlaGF2aW9yIGNoYW5nZSBpbgogIGNvbW1pdCBtZXNzYWdlCi0tCgpjb21taXQgZjIzMzdj
ZDVmMDQ5NTA4YmQ1YjMyMWE3MDE4N2RiZTkxYTVmNjExZApBdXRob3I6IFNodWFpIExpdSA8ODQ3
ODA3ODY3QHFxLmNvbT4KCmpmZnMyOiBmaXggR0MgdGhyZWFkIGJlaW5nIHN0YXJ0ZWQgb24gcmVh
ZC1vbmx5IG1vdW50cwoKVGhpcyBwYXRjaCBjb21wdXRlcyB0aGUgdGFyZ2V0IHJlYWQtb25seSBz
dGF0ZSB1c2luZyBmYy0+c2JfZmxhZ3NfbWFzayBpbgpqZmZzMl9kb19yZW1vdW50X2ZzKCkgYW5k
IHN0b3BzIHRoZSBHQyB0aHJlYWQgaW4gamZmczJfa2lsbF9zYigpIHdoZW5ldmVyCnNiLT5zX3Jv
b3QgaXMgc2V0LgoKTGluazogaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvYWxsLzZiMjIxNzM1LjY4
ZTBiMjkzLjEyODdjNy4wMDAxLkdBRUBnb29nbGUuY29tL1QvCgo+IGRpZmYgLS1naXQgYS9mcy9q
ZmZzMi9mcy5jIGIvZnMvamZmczIvZnMuYwo+IGluZGV4IDA1Y2Y4NjAzMDdjNzMuLjg3MWEyYzk2
YzlhMTkgMTAwNjQ0Cj4gLS0tIGEvZnMvamZmczIvZnMuYwo+ICsrKyBiL2ZzL2pmZnMyL2ZzLmMK
PiBAQCAtMzk2LDggKzM5NiwxMiBAQCB2b2lkIGpmZnMyX2RpcnR5X2lub2RlKHN0cnVjdCBpbm9k
ZSAqaW5vZGUsIGludCBmbGFncykKPiAgaW50IGpmZnMyX2RvX3JlbW91bnRfZnMoc3RydWN0IHN1
cGVyX2Jsb2NrICpzYiwgc3RydWN0IGZzX2NvbnRleHQgKmZjKQo+ICB7Cj4gIAlzdHJ1Y3QgamZm
czJfc2JfaW5mbyAqYyA9IEpGRlMyX1NCX0lORk8oc2IpOwo+ICsJYm9vbCByZG9ubHkgPSBzYl9y
ZG9ubHkoc2IpOwo+ICAKPiAtCWlmIChjLT5mbGFncyAmIEpGRlMyX1NCX0ZMQUdfUk8gJiYgIXNi
X3Jkb25seShzYikpCj4gKwlpZiAoZmMtPnNiX2ZsYWdzX21hc2sgJiBTQl9SRE9OTFkpCj4gKwkJ
cmRvbmx5ID0gISEoZmMtPnNiX2ZsYWdzICYgU0JfUkRPTkxZKTsKCltTZXZlcml0eTogTWVkaXVt
XQpJcyB0aGlzIGZjLT5zYl9mbGFnc19tYXNrIGNoZWNrIHJlZHVuZGFudCB3aXRoIHJlY29uZmln
dXJlX3N1cGVyKCk/CgpDb21taXQgZWYyZTQ5YThhZWUwICgic3VwZXI6IGtlZXAgdGhlIHJlYWQt
b25seSBzdGF0ZSBpZiBhIHJlY29uZmlndXJhdGlvbgpkb2Vzbid0IGNoYW5nZSBpdCIpIGlzIGFs
cmVhZHkgaW4gdGhpcyB0cmVlIGFuZCBmaWxscyBpbiBTQl9SRE9OTFkgYmVmb3JlCmNhbGxpbmcg
ZmMtPm9wcy0+cmVjb25maWd1cmUoZmMpOgoKZnMvc3VwZXIuYzpyZWNvbmZpZ3VyZV9zdXBlcigp
IHsKICAgIC4uLgoJaWYgKCEoZmMtPnNiX2ZsYWdzX21hc2sgJiBTQl9SRE9OTFkpKQoJCWZjLT5z
Yl9mbGFncyA9IChmYy0+c2JfZmxhZ3MgJiB+U0JfUkRPTkxZKSB8IChzYi0+c19mbGFncyAmIFNC
X1JET05MWSk7CiAgICAuLi4KfQoKQmVjYXVzZSBmYy0+c2JfZmxhZ3MgJiBTQl9SRE9OTFkgYWxy
ZWFkeSBob2xkcyB0aGUgdGFyZ2V0IHJlYWQtb25seSBzdGF0ZQpvbiBldmVyeSBjYWxsIHRvIGpm
ZnMyX2RvX3JlbW91bnRfZnMoKSwgcGxhaW4gZnNwaWNrKCkgcmVjb25maWd1cmF0aW9uIG9uCmEg
cmVhZC1vbmx5IG1vdW50IGRvZXMgbm90IHNwYXduIHRoZSBHQyB0aHJlYWQgb24gdGhpcyBiYXNl
bGluZS4KClRoaXMgY29udHJhZGljdHMgdGhlIGNvbW1pdCBtZXNzYWdlJ3MgcHJvYmxlbSBkZXNj
cmlwdGlvbiwgaXRzIGJhc2VsaW5lClFFTVUgcmVwcm9kdWN0aW9uIGNsYWltLCBhbmQgdGhlIEZp
eGVzOiBlYzEwYTI0ZjEwYzggKCJ2ZnM6IENvbnZlcnQgamZmczIKdG8gdXNlIHRoZSBuZXcgbW91
bnQgQVBJIikgdGFnLiAgUGFyYWdyYXBoIDMgb2YgdGhlIGNvbW1pdCBtZXNzYWdlIGFsc28Kc3Rh
dGVzIHRoYXQgIXNiX3Jkb25seShzYikgaXMgdHJ1ZSBvbiBhIHJlYWQtb25seSBtb3VudCwgd2hl
biBpdCBpcyBmYWxzZS4KCj4gKwo+ICsJaWYgKGMtPmZsYWdzICYgSkZGUzJfU0JfRkxBR19STyAm
JiAhcmRvbmx5KQo+ICAJCXJldHVybiAtRVJPRlM7CgpbU2V2ZXJpdHk6IExvd10KU2hvdWxkIHRo
ZSBjb21taXQgbWVzc2FnZSBkb2N1bWVudCB0aGUgYmVoYXZpb3IgY2hhbmdlIGZvcgpKRkZTMl9T
Ql9GTEFHX1JPIGZpbGVzeXN0ZW1zPwoKUHJldmlvdXNseSAhc2JfcmRvbmx5KHNiKSB0ZXN0ZWQg
dGhlIGN1cnJlbnQgc3RhdGUsIHdoaWNoIGlzIGFsd2F5cwpyZWFkLW9ubHkgZm9yIGEgbW91bnRl
ZCBKRkZTMl9GRUFUVVJFX1JPQ09NUEFUIGZpbGVzeXN0ZW0sIHNvIFJPLXRvLVJXCnJlbW91bnRz
IHN1Y2NlZWRlZCBpbnN0ZWFkIG9mIHJldHVybmluZyAtRVJPRlMuICBUZXN0aW5nIHRoZSB0YXJn
ZXQgc3RhdGUKbm93IHJlamVjdHMgdGhlbSBhbmQgaXMgdGhlIG9ubHkgcmVhbCBjaGFuZ2UgaW4g
amZmczJfZG9fcmVtb3VudF9mcygpLgoKVGhhdCBKRkZTMl9TQl9GTEFHX1JPIGJ1ZyBhbHNvIHBy
ZWRhdGVzIGVjMTBhMjRmMTBjOCAoInZmczogQ29udmVydCBqZmZzMgp0byB1c2UgdGhlIG5ldyBt
b3VudCBBUEkiKSwgc28gdGhlIEZpeGVzIHRhZyBkb2VzIG5vdCBtYXRjaCBpdC4KCi0tIApTYXNo
aWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvdGVuY2VudF8x
MzgzQzUyNjI3NkFEQzVGQTRBNzU4QzRFNEQ5OUIyMDcwMDlAcXEuY29tP3BhcnQ9MQoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1U
RCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWls
bWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
