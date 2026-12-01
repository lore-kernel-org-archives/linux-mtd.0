Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38B2D606A6BA
	for <linux-mtd@archiver.kernel.org>; Tue,  1 Dec 2026 16:19:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K4nji+t7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=svZpFjos;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=o0bgtxcT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OInjRW/fuw1ktKONpWZ5jiprFoelvR9bhsfwa97H6AM=; b=K4nji+t70V+V73Ug1S6nebpBgM
	yiWNcsAuyZrpf7E7nC/QT7HLvg/Vep2W+deN7TLIHnkawsr8P+Vp97NUU4gEOmP41uKN9eNhwRaK1
	i7Q24D+ZmMV7nXJr2oTlnewKg21WmuissFcPwKtdNNPvUISijFTLblgkGO9tb/+T3rsQDoFHe7mHu
	dv9+3AVohA8mii0FBk21Al00D7hfQWazoBr5ExGClGZHLqxcPnsH0s6tEg3O+miQPbNVzpIHWKJxq
	uXqIo/4MjncxQtmh2NxTRxucBV1W4brBD0icw0glYr7Xmr57HccS6FrWo1oKO3c8AZpFmLjQi2V2p
	uwKctHOw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYQaC-00000008hJK-2BQ4;
	Tue, 01 Dec 2026 16:19:56 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYQZt-00000008gqz-2wBW
	for linux-mtd@bombadil.infradead.org;
	Tue, 01 Dec 2026 16:19:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Cc:To:In-Reply-To:References:Message-Id
	:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=/T0MJiueAQ0UWBzkdde8JSuQhhtg04RKlcDrGqfxOrA=; b=svZpFjosdqOgPDBdwHo5/h8hIX
	S/IkphQBZ2CaFAPEVMr4I0TsNTPpFX+e2XH/TAVXU1B1/K/Y60a+EDp8+yom8Rh5/iGA1JjpZUVO+
	sXgdPQR97ZDgwsG0Zom0WtZRyDQwI14OWSTchW+nb/HHTXTnHEqAy/zDtvDTeGgcKmWc43qyfMrPZ
	d9ov0MckJVqvGTcgXsv1hhhD5i7mltkANf+OSR4OXxPK/D7V7Qp2D97N+RMP/i8ZX+SNkLcY2XzTM
	8gEi51mNfcCN4Aa5WhOL+d5CKIdXsWcKlC/VX5WXISNZ9nUFr11m8qOM2rHtzUBOu/xm0NeNjAXQD
	KAjQRo0w==;
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYQZn-00000008ymn-1xId
	for linux-mtd@lists.infradead.org;
	Tue, 01 Dec 2026 16:19:35 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so107986615e9.2
        for <linux-mtd@lists.infradead.org>; Tue, 01 Dec 2026 08:19:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thegoodpenguin-co-uk.20260707.gappssmtp.com; s=20260707; t=1796141970; x=1796746770; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/T0MJiueAQ0UWBzkdde8JSuQhhtg04RKlcDrGqfxOrA=;
        b=o0bgtxcTn0d6UWdOjxcOPXxn4fxJXzpjED257CG+GfB0QFARcQohWZqFwPPUAnWA2H
         jvuSwhLEQG/vzd1jUxtZ0fnj12eZjVcIue7/inI+bWFP3aAZngj149V5YYTcmZIWrwh6
         JTG1SQfjZtIOkpH5NB7ThaElRlqP3rSSUpqvr+TKmElFhr+nZVzMManSWj7xuAtStBZa
         p8LuEnYXk0mDHr4D16PQ6x2kdwrMdlD3EiWw6EY5ZIFELl8o8skChIu9Q4SHiqzNXlGz
         s0z8wIva0+8eIz275HEjrsv1tLbCbI8rNtlwWhQ8DBdiY7q2pNDH7Y5Oyq1Ejz7WmYPY
         WbzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141970; x=1796746770;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/T0MJiueAQ0UWBzkdde8JSuQhhtg04RKlcDrGqfxOrA=;
        b=Y2FHN1kO+jWYw45Smi5LoR4+HxNai0ubYWnhzbGOqg9xd7oFnwBol/QmuyggXP0mTW
         F8d7uyCiclq3l33/UeSS3FKK27+0PDKJ2dHk/iJCnYhAgWwbfSm2m8VGoCnqVbyI1jS5
         VNzLvBRvfJCzX8EvV5yRz33aeh8ADCB8gg8FuneQlHmWSa7M4U0zy/u3woqXG0nbTDmv
         nkPfz+LnQPJ0u3afz8uxGhDaqWKjiVl+saPxg9XNd1pVtv7cbIY18VVgD7G2nxqgmULy
         2iLHpZVVnlZsMHg/4zwD/dxLI1jAuDsy1Jy4SUl6hYMRoJ93ZztvE+TBlpy0GSvLzatt
         1rgQ==
