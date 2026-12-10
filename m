Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02D2F606A6BC
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 10:03:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L7NqC1/x;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dA53ZIv/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:To:Subject:From:Message-ID:Cc:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MURR5bYWsmK8M+m9lVH3MFy9o4bj72x2UzU9UAAOOAQ=; b=L7NqC1/xMqPVMkXsveZXIyHvRC
	n0HBKPUfrNjcQX+cdinG+AJ0LfIPw/rnM6n8SVYUIDvwn5JXR9Aq6MvPDoS4oHQwUT3yD/ZImfzBM
	MC6bSL0en4hfacEatF33xvbpXD8mw28iMljflss6+sPt/aPsXGgVpa/eNliknZ6tLRU6LYgK4oD5g
	+NQ4WB5BmTsy9gRxcpBoEYhkzKE1NXv1+UDiYLyjWzH6hyYimf+dteLszYBlQFfPMr2O/AzbIlHc3
	YWF7UB/2orn0PvtadsCBqzom2/X2tMD/GWp5iHodPZFaundabPxF8JZtQXE/qTVFWQEr6HZbANMmC
	eR/QTXvQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbazt-0000000EUWK-2QOI;
	Thu, 10 Dec 2026 10:03:33 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbazr-0000000EUUF-27Lc
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 10:03:32 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 050F6445BD;
	Thu, 10 Dec 2026 10:03:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F3A61F00A10;
	Thu, 10 Dec 2026 10:03:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796897010;
	bh=CIJygHbniRPLWCMxZvPzmM3E4qqXnGuEpG0TnuWd6Fc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=dA53ZIv/J0XE+iDY0+gzu26s7YXx0oUnJlOAv1roAD3Fk728BOQFTPNYYIhPEt+5E
	 pCT+20ul6LaSHbs/iXitUCki+nUFe0sLreWFPzC5OIEEaYYeoZ17bi+EMRGPgJwzSE
	 z+204VS+C7qMQ9TJJYC3hNPdj6P7I51mz6VsyPnTol7ledugMMBnUDc8Dc/sbdWzP8
	 h5Mq4bLpXAW6CK8n70Tn9EnrapIz2gzDv0cFaHvstQ2AnlLZ4HVBvcEefy+LYgr2pe
	 ZMmdCfCP17J6PzXpfEWvENOwR3D0ajUmp93+zJsB+3e85gYhOsioqNK+eL+qMiS2Q6
	 pkUXcZdk2j+SA==
