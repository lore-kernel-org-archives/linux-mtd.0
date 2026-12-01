Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCF7160A5BDF
	for <linux-mtd@archiver.kernel.org>; Tue,  1 Dec 2026 16:19:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kZvmeBa0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=O/M0bGvj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Ki09SMZM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IE68ygB2nMD1EOUoenQL8v8PmXBwv8hWWxRE3nbNUvI=; b=kZvmeBa0vvq++yzjFoI18IKp3v
	yWumf6gHDm1l0Mm8papLvi5+X3bHP11PtgNmJY+i4BzyQywK+B+VAATWaOXeZRuqbRCznVD1C1xm0
	bhggjcTJM/zvYOT+xEKhR9G6sDMSNwNRoOiZotEh+9zQzpVBaPMr/tvit07I3RWD3dd7V/3val3T7
	aMMrirXm9vkG5VRTthj00uNaA9XfY1VlaykZ6Cc1+Fdeq45W0SfemPdbgJmPWvMG+hMZxImZw2PXx
	aF3VVSPiu4I1Q05EoohSZBd8JlMizjjx5L+jPPEVd34i6w0wZvbFdBb8IPr/Fv1E1IlL8UMrl2yXr
	eyI9C5qw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYQaD-00000008hMx-3EQK;
	Tue, 01 Dec 2026 16:19:57 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYQZu-00000008gtr-28cn
	for linux-mtd@bombadil.infradead.org;
	Tue, 01 Dec 2026 16:19:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=nfzAcnWpNjnxeOWw+zLQXzkNmKR+gmiCSCcp5wN1OF0=; b=O/M0bGvjIqqZ9TdWGpfz++8E/M
	d529DYRwmYLWC2+CSUJyekRXNwwHOr/Fn0Ozay5ABOr4QN1IEMxmpdRsCNRC9U5nuLQycGT5OSl0Z
	8W72q5Zn+a2qRN3uxXy1HrL9H4wlK8N/VwjI0UhOKxXaUkQ/YkhtzfDevVOhdw243QFfELA/fJWKw
	xpyptMnyby2o5j1879WUtq3oZhHCeustuIUaWOkHjF+dY41BcdWUd6TW1+S8qG3z6YoD9RWolHmJ5
	fGd2j9QjWYbbT4lOS3ggAG0ftxVhyCQ+z5csvlzU46IzuAcv6Box6ozkYVAMR2RHKmjiyC050lAdh
	Smi2SIfQ==;
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYQZl-0000000BEWM-0s5a
	for linux-mtd@lists.infradead.org;
	Tue, 01 Dec 2026 16:19:32 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so152644875e9.1
        for <linux-mtd@lists.infradead.org>; Tue, 01 Dec 2026 08:19:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thegoodpenguin-co-uk.20260707.gappssmtp.com; s=20260707; t=1796141967; x=1796746767; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nfzAcnWpNjnxeOWw+zLQXzkNmKR+gmiCSCcp5wN1OF0=;
        b=Ki09SMZMkkkXClIZ6TScSSbvRwUuZ7ozM4GH2qSxMSEogABN1MjqULcNJySrX0YoT/
         RnQxGChq9hPfYo3fDp3C6Pm94GOCBmnH9Lq9JOz8H6eNdshFDWDb2rCkqPeWnzyfLiIp
         9Kwe0vkvzb7jP0MtoRsx2XQiNrU/yLDw+ITe8qbAIRT2tjezy2RHkfKKqhlTitceqSz5
         A5/mryoxOQKik8pd8sB8ZQ4ZN13hf/FiYOScL6iC2ccB5yWBqvgYXcU9CIgdA0hA3fhh
         9QuT/JjQQkzf/O5ib8lzFPRwcDnHJ8eOSGV/mqD9IRGUkY2pmWN7iE288eMMD4XbJ4YS
         NJSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141967; x=1796746767;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nfzAcnWpNjnxeOWw+zLQXzkNmKR+gmiCSCcp5wN1OF0=;
        b=No/pSZEKiwlC7rZoD28k+9pAj20VnMb2bV76jONpUlzOl9rc+jLVN3eK9A2aIQi4jA
         CGWjESMGgyHo1iJEAycM/1Es4407xg4sYKFGTZTMAe/jfgygSjBIaOyZclZn1CRu57Kq
         X6iljog9GvVz7+1BtC2IO5Zylh6z/84yldZwaLbUvTWzeyhuQmw/CTCkmdcJxXNzpFlB
         n10DS9npZN/auXvqo/G7KHJH0TjVQz3FYUv4xOFJ8l1VvbYDlCpqgZEm7zfx+mqwB06A
         LxzCaIVBmot+mw06JNXIIWric21PykFUlUuwuuPiFVTHliWH5STkpuYbAd74RZMEIV3t
         ql1A==