X-Gm-Message-State: APuU4Z9yBjcMDIxdCnRCVsGbp2RzN3vVK1VNQZOnbb0FFUXGG/ufylL/
	kBBbK7z6Vkcu3Bk/I8wO6B2eVlwShsGJAkdFlu1jg6BFjbV3ClupvJ/IJGq27rtrN1E=
X-Gm-Gg: AZFdTZdvWWmLyKRKuAtm/mWWVpHPIPmEiovPrkbMs8+BSwmQw8WNbKAIpMDDqCm3e6v
	FIyKks1fCekfNDV6lZUDOPrJ94LAY+OHaQq/QwnNLN8RNQXXTzvf4WEmqiPiOOQFQPZ5q4EVeZI
	kthe72idBx1xor4t7vGDJNDykepprGv6NSIc1Yi02XCoalUTRQDABE+tN3W+/BurRXdEYdNv4zO
	LLg4qyMbufLYQAtWHwiuSLOxa7yec6Srqf4tMm0rMW6YWICgyevxMBtnBsUqZi2JRKTGLhMQ5rP
	cgNaeozzC5rD08fo2aa76P4rJI0/kVpZ3Q0bhJgqC3MSuyXCkzWUSKz/dGcO5eBQOkINSke8wPl
	e5qbO6AIAOYsCcEbxRM68RfFEech6FeFvdi3nIER/ntGLNCFBz/SbTWKr+Ph4rKCxkDWqRrkdul
	Fjqqq7wG5BkIAnikOFgS/u9/tjFT7BWR8UblHUPxXAlM52PQASGj7uLSK/PpbcvTpU/uCRFU8dm
	8FrigzzFEAjfb/JCnJ5qImkVgiDaVW+6009hBh3hwEcMbMkTV1TU9OHe05P4busmC/YhKPd/TKG
	9unpZTEvtMr/jLEtBpEho71w2ycaU1WRHGwl7pgOMSB8KLTEbsbLkRjtuaze+vyqJ0JkAG+hsyD
	wDJ2H
X-Received: by 2002:a05:600c:34c9:b0:4a3:5d64:df91 with SMTP id 5b1f17b1804b1-4bb88810d28mr823239685e9.18.1796141969663;
        Tue, 01 Dec 2026 08:19:29 -0800 (PST)