Message-ID: <sashiko-outbox-260740@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/1] Add SPI NOR drivers for XTX's Q512F to Q2G.
To: "Elijah Qu" <weiheng.qu@xtxtech.com>, tudor.ambarus@linaro.org, pratyush@kernel.org, mwalle@kernel.org, miquel.raynal@bootlin.com, richard@nod.at, vigneshr@ti.com, linux-mtd@lists.infradead.org
In-Reply-To: <20261210095120.676099-2-weiheng.qu@xtxtech.com>
References: <20261210095120.676099-1-weiheng.qu@xtxtech.com>
 <20261210095120.676099-2-weiheng.qu@xtxtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 10:03:30 +0000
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
NCBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIG10ZDogc3BpLW5vcjog
eHR4OiByZWR1bmRhbnQgc3RhdGljIGVudHJpZXMgdmlvbGF0ZQogIFNGRFAtZmlyc3QgY29udHJh
Y3QKLSBbTWVkaXVtXSBtdGQ6IHNwaS1ub3I6IHh0eDogb2Jzb2xldGUgZmxhc2hfaW5mbyBuYW1l
IGV4cG9zZXMgc3lzZnMKICBwYXJ0bmFtZSBBQkkKLSBbTWVkaXVtXSBtdGQ6IHNwaS1ub3I6IHh0
eDogbWlzc2luZyA0LWJ5dGUgYWRkcmVzc2luZyBmYWxscyBiYWNrIHRvCiAgU3BhbnNpb24gQlJX
UgotIFtMb3ddIG10ZDogc3BpLW5vcjogeHR4OiB3cm9uZyB0aGlyZC1wYXJ0eSBjb3B5cmlnaHQg
YW5kIGluY29tcGxldGUKICBjb21taXQgbG9nCi0tCgpjb21taXQgMjJhMDgyYWQwZWQzMjBmMjgy
MWYxOWI0NjE5OTg1MzFmZDIxMDM1MQpBdXRob3I6IEVsaWphaCBRdSA8d2VpaGVuZy5xdUB4dHh0
ZWNoLmNvbT4KCkFkZCBTUEkgTk9SIGRyaXZlcnMgZm9yIFhUWCdzIFE1MTJGIHRvIFEyRy4KClRo
aXMgY29tbWl0IGFkZHMgYSBuZXcgWFRYIG1hbnVmYWN0dXJlciBkcml2ZXIgdG8gdGhlIFNQSSBO
T1Igc3Vic3lzdGVtCndpdGggc3RhdGljIGVudHJpZXMgZm9yIGZpdmUgNjQgTWlCIHRvIDI1NiBN
aUIgZmxhc2ggcGFydHMuCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL210ZC9zcGktbm9yL3h0eC5j
IGIvZHJpdmVycy9tdGQvc3BpLW5vci94dHguYwo+IG5ldyBmaWxlIG1vZGUgMTAwNjQ0Cj4gaW5k
ZXggMDAwMDAwMDAwMDAwMC4uMzRhMWM5Yjk4YWJlYwo+IC0tLSAvZGV2L251bGwKPiArKysgYi9k
cml2ZXJzL210ZC9zcGktbm9yL3h0eC5jCj4gQEAgLTAsMCArMSw0NSBAQAo+ICsvLyBTUERYLUxp
Y2Vuc2UtSWRlbnRpZmllcjogR1BMLTIuMAo+ICsvKgo+ICsgKiBDb3B5cmlnaHQgKEMpIDIwMDUs
IEludGVjIEF1dG9tYXRpb24gSW5jLgo+ICsgKiBDb3B5cmlnaHQgKEMpIDIwMTQsIEZyZWVzY2Fs
ZSBTZW1pY29uZHVjdG9yLCBJbmMuCj4gKyAqLwoKW1NldmVyaXR5OiBMb3ddClNob3VsZCB0aGlz
IG5ldyBmaWxlIGNhcnJ5IGFuIFhUWCBjb3B5cmlnaHQgKG9yIG5vbmUpIGluc3RlYWQgb2YKY29w
eS1wYXN0ZWQgMjAwNS8yMDE0IEludGVjIEF1dG9tYXRpb24gYW5kIEZyZWVzY2FsZSBub3RpY2Vz
PwoKQWxzbywgdGhlIGNvbW1pdCBtZXNzYWdlIG1lbnRpb25zIG9ubHkgUTUxMkYgdG8gUTJHLCBv
bWl0dGluZyB0aGUgdHdvClctc2VyaWVzIHBhcnRzICh4dDI1dzUxMmIgYW5kIHh0MjV3MWdiKSBh
ZGRlZCBpbiB4dHhfbm9yX3BhcnRzW10uCgpbIC4uLiBdCgo+ICtzdGF0aWMgY29uc3Qgc3RydWN0
IGZsYXNoX2luZm8geHR4X25vcl9wYXJ0c1tdID0gewo+ICsJewo+ICsJCS5pZCA9IFNOT1JfSUQo
MHgwYiwgMHg2MCwgMHgxYSksCj4gKwkJLm5hbWUgPSAieHQyNXE1MTJmIiwKCltTZXZlcml0eTog
TWVkaXVtXQpTaG91bGQgdGhlIG9ic29sZXRlIC5uYW1lIGZpZWxkIGJlIGRyb3BwZWQgZnJvbSBh
bGwgZml2ZSB4dHhfbm9yX3BhcnRzW10KZW50cmllcz8KCnN0cnVjdCBmbGFzaF9pbmZvIGRvY3Vt
ZW50cyAubmFtZSBhcyBvYnNvbGV0ZSBmb3IgbmV3IGFkZGl0aW9ucy4gIFNldHRpbmcKaXQgbWFr
ZXMgc3BpX25vcl9zY2FuKCkgcG9wdWxhdGUgbm9yLT5wYXJ0bmFtZSBhbmQgZXhwb3NlIHRoZSBz
eXNmcwpwYXJ0bmFtZSBhdHRyaWJ1dGUgYXMgYSBwZXJtYW5lbnQgdXNlcnNwYWNlIEFCSSBmb3Ig
My1ieXRlIEpFREVDIElEcyB0aGF0Cm1hbnVmYWN0dXJlcnMgY29tbW9ubHkgcmV1c2UuICBQYXJ0
IG5hbWVzIHNob3VsZCBnbyBpbiBjb21tZW50cyBpbnN0ZWFkLgoKPiArCQkuc2l6ZSA9IFNaXzY0
TSwKPiArCQkubm9fc2ZkcF9mbGFncyA9IFNFQ1RfNEsgfCBTUElfTk9SX0RVQUxfUkVBRCB8IFNQ
SV9OT1JfUVVBRF9SRUFELAoKW1NldmVyaXR5OiBNZWRpdW1dCkRvIHRoZXNlIGZpdmUgWFRYIGZs
YXNoZXMgbmVlZCBzdGF0aWMgZW50cmllcyB3aXRoIC5zaXplIGFuZAoubm9fc2ZkcF9mbGFncyBh
dCBhbGwsIHJhdGhlciB0aGFuIHJlbHlpbmcgb24gU0ZEUCBhbmQKc3BpX25vcl9nZW5lcmljX2Zs
YXNoPwoKTm9uZSBvZiB0aGUgZW50cmllcyBkZWNsYXJlIG5vbi1TRkRQIGNhcGFiaWxpdGllcyBz
dWNoIGFzIGxvY2tpbmcgZmxhZ3MsCk9UUCwgb3IgZml4dXBzLiAgU2V0dGluZyBhIG5vbi16ZXJv
IC5zaXplIGFsc28gbWFrZXMgc3BpX25vcl9uZWVkc19zZmRwKCkKcmV0dXJuIGZhbHNlLCBzbyBz
cGlfbm9yX2luaXRfcGFyYW1zKCkgc2lsZW50bHkgaWdub3JlcyBTRkRQIHBhcnNlIGVycm9ycwpp
bnN0ZWFkIG9mIGZhaWxpbmcgcHJvYmUgY2xlYW5seS4KCklmIHRoZXNlIGRldmljZXMgZGVmaW5l
IFNGRFAgdGFibGVzLCB0aGV5IHNob3VsZCByZWx5IG9uCnNwaV9ub3JfZ2VuZXJpY19mbGFzaCwg
b3IgbGVhdmUgLnNpemUgYXMgMCBpZiBub24tU0ZEUCBmbGFncyBvciBmaXh1cHMKYXJlIG5lZWRl
ZC4KClsgLi4uIF0KCj4gKy8qIFhUWCAoU2hlbnpoZW4gWFRYIFRlY2hub2xvZ3kgSW5jLikgKi8K
PiArY29uc3Qgc3RydWN0IHNwaV9ub3JfbWFudWZhY3R1cmVyIHNwaV9ub3JfeHR4ID0gewo+ICsJ
Lm5hbWUgPSAieHR4IiwKPiArCS5wYXJ0cyA9IHh0eF9ub3JfcGFydHMsCj4gKwkubnBhcnRzID0g
QVJSQVlfU0laRSh4dHhfbm9yX3BhcnRzKSwKPiArfTsKCltTZXZlcml0eTogTWVkaXVtXQpXaGF0
IGhhcHBlbnMgb24gdGhlIG5vbi1TRkRQIGZhbGxiYWNrIHBhdGggd2hlbiB0aGVzZSA+MTYgTWlC
IGZsYXNoZXMKc3dpdGNoIHRvIDQtYnl0ZSBhZGRyZXNzaW5nIHdpdGhvdXQgYSBzZXRfNGJ5dGVf
YWRkcl9tb2RlIG9yIDRCLW9wY29kZQpmaXh1cD8KCkJlY2F1c2Ugc3BpX25vcl94dHggcmVnaXN0
ZXJzIG5vIGZpeHVwcyBhbmQgbm9uLXplcm8gLnNpemUgbGV0cyBwcm9iZQpjb250aW51ZSB3aGVu
IFNGRFAgaXMgYWJzZW50IG9yIGZhaWxzIHRvIHBhcnNlLCBzcGlfbm9yX2xhdGVfaW5pdF9wYXJh
bXMoKQpkZWZhdWx0cyBwYXJhbXMtPnNldF80Ynl0ZV9hZGRyX21vZGUgdG8gc3BpX25vcl9zZXRf
NGJ5dGVfYWRkcl9tb2RlX2Jyd3IoKS4KCnNwaV9ub3Jfc2V0X2FkZHJfbmJ5dGVzKCkgdGhlbiBw
cm9tb3RlcyBhZGRyX25ieXRlcyB0byA0IHdoaWxlIGtlZXBpbmcKMy1ieXRlIG9wY29kZXMsIHNv
IHNwaV9ub3JfaW5pdCgpIHNlbmRzIFNwYW5zaW9uJ3MgMHgxNyBCUldSIG9wY29kZS4KVW5sZXNz
IHRoZXNlIFhUWCBwYXJ0cyBzdXBwb3J0IEJSV1IgcmF0aGVyIHRoYW4gSkVERUMgRU40Qi9FWDRC
IG9yIDQtYnl0ZQpvcGNvZGVzLCB0aGV5IHN0YXkgaW4gMy1ieXRlIG1vZGUgYW5kIG1pc2FkZHJl
c3MgcmVhZHMsIHdyaXRlcywgYW5kIGVyYXNlcy4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBo
dHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTAwOTUxMjAuNjc2MDk5LTEtd2Vp
aGVuZy5xdUB4dHh0ZWNoLmNvbT9wYXJ0PTEKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxp
c3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQv
Cg==
