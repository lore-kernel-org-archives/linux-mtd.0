Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3353760A261D
	for <linux-mtd@archiver.kernel.org>; Tue,  1 Dec 2026 16:19:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HLXayqlf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=lpripU0B;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=QaK4W7m3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RA3a+45sWZgjH6XG9Hb5vM4L+s11X+TeBFYyR0rB4wo=; b=HLXayqlfyK4JrTMc6RUb3R1+iE
	3yOaQzJFS0uMrYC7LP3wdKlVZK42Nn3l4zW7hIReAqo0LrluD6Mi4ZBUb9k6ZiFWjmUfP7tdQFYm0
	NUSdZzDncN4aH9AazhpZejobzkDiNpc+xwN3IMkEHB4saLkTX5DNyNmFMKWfIZkSc/e2FrKcBWqaX
	S79qq8jHQ0yeYnp/SzXGROBeQBrKxnWB35BsX9WuWybaOvbs32yIkHfvE9TfjB3YfrhQYHv+JVsCz
	A4jes8RC46qRYh73xtCTGcYCJ5Xe2AAvffwtvacMmXqwedKTl4bFdnt10NOGT0yuzCDeyJyKb+JUI
	MSlbMA9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYQZw-00000008gyx-1x2b;
	Tue, 01 Dec 2026 16:19:40 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYQZk-00000008gfM-3CJ5
	for linux-mtd@bombadil.infradead.org;
	Tue, 01 Dec 2026 16:19:29 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=us+uNRDL5wCdOcy9/6FCTZLX9sQIF8tvWGlp7dkMHtI=; b=lpripU0BDHEG43W2DJRASTcysz
	Spgvop2Tpb6GjgQazx5cIUTOIMJUqo7d7eOWmycqcPfvot74PhLvWwbPRdf7+avGrFHtRxshtfF/F
	cMNUrLgILZNN1MesaOfPGyV98DvxE+ZHVOfV/Q6C12VqvV9gHSR8Jy+WbJOHVWLEqg2msS/KDt+rV
	aU2z3w1KRyln9nptvXzMYqgh+8WMtlJFmUjQJAyTHh2wLJn3LCHjMRnPEm0qoFbZeAbQdlMS9buNQ
	lQ0Yir8FzSVMl3sUgYvDaXyxH2L0qIpL1BidvPaJl/VHtxwtHw38Q3LqNgfsrtQGSNHuIzk0XbAck
	9kJ0xivw==;
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYQZf-0000000BETz-1ONF
	for linux-mtd@lists.infradead.org;
	Tue, 01 Dec 2026 16:19:26 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so58761905e9.2
        for <linux-mtd@lists.infradead.org>; Tue, 01 Dec 2026 08:19:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thegoodpenguin-co-uk.20260707.gappssmtp.com; s=20260707; t=1796141961; x=1796746761; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=us+uNRDL5wCdOcy9/6FCTZLX9sQIF8tvWGlp7dkMHtI=;
        b=QaK4W7m3W2diWQe5nPCAiRfd+j9KV+GZb0O2DD0w59B5tEA3n99RLeMAiaGurAphai
         VdYbWKyfi++rPkX2q38dfekPSun0q/kmEUZFI4zI4hGLDKLSIHmBkdMoJykgIHiCUrJ5
         f2+CQ7NPe57lpwmYymezIkC50o4AiOj3dReOon7gACnG1j89UVGN2UhAfBBB3iEyEuRj
         i5uiWhZGt5sCkjntNoTM94niDpDDlGi4NriTWJ/1MUks4sDDJoIlbR+ObkKLvSyczFTm
         8FxdQgA2EefnGslpLS8g1sKqNIvlFKdIsjRtL3ethi0aujDelAjLz5Vo1ISxaPzt7kx4
         RL7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141961; x=1796746761;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=us+uNRDL5wCdOcy9/6FCTZLX9sQIF8tvWGlp7dkMHtI=;
        b=iEgh7PXgv5GWrFM36dCbhRZv4nvCkVBn7XbPFdASJZpG4nWNvBZxeMUZtxQatlylbY
         NeqaqqDTcNRbPrqia2faK2C8tTejKwmPbY7hKl2eUhsU6HOhfUFinZ3/pX40g3b5Bqga
         HgH/QVspdWi/hRcaCDXIEQ7NHxmZA5S6MlzJ/8DNhjEFpvgfL6XpLqF1wZuQyInheMNz
         HxJb2tyYZzaU75vv5iMIhZnq4o3MjVjVPkMRJE0AsaZLArififutmXmamfDIisSw6gOB
         tf22jqRiqzJD9amntj79Hr9cINJy8Y6OZfzuebpzB3L64Y+d2/eX0oTgqKQgfGPJsW6p
         HFfQ==