X-Gm-Message-State: APuU4Z9nZAjAIxzg2pMo9ECZZfg8LHV6XleM9WtaZPQJT2ogDz8g5c6L
	5xJSzA8ZnceHR2QTFxS7SE66fJ3EKoJ7Hvdxn4IirTs8HmvXawNSkyZ+AwJYG0DxmCg=
X-Gm-Gg: AZFdTZffI5FyYEVYnN2xHiVj/XxIh5uXCeZ0MStoy8nZCmHzmwje6ciAfHT54g4JnIj
	wyO/EMBYyzPQFJwZP/QQBYzRFR4wOEN8yVfrGCMHIN/kvWWJyOfklrD7F+waFdutGHmsg1abfmE
	AdXFKD6JydtnKphuahekw/wHC7/ZkRs/DqL4GjV+TWT4aVEAF42hwBSAXdYiQp3BK4UViK1u6ZH
	HO/Q97l/tU2NoerQ6qo0pLNE45fzX3Y2xOgnSD8RPFe9iZ3p048GZ44vwfQ+Yq7bM7T6EKZgmVj
	Id1ItsGfczd35Qz65w/2Nln8C1jZwlex4+p2OjCqTZUYq89ZoKQHis0HLpjWhZQBmMFj5aWlsd8
	AP9jdOL/1FJBeZjhQI9sAOgFw0dYzpjK0E+tm5JQ6TKfbbWl8s5VBdL1+9PRwkKVIy94G/Qk0bY
	y2ASXR/o4mF+ULTQSd+adx+Puyptdjvry5sT2DLefd/06BqwcXvdIrJesYemjoUq6is+IKMOaSH
	a9afxN3/aC/fYnyOeXHHXHPVE7zN2PkCPt4jNvz15193AbOyK0Q6X+yJphtqi2WJ9vWmuQHn3FY
	Y06L9QsZ0ExlRZS1O7LEw4vidR0e6adC8C9VoV3zShcdEL6/plfKBM4xhRwYJwHk6ykcEyw1wA9
	a2IIFGz98kDTrnLUBvkmwOphc1w==
X-Received: by 2002:a05:600c:848a:b0:4a2:1960:6fa with SMTP id 5b1f17b1804b1-4bb887fb678mr694764765e9.4.1796141966796;
        Tue, 01 Dec 2026 08:19:26 -0800 (PST)
