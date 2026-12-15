Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A755F606A31F
	for <linux-mtd@archiver.kernel.org>; Tue, 15 Dec 2026 14:39:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2AYL9mPl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HA/QnCo4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=136ctbuOrOq8GqvQE/EwPQk/Mb3TJ3gT1CkqEFKFWh0=; b=2AYL9mPlu7yLQImJgrO8qca/cr
	lAKOJI8IeHrSlK6ACGZRDHQlihssI3t9dMUXhomdRDUcY9gyEEURkFdx8VcEUIBICZrVhkbaWJ2RT
	vSCWhbSbOOomWVvC/OmWsYOtdGU2R0lYzzG4pn0pM5rRLQe2IBKYwftHG76hOuNO8uixmdqf84Vgd
	mwOIT4dyjo/OnrGmANnGnHzdDJbvEsXzeuREpLeKYJrJb2dnFxq4yfpKJ7GzK3tFgGuJVcgpcFBmw
	k/JS3j4GWs36owapG35HqYKEtKlwEJEzUHIBRTi75PCb09079y6ykDSDNOvtnA5Qvv/jVRczJhQkl
	juHCH1KA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTh8-0000000Aryd-1eUY;
	Tue, 15 Dec 2026 14:39:58 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdTh6-0000000AryW-3w1A
	for linux-mtd@lists.infradead.org;
	Tue, 15 Dec 2026 14:39:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 48A52605C6;
	Tue, 15 Dec 2026 14:39:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9E381F00936;
	Tue, 15 Dec 2026 14:39:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797345596;
	bh=vPvTYIVlHXfBVYwyM/k9x2X+A4qfO1KCJa4G6OEhv78=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HA/QnCo4VnFGgIDzIzRbkXN3GXZpSJLhzg/Fx/8Hhn6IaozJbAx4euk3qWZ462YHu
	 iJY+nSpSDtstt3V3uFC4kdzIa8WOFdBiSEzP7EnYbgU2PPjOKSHGaEi3PZ1zjel3WY
	 pKG0TxrFceAmAasgRHcnbD9auXZxR/ZopUT6W0R8Ib5zWoAZQH0e+2UoNnDX1JAfTN
	 +VqR9IugCOEg0h5FFzsdq7veQxpKb93cvq6F9DK0LyJlKJV7gr6D4TVkx0NuHB8GeB
	 QfnYEosZU1BQRDxuc2Mjlf2+5MxmIbSyEwjrXOZgVkx34qjLFsM5dXeMYsirxoSnO+
	 LUYNd51YRhaTA==
Message-ID: <sashiko-outbox-270844@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] jffs2: reject undersized XREF nodes during scan
To: "Shawn Shao" <shawnq1@163.com>, dwmw2@infradead.org, richard@nod.at
Cc: linux-mtd@lists.infradead.org
In-Reply-To: <20261215142505.1841858-1-shawnq1@163.com>
References: <20261215142505.1841858-1-shawnq1@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 14:39:55 +0000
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
X-Spam-Status: No, score=-10.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gamZmczI6IG1pc3NpbmcgRml4
ZXMgdHJhaWxlciBmb3IgY29tbWl0IGFhOThkN2NmNTliNQotLQoKY29tbWl0IGNlMmE1NzYxODgx
MGZiZmRiYzQwODQ0MmUwZGI4ZTA3NDRlOWQyZWQKQXV0aG9yOiBTaGF3biBTaGFvIDxzaGF3bnEx
QDE2My5jb20+Cgo+IGpmZnMyOiByZWplY3QgdW5kZXJzaXplZCBYUkVGIG5vZGVzIGR1cmluZyBz
Y2FuCj4KPiBBIEpGRlMyIFhSRUYgbm9kZSBjYW4gYWR2ZXJ0aXNlIGEgdG90YWwgbGVuZ3RoIHNt
YWxsZXIgdGhhbiBzdHJ1Y3QKPiBqZmZzMl9yYXdfeHJlZi4gVGhlIHNjYW5uZXIgcGFzc2VzIGl0
IHRvIGpmZnMyX3NjYW5feHJlZl9ub2RlKCksIHdoaWNoCj4gY2hlY2tzIGEgQ1JDIG92ZXIgdGhl
IGZpeGVkLXNpemUgc3RydWN0dXJlLiBXaGVuIHRoZSBub2RlIGVuZHMgYXQgdGhlCj4gc2Nhbi1i
dWZmZXIgYm91bmRhcnksIHRoYXQgcmVhZCBnb2VzIGJleW9uZCB0aGUgYnVmZmVyLgo+Cj4gUmVq
ZWN0IGEgbm9kZSBzaG9ydGVyIHRoYW4gaXRzIGZpeGVkIGhlYWRlciBiZWZvcmUgY2FsbGluZyB0
aGUgWFJFRgo+IHNjYW5uZXIsIGFuZCBhY2NvdW50IGZvciB0aGUgcmVqZWN0ZWQgYnl0ZXMgYXMg
ZGlydHkgc3BhY2UuCj4KPiBTaWduZWQtb2ZmLWJ5OiBTaGF3biBTaGFvIDxzaGF3bnExQDE2My5j
b20+CgpbU2V2ZXJpdHk6IExvd10KVGhpcyBsb29rcyBsaWtlIGEgYnVnIGZpeCBmb3IgeHJlZiBu
b2RlIHNjYW5uaW5nLiAgU2hvdWxkIHRoaXMgaW5jbHVkZToKCiAgRml4ZXM6IGFhOThkN2NmNTli
NSAoIltKRkZTMl1bWEFUVFJdIFhBVFRSIHN1cHBvcnQgb24gSkZGUzIgKHZlcnNpb24uIDUpIikK
Ci0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQv
MjAyNjEyMTUxNDI1MDUuMTg0MTg1OC0xLXNoYXducTFAMTYzLmNvbT9wYXJ0PTEKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eCBNVEQg
ZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1h
bi9saXN0aW5mby9saW51eC1tdGQvCg==