X-Gm-Message-State: APuU4Z/rOnW4dH9nLBmufOJsjsKWnlJkVqjI82cw9gExGfLQtIm6V1mQ
	u9UJCB3SGS/9RY6L1HtTL1yyczaax7iSvDRHXQNhWqDngC5nQywHkJvbf0Damw1DXs0=
X-Gm-Gg: AZFdTZeAKuy79XG65H2pyhvACQu9isJ1y2anwHiWFpCnCXyccXXPSZbusakVqJtJNDm
	Lv/dyel4cAxhEAc1lidUN6a42rxZPHKWxHG+rth+JutKo/qIdv77t+gSUS3QE/ovnSqruOQqAKB
	3RsNME5W1xN1ZgK7u/dhLiXhYfBrbDHZDI0+X1gPkBnzB/3BYU6hrfzV7hmytgr7XumTag1BwFZ
	tnf9hpCZTy8UouWokRnFfSZSz8hAS2d1GsnSDkEjrYtGWi7lBbtE8UKS++KBG5HhSXSpjWJWYSv
	Yo3Cr9mFWlzjyDq3nxssoQ2MecYp+QGnFKLS4einSyqZvH1iIzs9rt/1wJIit3P/emQlktswIuZ
	8w05NwiSHjq3gl2TiZWF5EUQv+xVt7sItWVMR7OL3FhL+mb66DWb1nGyAn178yZ59kl0VoZK+Ss
	5PelS8wi5Q7gF2Tm8Z9F0VtyEv9QIDY1ggFXFQinFdbANbq22T674n6Xz9Pt5Wi7KYFIsJ/aGli
	TQRnI0qmpOToXdzjOAmSe7te5bTxfyCvH1Oo9jj7vuyN91pIkDdF981r8Tpj01Kz/cD18e4T8GR
	yfgtH5MK45K4vD/VkOO5hX/CX+f9jkGtv7hb70c0gRz5P4AvMOjgEoOzY7Lj2D5cj6EhszwyYaJ
	CjeOS
X-Received: by 2002:a05:600c:a55:b0:4a1:992f:d0e7 with SMTP id 5b1f17b1804b1-4bb889234a7mr717195955e9.16.1796141961157;
        Tue, 01 Dec 2026 08:19:21 -0800 (PST)