Received: from [10.42.0.1] ([2a00:23c7:1d1a:9c01:30e5:6d0:8d5d:1fe7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a15absm945231845e9.9.2026.12.01.08.19.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:19:26 -0800 (PST)
From: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Date: Tue, 01 Dec 2026 16:18:55 +0000
Subject: [PATCH v2 09/10] mtd: nand: Unify list terminator for *_device_id
 lists
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261201-acpi-mtd-v2-9-e3323514e85b@thegoodpenguin.co.uk>
References: <20261201-acpi-mtd-v2-0-e3323514e85b@thegoodpenguin.co.uk>
In-Reply-To: <20261201-acpi-mtd-v2-0-e3323514e85b@thegoodpenguin.co.uk>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Pratyush Yadav <pratyush@kernel.org>, Michael Walle <mwalle@kernel.org>, 
 Takahiro Kuwano <takahiro.kuwano@infineon.com>, 
 Vladimir Zapolskiy <vz@mleia.com>, Robert Jarzmik <robert.jarzmik@free.fr>, 
 Alexander Usyskin <alexander.usyskin@intel.com>, 
 Joern Engel <joern@lazybastard.org>, 
 Madhavan Srinivasan <maddy@linux.ibm.com>, 
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Shrikanth Hegde <sshegde@linux.ibm.com>, 
 Michal Simek <michal.simek@amd.com>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Brian Norris <computersforpeace@gmail.com>, 
 Kamal Dasu <kamal.dasu@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 William Zhang <william.zhang@broadcom.com>, 
 Anand Gore <anand.gore@broadcom.com>, 
 Kursad Oney <kursad.oney@broadcom.com>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>, 
 Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>, 
 Han Xu <han.xu@nxp.com>, Paul Cercueil <paul@crapouillou.net>, 
 Harvey Hunt <harveyhuntnexus@gmail.com>, 
 Keguang Zhang <keguang.zhang@gmail.com>, 
 Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>, 
 Liang Yang <liang.yang@amlogic.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, Manivannan Sadhasivam <mani@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
 Alexandre Torgue <alexandre.torgue@foss.st.com>, 
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Stefan Agner <stefan@agner.ch>, 
 Lucas Stach <dev@lynxeye.de>, Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Jacky Huang <ychuang3@nuvoton.com>, 
 Shan-Chun Hung <schung@nuvoton.com>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Linus Walleij <linusw@kernel.org>, 
 Kyungmin Park <kyungmin.park@samsung.com>
Cc: linux-mtd@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linuxppc-dev@lists.ozlabs.org, imx@lists.linux.dev, 
 linux-mips@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-arm-msm@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-stm32@st-md-mailman.stormreply.com, linux-sunxi@lists.linux.dev, 
 linux-tegra@vger.kernel.org, 
 Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796141937; l=3617;
 i=pzalewski@thegoodpenguin.co.uk; s=20260430; h=from:subject:message-id;
 bh=L57desKnq4SweqpLVEYKz76WqgUpkqaspEqOMVMB2qw=;
 b=V/NYWXNyWWrDM04ATJ61U/zz4SqMZwNUtsgEq7tuOYglSL1CDPrJo84kJwA0q6e/O8w11/xkq
 ySVhgPIryBaAlZj+sUKejxwAbM4XYgF/mIoA1Xd0sNzzCJyGHaaqxaw
X-Developer-Key: i=pzalewski@thegoodpenguin.co.uk; a=ed25519;
 pk=vHq4n9IonORH2GTzLv8r6CWAFHzgfBuNkQPXA8NSly0=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_161929_542669_87FE5A88 
X-CRM114-Status: GOOD (  18.60  )
X-Spam-Score: 0.0 (/)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VW5pZnkgdGhlIGxpc3QgdGVybWluYXRvciB0byBoYXZlIGEgc2luZ2xlIHNwYWNlIGJldHdlZW4g
dGhlIGJyYWNrZXRzIGFuZApubyB0cmFpbGluZyBjb21tYS4gVGhpcyBjaGFuZ2UgZG9lc24ndCBp
bnRyb2R1Y2UgYW55IGRpZmZzIGJldHdlZW4KcHJlL3Bvc3QgdG8gdGhlIGNvbXBpbGVkIGJpbmFy
aWVzIG9mIHRoZSBtb2RpZmllZCBkcml2ZXJzIGFuZCBqdXN0IGFsaWducwp0aGVzZSB0byB0aGUg
Y29tbW9uIHN0eWxlIHdpdGggb3RoZXIgKl9kZXZpY2VfaWQgYXJyYXlzLgoKU2lnbmVkLW9mZi1i
eTogUGF3ZWwgWmFsZXdza2kgPHB6YWxld3NraUB0aGVnb29kcGVuZ3Vpbi5jby51az4KQWNrZWQt
Ynk6IFV3ZSBLbGVpbmUtS8O2bmlnIDx1LmtsZWluZS1rb2VuaWdAYmF5bGlicmUuY29tPgotLS0K
IGRyaXZlcnMvbXRkL25hbmQvZWNjLW10ay5jICAgICAgICAgICAgICAgICB8IDIgKy0KIGRyaXZl
cnMvbXRkL25hbmQvZWNjLW14aWMuYyAgICAgICAgICAgICAgICB8IDIgKy0KIGRyaXZlcnMvbXRk
L25hbmQvZWNjLXJlYWx0ZWsuYyAgICAgICAgICAgICB8IDIgKy0KIGRyaXZlcnMvbXRkL25hbmQv
b25lbmFuZC9vbmVuYW5kX29tYXAyLmMgICB8IDIgKy0KIGRyaXZlcnMvbXRkL25hbmQvb25lbmFu
ZC9vbmVuYW5kX3NhbXN1bmcuYyB8IDMgKystCiBkcml2ZXJzL210ZC9uYW5kL3NwaS9jb3JlLmMg
ICAgICAgICAgICAgICAgfCA0ICsrLS0KIDYgZmlsZXMgY2hhbmdlZCwgOCBpbnNlcnRpb25zKCsp
LCA3IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2RyaXZlcnMvbXRkL25hbmQvZWNjLW10ay5j
IGIvZHJpdmVycy9tdGQvbmFuZC9lY2MtbXRrLmMKaW5kZXggYTNhMjg1MTcwZmNkLi44NTRmNTEz
YzQ5NTIgMTAwNjQ0Ci0tLSBhL2RyaXZlcnMvbXRkL25hbmQvZWNjLW10ay5jCisrKyBiL2RyaXZl
cnMvbXRkL25hbmQvZWNjLW10ay5jCkBAIC01MzAsNyArNTMwLDcgQEAgc3RhdGljIGNvbnN0IHN0
cnVjdCBvZl9kZXZpY2VfaWQgbXRrX2VjY19kdF9tYXRjaFtdID0gewogCQkuY29tcGF0aWJsZSA9
ICJtZWRpYXRlayxtdDc5ODYtZWNjIiwKIAkJLmRhdGEgPSAmbXRrX2VjY19jYXBzX210Nzk4NiwK
IAl9LAotCXt9LAorCXsgfQogfTsKIAogc3RhdGljIGludCBtdGtfZWNjX3Byb2JlKHN0cnVjdCBw
bGF0Zm9ybV9kZXZpY2UgKnBkZXYpCmRpZmYgLS1naXQgYS9kcml2ZXJzL210ZC9uYW5kL2VjYy1t
eGljLmMgYi9kcml2ZXJzL210ZC9uYW5kL2VjYy1teGljLmMKaW5kZXggNDFlZTQ5NDE5Nzk4Li4z
MDQzNGVjOGY2YTAgMTAwNjQ0Ci0tLSBhL2RyaXZlcnMvbXRkL25hbmQvZWNjLW14aWMuYworKysg
Yi9kcml2ZXJzL210ZC9uYW5kL2VjYy1teGljLmMKQEAgLTg1OSw3ICs4NTksNyBAQCBzdGF0aWMg
Y29uc3Qgc3RydWN0IG9mX2RldmljZV9pZCBteGljX2VjY19vZl9pZHNbXSA9IHsKIAl7CiAJCS5j
b21wYXRpYmxlID0gIm14aWN5LG5hbmQtZWNjLWVuZ2luZS1yZXYzIiwKIAl9LAotCXsgLyogc2Vu
dGluZWwgKi8gfSwKKwl7IH0KIH07CiBNT0RVTEVfREVWSUNFX1RBQkxFKG9mLCBteGljX2VjY19v
Zl9pZHMpOwogCmRpZmYgLS1naXQgYS9kcml2ZXJzL210ZC9uYW5kL2VjYy1yZWFsdGVrLmMgYi9k
cml2ZXJzL210ZC9uYW5kL2VjYy1yZWFsdGVrLmMKaW5kZXggZmI1NzNjN2YyMjgwLi5hNTliNmVj
YmRkMTkgMTAwNjQ0Ci0tLSBhL2RyaXZlcnMvbXRkL25hbmQvZWNjLXJlYWx0ZWsuYworKysgYi9k
cml2ZXJzL210ZC9uYW5kL2VjYy1yZWFsdGVrLmMKQEAgLTQ0OCw3ICs0NDgsNyBAQCBzdGF0aWMg
Y29uc3Qgc3RydWN0IG9mX2RldmljZV9pZCBydGxfZWNjX29mX2lkc1tdID0gewogCXsKIAkJLmNv
bXBhdGlibGUgPSAicmVhbHRlayxydGw5MzAxLWVjYyIsCiAJfSwKLQl7IC8qIHNlbnRpbmVsICov
IH0sCisJeyB9CiB9OwogTU9EVUxFX0RFVklDRV9UQUJMRShvZiwgcnRsX2VjY19vZl9pZHMpOwog
CmRpZmYgLS1naXQgYS9kcml2ZXJzL210ZC9uYW5kL29uZW5hbmQvb25lbmFuZF9vbWFwMi5jIGIv
ZHJpdmVycy9tdGQvbmFuZC9vbmVuYW5kL29uZW5hbmRfb21hcDIuYwppbmRleCA0YzEzNzkzNDNm
YmQuLjllZmRlNjA0ZTBlYiAxMDA2NDQKLS0tIGEvZHJpdmVycy9tdGQvbmFuZC9vbmVuYW5kL29u
ZW5hbmRfb21hcDIuYworKysgYi9kcml2ZXJzL210ZC9uYW5kL29uZW5hbmQvb25lbmFuZF9vbWFw
Mi5jCkBAIC01ODcsNyArNTg3LDcgQEAgc3RhdGljIHZvaWQgb21hcDJfb25lbmFuZF9yZW1vdmUo
c3RydWN0IHBsYXRmb3JtX2RldmljZSAqcGRldikKIAogc3RhdGljIGNvbnN0IHN0cnVjdCBvZl9k
ZXZpY2VfaWQgb21hcDJfb25lbmFuZF9pZF90YWJsZVtdID0gewogCXsgLmNvbXBhdGlibGUgPSAi
dGksb21hcDItb25lbmFuZCIsIH0sCi0Je30sCisJeyB9CiB9OwogTU9EVUxFX0RFVklDRV9UQUJM
RShvZiwgb21hcDJfb25lbmFuZF9pZF90YWJsZSk7CiAKZGlmZiAtLWdpdCBhL2RyaXZlcnMvbXRk
L25hbmQvb25lbmFuZC9vbmVuYW5kX3NhbXN1bmcuYyBiL2RyaXZlcnMvbXRkL25hbmQvb25lbmFu
ZC9vbmVuYW5kX3NhbXN1bmcuYwppbmRleCA4YzJkMzg2NmE2ZDYuLmJmNTE2MTMwMTMwZSAxMDA2
NDQKLS0tIGEvZHJpdmVycy9tdGQvbmFuZC9vbmVuYW5kL29uZW5hbmRfc2Ftc3VuZy5jCisrKyBi
L2RyaXZlcnMvbXRkL25hbmQvb25lbmFuZC9vbmVuYW5kX3NhbXN1bmcuYwpAQCAtOTg0LDcgKzk4
NCw4IEBAIHN0YXRpYyBjb25zdCBzdHJ1Y3QgcGxhdGZvcm1fZGV2aWNlX2lkIHMzY19vbmVuYW5k
X2RyaXZlcl9pZHNbXSA9IHsKIAl9LCB7CiAJCS5uYW1lCQk9ICJzNXBjMTEwLW9uZW5hbmQiLAog
CQkuZHJpdmVyX2RhdGEJPSBUWVBFX1M1UEMxMTAsCi0JfSwgeyB9LAorCX0sCisJeyB9CiB9Owog
TU9EVUxFX0RFVklDRV9UQUJMRShwbGF0Zm9ybSwgczNjX29uZW5hbmRfZHJpdmVyX2lkcyk7CiAK
ZGlmZiAtLWdpdCBhL2RyaXZlcnMvbXRkL25hbmQvc3BpL2NvcmUuYyBiL2RyaXZlcnMvbXRkL25h
bmQvc3BpL2NvcmUuYwppbmRleCAyMjc1NjgzMmVhY2YuLjc1YTAxMjc3MGY2MyAxMDA2NDQKLS0t
IGEvZHJpdmVycy9tdGQvbmFuZC9zcGkvY29yZS5jCisrKyBiL2RyaXZlcnMvbXRkL25hbmQvc3Bp
L2NvcmUuYwpAQCAtMjEwNCwxNCArMjEwNCwxNCBAQCBzdGF0aWMgaW50IHNwaW5hbmRfcmVtb3Zl
KHN0cnVjdCBzcGlfbWVtICptZW0pCiAKIHN0YXRpYyBjb25zdCBzdHJ1Y3Qgc3BpX2RldmljZV9p
ZCBzcGluYW5kX2lkc1tdID0gewogCXsgLm5hbWUgPSAic3BpLW5hbmQiIH0sCi0JeyAvKiBzZW50
aW5lbCAqLyB9LAorCXsgfQogfTsKIE1PRFVMRV9ERVZJQ0VfVEFCTEUoc3BpLCBzcGluYW5kX2lk
cyk7CiAKICNpZmRlZiBDT05GSUdfT0YKIHN0YXRpYyBjb25zdCBzdHJ1Y3Qgb2ZfZGV2aWNlX2lk
IHNwaW5hbmRfb2ZfaWRzW10gPSB7CiAJeyAuY29tcGF0aWJsZSA9ICJzcGktbmFuZCIgfSwKLQl7
IC8qIHNlbnRpbmVsICovIH0sCisJeyB9CiB9OwogTU9EVUxFX0RFVklDRV9UQUJMRShvZiwgc3Bp
bmFuZF9vZl9pZHMpOwogI2VuZGlmCgotLSAKMi41My4wCgoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1h
aWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xp
bnV4LW10ZC8K