Received: from [10.42.0.1] ([2a00:23c7:1d1a:9c01:30e5:6d0:8d5d:1fe7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a15absm945231845e9.9.2026.12.01.08.19.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:19:29 -0800 (PST)
From: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Date: Tue, 01 Dec 2026 16:18:56 +0000
Subject: [PATCH v2 10/10] mtd: parsers: Unify list terminator for
 of_device_id lists
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261201-acpi-mtd-v2-10-e3323514e85b@thegoodpenguin.co.uk>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796141937; l=5834;
 i=pzalewski@thegoodpenguin.co.uk; s=20260430; h=from:subject:message-id;
 bh=n0V8FBFYc5sKRbF0OnKETX2XFrkFf+3q2kgMi+Qkznc=;
 b=gjf9m1s/t12cxail5VKgTOQpjQU+KocyWkLijXhvvfEEtmhwsnfIt1365r/+k1mevzG66zsAD
 YtR8KMmc2PoCDw300m+f033Riy+eKndWD3L3K4guvflvImOqwj3Ys6f
X-Developer-Key: i=pzalewski@thegoodpenguin.co.uk; a=ed25519;
 pk=vHq4n9IonORH2GTzLv8r6CWAFHzgfBuNkQPXA8NSly0=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_161931_919573_0F8AB82A 
X-CRM114-Status: GOOD (  14.81  )
X-Spam-Score: -1.9 (-)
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
IGRyaXZlcnMvbXRkL3BhcnNlcnMvYWZzLmMgICAgICAgICAgICAgICB8IDIgKy0KIGRyaXZlcnMv
bXRkL3BhcnNlcnMvYmNtNDd4eHBhcnQuYyAgICAgICB8IDIgKy0KIGRyaXZlcnMvbXRkL3BhcnNl
cnMvYmNtNjN4eHBhcnQuYyAgICAgICB8IDIgKy0KIGRyaXZlcnMvbXRkL3BhcnNlcnMvYnJjbV91
LWJvb3QuYyAgICAgICB8IDIgKy0KIGRyaXZlcnMvbXRkL3BhcnNlcnMvcGFyc2VyX2ltYWdldGFn
LmMgICB8IDIgKy0KIGRyaXZlcnMvbXRkL3BhcnNlcnMvcGFyc2VyX3RyeC5jICAgICAgICB8IDIg
Ky0KIGRyaXZlcnMvbXRkL3BhcnNlcnMvcWNvbXNtZW1wYXJ0LmMgICAgICB8IDIgKy0KIGRyaXZl
cnMvbXRkL3BhcnNlcnMvcmVkYm9vdC5jICAgICAgICAgICB8IDIgKy0KIGRyaXZlcnMvbXRkL3Bh
cnNlcnMvc2NwYXJ0LmMgICAgICAgICAgICB8IDIgKy0KIGRyaXZlcnMvbXRkL3BhcnNlcnMvdHBs
aW5rX3NhZmVsb2FkZXIuYyB8IDIgKy0KIDEwIGZpbGVzIGNoYW5nZWQsIDEwIGluc2VydGlvbnMo
KyksIDEwIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2RyaXZlcnMvbXRkL3BhcnNlcnMvYWZz
LmMgYi9kcml2ZXJzL210ZC9wYXJzZXJzL2Fmcy5jCmluZGV4IDdhYjNkNTBmNTY1ZS4uZWI2YWJm
NTMzMGNhIDEwMDY0NAotLS0gYS9kcml2ZXJzL210ZC9wYXJzZXJzL2Fmcy5jCisrKyBiL2RyaXZl
cnMvbXRkL3BhcnNlcnMvYWZzLmMKQEAgLTM4Niw3ICszODYsNyBAQCBzdGF0aWMgaW50IHBhcnNl
X2Fmc19wYXJ0aXRpb25zKHN0cnVjdCBtdGRfaW5mbyAqbXRkLAogCiBzdGF0aWMgY29uc3Qgc3Ry
dWN0IG9mX2RldmljZV9pZCBtdGRfcGFyc2VyX2Fmc19vZl9tYXRjaF90YWJsZVtdID0gewogCXsg
LmNvbXBhdGlibGUgPSAiYXJtLGFybS1maXJtd2FyZS1zdWl0ZSIgfSwKLQl7fSwKKwl7IH0KIH07
CiBNT0RVTEVfREVWSUNFX1RBQkxFKG9mLCBtdGRfcGFyc2VyX2Fmc19vZl9tYXRjaF90YWJsZSk7
CiAKZGlmZiAtLWdpdCBhL2RyaXZlcnMvbXRkL3BhcnNlcnMvYmNtNDd4eHBhcnQuYyBiL2RyaXZl
cnMvbXRkL3BhcnNlcnMvYmNtNDd4eHBhcnQuYwppbmRleCBhNDEyYzBlN2JkNGUuLmVlN2M4MTg5
NGI5YyAxMDA2NDQKLS0tIGEvZHJpdmVycy9tdGQvcGFyc2Vycy9iY200N3h4cGFydC5jCisrKyBi
L2RyaXZlcnMvbXRkL3BhcnNlcnMvYmNtNDd4eHBhcnQuYwpAQCAtMzAxLDcgKzMwMSw3IEBAIHN0
YXRpYyBpbnQgYmNtNDd4eHBhcnRfcGFyc2Uoc3RydWN0IG10ZF9pbmZvICptYXN0ZXIsCiAKIHN0
YXRpYyBjb25zdCBzdHJ1Y3Qgb2ZfZGV2aWNlX2lkIGJjbTQ3eHhwYXJ0X29mX21hdGNoX3RhYmxl
W10gPSB7CiAJeyAuY29tcGF0aWJsZSA9ICJicmNtLGJjbTk0N3h4LWNmZS1wYXJ0aXRpb25zIiB9
LAotCXt9LAorCXsgfQogfTsKIE1PRFVMRV9ERVZJQ0VfVEFCTEUob2YsIGJjbTQ3eHhwYXJ0X29m
X21hdGNoX3RhYmxlKTsKIApkaWZmIC0tZ2l0IGEvZHJpdmVycy9tdGQvcGFyc2Vycy9iY202M3h4
cGFydC5jIGIvZHJpdmVycy9tdGQvcGFyc2Vycy9iY202M3h4cGFydC5jCmluZGV4IDZlN2IxYWU4
ZjU4Zi4uNzhmYmU4YTY4MWNiIDEwMDY0NAotLS0gYS9kcml2ZXJzL210ZC9wYXJzZXJzL2JjbTYz
eHhwYXJ0LmMKKysrIGIvZHJpdmVycy9tdGQvcGFyc2Vycy9iY202M3h4cGFydC5jCkBAIC0xNTMs
NyArMTUzLDcgQEAgc3RhdGljIGludCBiY202M3h4X3BhcnNlX2NmZV9wYXJ0aXRpb25zKHN0cnVj
dCBtdGRfaW5mbyAqbWFzdGVyLAogCiBzdGF0aWMgY29uc3Qgc3RydWN0IG9mX2RldmljZV9pZCBw
YXJzZV9iY202M3h4X2NmZV9tYXRjaF90YWJsZVtdID0gewogCXsgLmNvbXBhdGlibGUgPSAiYnJj
bSxiY205NjN4eC1jZmUtbm9yLXBhcnRpdGlvbnMiIH0sCi0Je30sCisJeyB9CiB9OwogTU9EVUxF
X0RFVklDRV9UQUJMRShvZiwgcGFyc2VfYmNtNjN4eF9jZmVfbWF0Y2hfdGFibGUpOwogCmRpZmYg
LS1naXQgYS9kcml2ZXJzL210ZC9wYXJzZXJzL2JyY21fdS1ib290LmMgYi9kcml2ZXJzL210ZC9w
YXJzZXJzL2JyY21fdS1ib290LmMKaW5kZXggY2Q3OGU0MzJmMWRlLi5kNDhkOGVkNzNjYTAgMTAw
NjQ0Ci0tLSBhL2RyaXZlcnMvbXRkL3BhcnNlcnMvYnJjbV91LWJvb3QuYworKysgYi9kcml2ZXJz
L210ZC9wYXJzZXJzL2JyY21fdS1ib290LmMKQEAgLTcwLDcgKzcwLDcgQEAgc3RhdGljIGludCBi
cmNtX3VfYm9vdF9wYXJzZShzdHJ1Y3QgbXRkX2luZm8gKm10ZCwKIAogc3RhdGljIGNvbnN0IHN0
cnVjdCBvZl9kZXZpY2VfaWQgYnJjbV91X2Jvb3Rfb2ZfbWF0Y2hfdGFibGVbXSA9IHsKIAl7IC5j
b21wYXRpYmxlID0gImJyY20sdS1ib290IiB9LAotCXt9LAorCXsgfQogfTsKIE1PRFVMRV9ERVZJ
Q0VfVEFCTEUob2YsIGJyY21fdV9ib290X29mX21hdGNoX3RhYmxlKTsKIApkaWZmIC0tZ2l0IGEv
ZHJpdmVycy9tdGQvcGFyc2Vycy9wYXJzZXJfaW1hZ2V0YWcuYyBiL2RyaXZlcnMvbXRkL3BhcnNl
cnMvcGFyc2VyX2ltYWdldGFnLmMKaW5kZXggZmFiMDk0OWFhYmJhLi42ODZlZjg4ZTMwOTkgMTAw
NjQ0Ci0tLSBhL2RyaXZlcnMvbXRkL3BhcnNlcnMvcGFyc2VyX2ltYWdldGFnLmMKKysrIGIvZHJp
dmVycy9tdGQvcGFyc2Vycy9wYXJzZXJfaW1hZ2V0YWcuYwpAQCAtMjAyLDcgKzIwMiw3IEBAIHN0
YXRpYyBpbnQgYmNtOTYzeHhfcGFyc2VfaW1hZ2V0YWdfcGFydGl0aW9ucyhzdHJ1Y3QgbXRkX2lu
Zm8gKm1hc3RlciwKIAogc3RhdGljIGNvbnN0IHN0cnVjdCBvZl9kZXZpY2VfaWQgcGFyc2VfYmNt
OTYzeHhfaW1hZ2V0YWdfbWF0Y2hfdGFibGVbXSA9IHsKIAl7IC5jb21wYXRpYmxlID0gImJyY20s
YmNtOTYzeHgtaW1hZ2V0YWciIH0sCi0Je30sCisJeyB9CiB9OwogTU9EVUxFX0RFVklDRV9UQUJM
RShvZiwgcGFyc2VfYmNtOTYzeHhfaW1hZ2V0YWdfbWF0Y2hfdGFibGUpOwogCmRpZmYgLS1naXQg
YS9kcml2ZXJzL210ZC9wYXJzZXJzL3BhcnNlcl90cnguYyBiL2RyaXZlcnMvbXRkL3BhcnNlcnMv
cGFyc2VyX3RyeC5jCmluZGV4IGNmM2JjOTczNTIzOC4uZGIxMTI5OTE5MDg0IDEwMDY0NAotLS0g
YS9kcml2ZXJzL210ZC9wYXJzZXJzL3BhcnNlcl90cnguYworKysgYi9kcml2ZXJzL210ZC9wYXJz
ZXJzL3BhcnNlcl90cnguYwpAQCAtMTIwLDcgKzEyMCw3IEBAIHN0YXRpYyBpbnQgcGFyc2VyX3Ry
eF9wYXJzZShzdHJ1Y3QgbXRkX2luZm8gKm10ZCwKIAogc3RhdGljIGNvbnN0IHN0cnVjdCBvZl9k
ZXZpY2VfaWQgbXRkX3BhcnNlcl90cnhfb2ZfbWF0Y2hfdGFibGVbXSA9IHsKIAl7IC5jb21wYXRp
YmxlID0gImJyY20sdHJ4IiB9LAotCXt9LAorCXsgfQogfTsKIE1PRFVMRV9ERVZJQ0VfVEFCTEUo
b2YsIG10ZF9wYXJzZXJfdHJ4X29mX21hdGNoX3RhYmxlKTsKIApkaWZmIC0tZ2l0IGEvZHJpdmVy
cy9tdGQvcGFyc2Vycy9xY29tc21lbXBhcnQuYyBiL2RyaXZlcnMvbXRkL3BhcnNlcnMvcWNvbXNt
ZW1wYXJ0LmMKaW5kZXggMTU5MWFlYTQ4YjI4Li5kNDY1NTUxMzg5NzggMTAwNjQ0Ci0tLSBhL2Ry
aXZlcnMvbXRkL3BhcnNlcnMvcWNvbXNtZW1wYXJ0LmMKKysrIGIvZHJpdmVycy9tdGQvcGFyc2Vy
cy9xY29tc21lbXBhcnQuYwpAQCAtMTgwLDcgKzE4MCw3IEBAIHN0YXRpYyB2b2lkIHBhcnNlX3Fj
b21zbWVtX2NsZWFudXAoY29uc3Qgc3RydWN0IG10ZF9wYXJ0aXRpb24gKnBwYXJ0cywKIAogc3Rh
dGljIGNvbnN0IHN0cnVjdCBvZl9kZXZpY2VfaWQgcWNvbXNtZW1fb2ZfbWF0Y2hfdGFibGVbXSA9
IHsKIAl7IC5jb21wYXRpYmxlID0gInFjb20sc21lbS1wYXJ0IiB9LAotCXt9LAorCXsgfQogfTsK
IE1PRFVMRV9ERVZJQ0VfVEFCTEUob2YsIHFjb21zbWVtX29mX21hdGNoX3RhYmxlKTsKIApkaWZm
IC0tZ2l0IGEvZHJpdmVycy9tdGQvcGFyc2Vycy9yZWRib290LmMgYi9kcml2ZXJzL210ZC9wYXJz
ZXJzL3JlZGJvb3QuYwppbmRleCAxMjBiMmVhYjIxZmMuLmY4ZDQyMWE4ODc0OCAxMDA2NDQKLS0t
IGEvZHJpdmVycy9tdGQvcGFyc2Vycy9yZWRib290LmMKKysrIGIvZHJpdmVycy9tdGQvcGFyc2Vy
cy9yZWRib290LmMKQEAgLTMxMiw3ICszMTIsNyBAQCBzdGF0aWMgaW50IHBhcnNlX3JlZGJvb3Rf
cGFydGl0aW9ucyhzdHJ1Y3QgbXRkX2luZm8gKm1hc3RlciwKIAogc3RhdGljIGNvbnN0IHN0cnVj
dCBvZl9kZXZpY2VfaWQgbXRkX3BhcnNlcl9yZWRib290X29mX21hdGNoX3RhYmxlW10gPSB7CiAJ
eyAuY29tcGF0aWJsZSA9ICJyZWRib290LWZpcyIgfSwKLQl7fSwKKwl7IH0KIH07CiBNT0RVTEVf
REVWSUNFX1RBQkxFKG9mLCBtdGRfcGFyc2VyX3JlZGJvb3Rfb2ZfbWF0Y2hfdGFibGUpOwogCmRp
ZmYgLS1naXQgYS9kcml2ZXJzL210ZC9wYXJzZXJzL3NjcGFydC5jIGIvZHJpdmVycy9tdGQvcGFy
c2Vycy9zY3BhcnQuYwppbmRleCBhZDZlOWQ1YzNkYWEuLmUwYmVkNWVmMDRkOCAxMDA2NDQKLS0t
IGEvZHJpdmVycy9tdGQvcGFyc2Vycy9zY3BhcnQuYworKysgYi9kcml2ZXJzL210ZC9wYXJzZXJz
L3NjcGFydC5jCkBAIC0yMjksNyArMjI5LDcgQEAgc3RhdGljIGludCBzY3BhcnRfcGFyc2Uoc3Ry
dWN0IG10ZF9pbmZvICptYXN0ZXIsCiAKIHN0YXRpYyBjb25zdCBzdHJ1Y3Qgb2ZfZGV2aWNlX2lk
IHNjcGFydF9wYXJzZXJfb2ZfbWF0Y2hfdGFibGVbXSA9IHsKIAl7IC5jb21wYXRpYmxlID0gInNl
cmNvbW0sc2MtcGFydGl0aW9ucyIgfSwKLQl7fSwKKwl7IH0KIH07CiBNT0RVTEVfREVWSUNFX1RB
QkxFKG9mLCBzY3BhcnRfcGFyc2VyX29mX21hdGNoX3RhYmxlKTsKIApkaWZmIC0tZ2l0IGEvZHJp
dmVycy9tdGQvcGFyc2Vycy90cGxpbmtfc2FmZWxvYWRlci5jIGIvZHJpdmVycy9tdGQvcGFyc2Vy
cy90cGxpbmtfc2FmZWxvYWRlci5jCmluZGV4IGI3NzBmNDFlZjg3NC4uZTliMjVlMjM2ZWI5IDEw
MDY0NAotLS0gYS9kcml2ZXJzL210ZC9wYXJzZXJzL3RwbGlua19zYWZlbG9hZGVyLmMKKysrIGIv
ZHJpdmVycy9tdGQvcGFyc2Vycy90cGxpbmtfc2FmZWxvYWRlci5jCkBAIC0xMzgsNyArMTM4LDcg
QEAgc3RhdGljIHZvaWQgbXRkX3BhcnNlcl90cGxpbmtfc2FmZWxvYWRlcl9jbGVhbnVwKGNvbnN0
IHN0cnVjdCBtdGRfcGFydGl0aW9uICpwcGEKIAogc3RhdGljIGNvbnN0IHN0cnVjdCBvZl9kZXZp
Y2VfaWQgbXRkX3BhcnNlcl90cGxpbmtfc2FmZWxvYWRlcl9vZl9tYXRjaF90YWJsZVtdID0gewog
CXsgLmNvbXBhdGlibGUgPSAidHBsaW5rLHNhZmVsb2FkZXItcGFydGl0aW9ucyIgfSwKLQl7fSwK
Kwl7IH0KIH07CiBNT0RVTEVfREVWSUNFX1RBQkxFKG9mLCBtdGRfcGFyc2VyX3RwbGlua19zYWZl
bG9hZGVyX29mX21hdGNoX3RhYmxlKTsKIAoKLS0gCjIuNTMuMAoKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lv
biBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5m
by9saW51eC1tdGQvCg==
