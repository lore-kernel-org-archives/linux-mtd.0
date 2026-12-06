Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAE8D606A31F
	for <linux-mtd@archiver.kernel.org>; Sun,  6 Dec 2026 14:42:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Fktd0rER;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QcNlhjRS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=U8sHUM3RGwn2xwmcrZUeQl7Pf7sXqaWvHfpFYarn+eE=; b=Fktd0rERLDOW/qJiMKqAX0leEe
	GYTo6XrA7k/T9X731VyTvwzxxlmNv0MCVMjlluxH6c4qICxwZCQ8EygaZtf0X6vcVvXTMrh9Ngmzo
	QbDLPU3T3IJVsk5kmOoQ9nv0UQjnMJltv6X4zeZdAuOSwmloJMCAJfuqZ72plTMUetetDJRK933IP
	iPE2+wwJ/3bNR6z2F2V/cezLZ7GKFFypsJ+mvuladYXFnRudXbPgecHj0SvA92XLxmTWPopK7QbyS
	5eypS4pjpw/dd8KLlFJ/3LGguo+jLqvTLw784Joy71zv4VJ6dsYSgOpBs63+zaJg8ramKFQOcfUZ/
	ySwarwsA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaDRM-00000003g0Q-1H3t;
	Sun, 06 Dec 2026 14:42:12 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaDRL-00000003g0K-2O1N
	for linux-mtd@lists.infradead.org;
	Sun, 06 Dec 2026 14:42:11 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AF1F6601C5;
	Sun,  6 Dec 2026 14:42:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0447D1F0092B;
	Sun,  6 Dec 2026 14:42:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796568130;
	bh=Nn0Ip/67fy+Olm6uf7ih85e2MrkdBBKzqNvMi3QBOAg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QcNlhjRSf/SXytD0pOkhjAn9m+9JtjWKvzuGzNW3OBo86KpNy7w5ZXhI7H1LELFot
	 nlH/G0KGTZki5bdX2ByFw4OBTRW7atFg7bB38+56zMZ09RX5XcCdOCZeE4hlveLXPb
	 pwHmfVk5oW/8ruhL1HQlqt2ZawkctGJku+d4RGa2P3e1aqMEK6NL4fRODRso7H0S3X
	 XvJIrVIMlCKMUWaF+qLQnsryYuBzpN6ALMPkakb579s3H7ojZYf3TysUXD1aM0t39a
	 +uFyWUW8ko+gOxGHqCMN1rqkYDTWNpj7vd14anf8OVwyzpVC1Lp1lBx6NVAaNiFm5G
	 dE5tip5lkfdaA==
Message-ID: <sashiko-outbox-252486@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 2/4] dt-bindings: mtd: Add Cortina CS7542 NAND
 controller
To: "Fil Dunsky" <filipp.dunsky@gmail.com>, "Miquel Raynal" <miquel.raynal@bootlin.com>, "Richard
 Weinberger" <richard@nod.at>, "Vignesh Raghavendra" <vigneshr@ti.com>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Philipp Zabel" <p.zabel@pengutronix.de>
Cc: linux-mtd@lists.infradead.org, devicetree@vger.kernel.org
In-Reply-To: <20261206-b4-cs7542-nand-v9-2-b79bd1478bec@gmail.com>
References: <20261206-b4-cs7542-nand-v9-0-b79bd1478bec@gmail.com>
 <20261206-b4-cs7542-nand-v9-2-b79bd1478bec@gmail.com>