Received: from [10.42.0.1] ([2a00:23c7:1d1a:9c01:30e5:6d0:8d5d:1fe7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a15absm945231845e9.9.2026.12.01.08.19.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:19:20 -0800 (PST)
From: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Date: Tue, 01 Dec 2026 16:18:53 +0000
Subject: [PATCH v2 07/10] mtd: hyperbus: Unify list terminator for
 *_device_id lists
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261201-acpi-mtd-v2-7-e3323514e85b@thegoodpenguin.co.uk>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796141937; l=1460;
 i=pzalewski@thegoodpenguin.co.uk; s=20260430; h=from:subject:message-id;
 bh=m4A052apEymxSis13clmDn7Jj1hGXrqMi4JHQouIyd8=;
 b=8tUlL5Al2zzbY57ip2S6ezF8mA+cPqYjRqIGlLS6JHpoaQsr5nvToaJMZMzMFEkguDU2FjN5x
 8V64vsqrRUQDZlvaznGfrfQK97Jfu7SeEi9IQIs27TgGB3t/T513NEs
X-Developer-Key: i=pzalewski@thegoodpenguin.co.uk; a=ed25519;
 pk=vHq4n9IonORH2GTzLv8r6CWAFHzgfBuNkQPXA8NSly0=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_161925_336191_94DF4455 
X-CRM114-Status: GOOD (  18.53  )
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
IGRyaXZlcnMvbXRkL2h5cGVyYnVzL2hibWMtYW02NTQuYyB8IDIgKy0KIGRyaXZlcnMvbXRkL2h5
cGVyYnVzL3JwYy1pZi5jICAgICB8IDIgKy0KIDIgZmlsZXMgY2hhbmdlZCwgMiBpbnNlcnRpb25z
KCspLCAyIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2RyaXZlcnMvbXRkL2h5cGVyYnVzL2hi
bWMtYW02NTQuYyBiL2RyaXZlcnMvbXRkL2h5cGVyYnVzL2hibWMtYW02NTQuYwppbmRleCBhY2Jj
YzNiNTVkODYuLmJhYzI0ZDljYTAyYiAxMDA2NDQKLS0tIGEvZHJpdmVycy9tdGQvaHlwZXJidXMv
aGJtYy1hbTY1NC5jCisrKyBiL2RyaXZlcnMvbXRkL2h5cGVyYnVzL2hibWMtYW02NTQuYwpAQCAt
MjU1LDcgKzI1NSw3IEBAIHN0YXRpYyBjb25zdCBzdHJ1Y3Qgb2ZfZGV2aWNlX2lkIGFtNjU0X2hi
bWNfZHRfaWRzW10gPSB7CiAJewogCQkuY29tcGF0aWJsZSA9ICJ0aSxhbTY1NC1oYm1jIiwKIAl9
LAotCXsgLyogZW5kIG9mIHRhYmxlICovIH0KKwl7IH0KIH07CiAKIE1PRFVMRV9ERVZJQ0VfVEFC
TEUob2YsIGFtNjU0X2hibWNfZHRfaWRzKTsKZGlmZiAtLWdpdCBhL2RyaXZlcnMvbXRkL2h5cGVy
YnVzL3JwYy1pZi5jIGIvZHJpdmVycy9tdGQvaHlwZXJidXMvcnBjLWlmLmMKaW5kZXggOWVhY2M5
ZWM3MzgyLi5hMDkxN2Y0MDdkN2EgMTAwNjQ0Ci0tLSBhL2RyaXZlcnMvbXRkL2h5cGVyYnVzL3Jw
Yy1pZi5jCisrKyBiL2RyaXZlcnMvbXRkL2h5cGVyYnVzL3JwYy1pZi5jCkBAIC0xNjUsNyArMTY1
LDcgQEAgc3RhdGljIHZvaWQgcnBjaWZfaGJfcmVtb3ZlKHN0cnVjdCBwbGF0Zm9ybV9kZXZpY2Ug
KnBkZXYpCiAKIHN0YXRpYyBjb25zdCBzdHJ1Y3QgcGxhdGZvcm1fZGV2aWNlX2lkIHJwY19pZl9o
eXBlcmZsYXNoX2lkX3RhYmxlW10gPSB7CiAJeyAubmFtZSA9ICJycGMtaWYtaHlwZXJmbGFzaCIg
fSwKLQl7IC8qIHNlbnRpbmVsICovIH0KKwl7IH0KIH07CiBNT0RVTEVfREVWSUNFX1RBQkxFKHBs
YXRmb3JtLCBycGNfaWZfaHlwZXJmbGFzaF9pZF90YWJsZSk7CiAKCi0tIAoyLjUzLjAKCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KTGludXgg
TVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21h
aWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