Date: Sun, 06 Dec 2026 14:42:09 +0000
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
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MyBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIGR0LWJpbmRpbmdzOiBt
dGQ6IGNzNzU0Mi1uYW5kIGNsYWltcyBzaGFyZWQgbXVsdGktaW50ZXJmYWNlCiAgZmxhc2ggY29u
dHJvbGxlcgotIFtMb3ddIGR0LWJpbmRpbmdzOiBtdGQ6IGNvcnRpbmEsY3M3NTQyLW5hbmQgb21p
dHMgaGFyZHdhcmUgRE1BCiAgcHJvcGVydGllcwotIFtMb3ddIGR0LWJpbmRpbmdzOiBtdGQ6IGNz
NzU0Mi1uYW5kIHJlZyBtaW5JdGVtcyBhbGxvd3Mgb21pdHRpbmcgZGF0YQogIGFwZXJ0dXJlCi0t
Cgpjb21taXQgY2U0ZDJjMTNkMGNlMWU2NjRjYzRkMGEzMzJlMDY5YTFiMjE2YzMwMQpBdXRob3I6
IEZpbCBEdW5za3kgPGZpbGlwcC5kdW5za3lAZ21haWwuY29tPgoKZHQtYmluZGluZ3M6IG10ZDog
QWRkIENvcnRpbmEgQ1M3NTQyIE5BTkQgY29udHJvbGxlcgoKVGhpcyBjb21taXQgYWRkcyBhIERl
dmljZXRyZWUgYmluZGluZyBzY2hlbWEgZm9yIHRoZSBDb3J0aW5hIFN5c3RlbXMgQ1M3NTQyCk5B
TkQgY29udHJvbGxlciwgZGVzY3JpYmluZyBpdHMgcmVnaXN0ZXIgYmxvY2ssIG9wdGlvbmFsIGJh
bmtlZCBkYXRhCmFwZXJ0dXJlLCBjbG9jaywgaW50ZXJydXB0LCBzaGFyZWQgcmVzZXQsIGFuZCBO
QU5EIGNoaXAgY2hpbGRyZW4uCgo+IGRpZmYgLS1naXQgYS9Eb2N1bWVudGF0aW9uL2RldmljZXRy
ZWUvYmluZGluZ3MvbXRkL2NvcnRpbmEsY3M3NTQyLW5hbmQueWFtbCBiL0RvY3VtZW50YXRpb24v
ZGV2aWNldHJlZS9iaW5kaW5ncy9tdGQvY29ydGluYSxjczc1NDItbmFuZC55YW1sCj4gbmV3IGZp
bGUgbW9kZSAxMDA2NDQKPiBpbmRleCAwMDAwMDAwMDAwMDAwLi43Yzk5NTNjNTkxMjdkCj4gLS0t
IC9kZXYvbnVsbAo+ICsrKyBiL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9tdGQv
Y29ydGluYSxjczc1NDItbmFuZC55YW1sCj4gQEAgLTAsMCArMSw5MCBAQAoKWyAuLi4gXQoKPiAr
ICBUaGUgZmxhc2ggY29udHJvbGxlciBhbHNvIGhhcyBhY2Nlc3MgdG8gdGhlIHNoYXJlZCBTU1Ag
RE1BIGVuZ2luZTsKPiArICB0aGUgcHJvZ3JhbW1lZC1JL08gaW50ZXJmYWNlIGRvZXMgbm90IHJl
cXVpcmUgdGhhdCBETUEgcmVzb3VyY2UuCgpbU2V2ZXJpdHk6IExvd10KQXMgcmVwb3J0ZWQgYnkg
TWlxdWVsIFJheW5hbCBvbiB2MiBbMV0sIHNob3VsZCB0aGlzIGJpbmRpbmcgaW5jbHVkZSBvcHRp
b25hbApkbWFzIChhbmQgZG1hLW5hbWVzLCBpZiBtdWx0aXBsZSBjaGFubmVscyBleGlzdCkgcHJv
cGVydGllcyBmb3IgdGhlIHNoYXJlZApTU1AgRE1BIGVuZ2luZT8KCkJpbmRpbmdzIHNob3VsZCBk
ZXNjcmliZSB0aGUgaGFyZHdhcmUgcmVzb3VyY2VzIGV2ZW4gd2hlbiBhIGRyaXZlciB1c2VzCnBy
b2dyYW1tZWQgSS9PLiAgQmVjYXVzZSB1bmV2YWx1YXRlZFByb3BlcnRpZXM6IGZhbHNlIGlzIHNl
dCwgYW55IERUUyBub2RlCnRoYXQgd2lyZXMgdXAgdGhlIERNQSBlbmdpbmUgd2lsbCBmYWlsIGR0
YnNfY2hlY2sgdW50aWwgdGhvc2UgcHJvcGVydGllcyBhcmUKYWRkZWQuCgpbIC4uLiBdCgo+ICtw
cm9wZXJ0aWVzOgo+ICsgIGNvbXBhdGlibGU6Cj4gKyAgICBjb25zdDogY29ydGluYSxjczc1NDIt
bmFuZAo+ICsKPiArICByZWc6Cj4gKyAgICBtaW5JdGVtczogMQo+ICsgICAgaXRlbXM6Cj4gKyAg
ICAgIC0gZGVzY3JpcHRpb246IEZsYXNoIGNvbnRyb2xsZXIgcmVnaXN0ZXJzCj4gKyAgICAgIC0g
ZGVzY3JpcHRpb246IEJhbmtlZCBOQU5EIGRhdGEgYXBlcnR1cmUKPiArCj4gKyAgcmVnLW5hbWVz
Ogo+ICsgICAgbWluSXRlbXM6IDEKPiArICAgIGl0ZW1zOgo+ICsgICAgICAtIGNvbnN0OiByZWdz
Cj4gKyAgICAgIC0gY29uc3Q6IGRhdGEKCltTZXZlcml0eTogTG93XQpXaHkgZG8gcmVnIGFuZCBy
ZWctbmFtZXMgYWxsb3cgb21pdHRpbmcgdGhlIGJhbmtlZCBOQU5EIGRhdGEgYXBlcnR1cmUgdmlh
Cm1pbkl0ZW1zOiAxIGZvciBhIHNpbmdsZS1Tb0MgY29tcGF0aWJsZT8KCk5laXRoZXIgdGhlIGJp
bmRpbmcgbm9yIHRoZSBjb21taXQgbWVzc2FnZSBkb2N1bWVudHMgYSBDUzc1NDIgdmFyaWFudCB3
aGVyZQp0aGUgZGF0YSBhcGVydHVyZSBpcyBhYnNlbnQuICBBbGxvd2luZyBpdCB0byBiZSBvbWl0
dGVkIGxldHMgaW5jb21wbGV0ZSBEVFMKbm9kZXMgcGFzcyBkdGJzX2NoZWNrIGFuZCByaXNrcyBi
cmVha2luZyBmb3J3YXJkIGNvbXBhdGliaWxpdHkgaWYgYSBkcml2ZXIKbGF0ZXIgcmVsaWVzIG9u
IHRoYXQgcmVnaW9uLgoKWyAuLi4gXQoKPiArICBpbnRlcnJ1cHRzOgo+ICsgICAgbWF4SXRlbXM6
IDEKPiArICAgIGRlc2NyaXB0aW9uOiBGbGFzaCBjb250cm9sbGVyIGludGVycnVwdAo+ICsKPiAr
ICByZXNldHM6Cj4gKyAgICBtYXhJdGVtczogMQo+ICsgICAgZGVzY3JpcHRpb246IFJlc2V0IHNo
YXJlZCBieSB0aGUgTkFORCwgcGFyYWxsZWwgTk9SIGFuZCBzZXJpYWwgZmxhc2gKPiArICAgICAg
aW50ZXJmYWNlcyBpbiB0aGUgZmxhc2ggY29udHJvbGxlcgo+ICsKPiArcGF0dGVyblByb3BlcnRp
ZXM6Cj4gKyAgIl5uYW5kQFsyLTlhLWZdJCI6IGZhbHNlCj4gKyAgIl5uYW5kQFswMV0kIjoKPiAr
ICAgIHR5cGU6IG9iamVjdAo+ICsgICAgJHJlZjogcmF3LW5hbmQtY2hpcC55YW1sIwo+ICsgICAg
cHJvcGVydGllczoKPiArICAgICAgcmVnOgo+ICsgICAgICAgIG1pbmltdW06IDAKPiArICAgICAg
ICBtYXhpbXVtOiAxCj4gKyAgICB1bmV2YWx1YXRlZFByb3BlcnRpZXM6IGZhbHNlCj4gKwo+ICty
ZXF1aXJlZDoKPiArICAtIGNvbXBhdGlibGUKPiArICAtIHJlZwo+ICsgIC0gY2xvY2tzCj4gKyAg
LSBpbnRlcnJ1cHRzCj4gKwo+ICt1bmV2YWx1YXRlZFByb3BlcnRpZXM6IGZhbHNlCgpbU2V2ZXJp
dHk6IE1lZGl1bV0KU2hvdWxkIHRoaXMgYmluZGluZyBtb2RlbCB0aGUgc2hhcmVkIGZsYXNoIGNv
bnRyb2xsZXIgYXMgYSBwYXJlbnQgbm9kZQppbnN0ZWFkIG9mIGNsYWltaW5nIGl0IHVuZGVyIGEg
TkFORC1vbmx5IGNvbXBhdGlibGU/CgpUaGlzIHNjaGVtYSBnaXZlcyBjb3J0aW5hLGNzNzU0Mi1u
YW5kIGV4Y2x1c2l2ZSBvd25lcnNoaXAgb2YgdGhlIGZsYXNoCmNvbnRyb2xsZXIgcmVnaXN0ZXJz
LCBpbnRlcnJ1cHQsIGFuZCByZXNldCwgd2hpbGUgbmFuZC1jb250cm9sbGVyLnlhbWwjIGFuZApw
YXR0ZXJuUHJvcGVydGllcyByZXN0cmljdCBjaGlsZHJlbiBzdHJpY3RseSB0byBebmFuZEBbMDFd
JC4gIFRoZSByZXNldHMKZGVzY3JpcHRpb24gbm90ZXMgdGhlIHNhbWUgYmxvY2sgYWxzbyBzZXJ2
ZXMgcGFyYWxsZWwgTk9SIGFuZCBzZXJpYWwgZmxhc2guCgpDb21taXQgIm10ZDogcmF3bmFuZDog
QWRkIENvcnRpbmEgQ1M3NTQyIGNvbnRyb2xsZXIgc3VwcG9ydCIgZXhjbHVzaXZlbHkKbWFwcyB0
aGUgMHgzMDAtYnl0ZSBibG9jayBvZiBpbnRlcmxlYXZlZCBjb250cm9sbGVyIGFuZCBOQU5EIHJl
Z2lzdGVycywgc28KYSBzaWJsaW5nIE5PUiBvciBzZXJpYWwgZmxhc2ggbm9kZSBjYW5ub3QgY2xh
aW0gaXQuICBMb2NraW5nIGluIGEgTkFORC1vbmx5CkFCSSBwcmV2ZW50cyBhZGRpbmcgdGhvc2Ug
aW50ZXJmYWNlcyBsYXRlciB3aXRob3V0IGRlcHJlY2F0aW5nIHRoZSBiaW5kaW5nLgoKUHV0dGlu
ZyB0aGUgc2hhcmVkIHJlZ2lzdGVycywgY2xvY2ssIGludGVycnVwdCwgYW5kIHJlc2V0IGluIGEg
cGFyZW50IGZsYXNoCmNvbnRyb2xsZXIgbm9kZSAoYXMgaW4gc3Qsc3RtMzItZm1jMi1lYmkueWFt
bCBvciBhcm0scGwzNXgtc21jLnlhbWwpIHdvdWxkCmF2b2lkIHR5aW5nIHRoZSB3aG9sZSBibG9j
ayB0byBOQU5ELgoKWzFdIGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL3IvODdwa3ZyeWlpaS5mc2ZA
Ym9vdGxpbi5jb20KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2
LyMvcGF0Y2hzZXQvMjAyNjEyMDYtYjQtY3M3NTQyLW5hbmQtdjktMC1iNzliZDE0NzhiZWNAZ21h
aWwuY29tP3BhcnQ9MgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8vbGlz
dHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
