Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15ED1606B974
	for <linux-mtd@archiver.kernel.org>; Tue,  1 Dec 2026 16:19:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Tg/3WygV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=IMwSAQBb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vlkcVvHowW3nJCc+lDqEOg9K0k0wJT66uDk5VpFWsM4=; b=Tg/3WygVzw0KzjO0P73Pv3FwJb
	lv/t2jQLaJQQeryJj7n8I9yZpWN1secw7e9T6wR3ZO/XGG+whqEadiXXfCWuro7wWWABlTwbWrw19
	Lxs0OdVAiLEyTUQRFyz9Pa8xTX1JliyC/6iGYh1Xm7mfgRQUSKhJPj0COiVC5ItxfbgMEyDrTFI6j
	JC/rALfCKAW4aUm5XJTb9rpKVUY7KLS3HyreOIP/McucSKCywj7TNGVssyNrnAAOFsN4w5U/AoOlo
	yu2Tbu+j1wqn81KakNBwdK4+svbdUPLwaLjt00/ykm/v+a5nDNUc8SvHvofjbFuU9pjzV0MD4BKp2
	NzWCOJ6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYQZj-00000008gdj-2HL7;
	Tue, 01 Dec 2026 16:19:27 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYQZW-00000008gHl-1CBW
	for linux-mtd@lists.infradead.org;
	Tue, 01 Dec 2026 16:19:23 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so79910445e9.0
        for <linux-mtd@lists.infradead.org>; Tue, 01 Dec 2026 08:19:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thegoodpenguin-co-uk.20260707.gappssmtp.com; s=20260707; t=1796141952; x=1796746752; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v33g0jxM30jcc2UeLokiqfRdC+1QgY4RZ+WM71fNRO4=;
        b=IMwSAQBbFFnjRPZ02ojC9wPfWAhOw//ONR9mHIFxxul8EH2UBwdA6qnap6Q+AhIHAO
         ZDxfv/KTmbzNmF9W4RpHhfqQuWnlKxsMfkDQLD5sdyRlVidMuAmDbgsdcmPON+XAN3zP
         VHS42TPTd6VwVbIsaXrUjKOZVhBtMPYfYhOMZhVwFysTlf6i3WTJF68kvQCr/+Q7YsDf
         Nc6nvZwTY1PoCF2XibrD3g1fbQ5+T3W9K2tbD7lmYg3S61hrQfgXmKG6zngd/XgbKGjN
         uQKbBIHifTVLC0MUCJ0ccRz4yYxTKtNBWoHbuB2CRuWWkL40MOZLjK0kEMgSYbr/Y1rp
         ZY4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141952; x=1796746752;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v33g0jxM30jcc2UeLokiqfRdC+1QgY4RZ+WM71fNRO4=;
        b=GvDErxgRzIJH39FDU5pRNU6uwAIEDazHtsV6NJDDGan/AjranBfImO7iNrS3OJs0FG
         K+U9cLTB6NsXgnMbbxkxs8SqoTl0XNhaqRpHHq6sjOq9bm7ZRRwiwUVGIa6Np35hbdHr
         QyF7wgI8aYLgApKoiWvgXDBkfgaAIQPXFdWj9p1YWrIB3cEWk9UqQ+x4OcuUCvh9X2oQ
         P4eHAJy56wIV1ps7aCovnJJuKZgEUg4xNd2qZnC9RLgmPWwGQzBXi9xrWho26n3gx87s
         xcTu1p5fbJlISu8PC56H6BnlBGXZXZlD6y8LCIkwH8yHiTbi3wpouWjpu2NYGai3bDB1
         3g/w==
X-Gm-Message-State: APuU4Z9WUzqg0kXbyQ9MlfoqRSEHWwRgQyi/MDqKLolk+ucM0j96+bt/
	sWjDKEjT35KQCxEBajlzxD1q+rJdk40ieb9xm6SqPZDAbwBbELavdljr9xZWT1TZL6Q=
X-Gm-Gg: AZFdTZeaCk7YXLIdvueEhF2spD5+3gLrt8MPlauktJd3+WKvJA6vg3RuG7DZ6haqNww
	lVrvIeeoJUstBlOsJrunxoozLjB5lfvzsJd7RtHqH/etpgTSto/1yXHA7BTUBibSCMxwZg4c8qo
	7C4viLagoUfbaj6z/c+txPje78zCdoF26ff7LQYvLmw0XABntlVZeaIM0KfWYBm9dVOpRMjCLGt
	UhZDirB49MnMck76rsv7ORoEAN65/5r9HJeYq6t4qsXbghkil+feAWW1wxrX7IKTI30wYGdaabb
	dlu0ztDeJRkZxIFgfZaE7GlSp0jYLivaO+UE3emnI52wcpR2kn54nnfFZP0xqSeNwbEIGi7lW79
	VTeQmnw9w/kE7hSrhjI0Azswjhw64HKrlEkzbxaGSP1FXN6G4vAE9/BPMaOZSdi4hFF7A+q6daC
	cTaJDNqZrC5Nwlrl8Mz0LrANn0waOwxLV2bZoB/KGvvLsVEEXV1NDOSpy1std70omXH14LmnJtz
	m8J6zuNmm1+wIQeqGk12UDWh507dQ35om/UbJ8AxXDrrC4iSWIy3ndIhIAN2XQ0Voet8ovVhgAu
	uI0pUPGI2lnsM/0X6fDXLglnpt9gkebQcUnTxQWkya1JvB8HBJCzA1E6guUNGnnJmwZI9EKyY/x
	cd/bN
X-Received: by 2002:a05:600d:8449:b0:4bb:8e95:8ce1 with SMTP id 5b1f17b1804b1-4bb8e958ce4mr555004685e9.23.1796141952404;
        Tue, 01 Dec 2026 08:19:12 -0800 (PST)
Received: from [10.42.0.1] ([2a00:23c7:1d1a:9c01:30e5:6d0:8d5d:1fe7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a15absm945231845e9.9.2026.12.01.08.19.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:19:11 -0800 (PST)
From: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Date: Tue, 01 Dec 2026 16:18:50 +0000
Subject: [PATCH v2 04/10] mtd: spi-nor: Unify of_device_id list terminator
 and padding
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261201-acpi-mtd-v2-4-e3323514e85b@thegoodpenguin.co.uk>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796141937; l=1769;
 i=pzalewski@thegoodpenguin.co.uk; s=20260430; h=from:subject:message-id;
 bh=ss0+5uPSZizydN1ueNcDrzY/q+dV2ixRed4qdbzY+v0=;
 b=1a6b7MVJ8SZQdwJnvNhuYWAZdIjvxHD1Ctb5UGetytEvzPQXeyJxXCTmFaB19NFjh66mp1EI0
 KlyPuU/FMhxDgYgXiuNQ6jjA0jqrbmUlYssofNnLeQNFbENVq7eg5wL
X-Developer-Key: i=pzalewski@thegoodpenguin.co.uk; a=ed25519;
 pk=vHq4n9IonORH2GTzLv8r6CWAFHzgfBuNkQPXA8NSly0=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_081921_635183_AF220BE8 
X-CRM114-Status: GOOD (  16.39  )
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
Y29tbW9uIHN0eWxlIHdpdGggb3RoZXIgKl9kZXZpY2VfaWQgYXJyYXlzLgoKUGFkIGxpc3QgaXRl
bXMgdG8gaGF2ZSBhIHNpbmdsZSBzcGFjZSBiYXIgcHJlL3Bvc3QgaXRlbS4KClNpZ25lZC1vZmYt
Ynk6IFBhd2VsIFphbGV3c2tpIDxwemFsZXdza2lAdGhlZ29vZHBlbmd1aW4uY28udWs+CkFja2Vk
LWJ5OiBVd2UgS2xlaW5lLUvDtm5pZyA8dS5rbGVpbmUta29lbmlnQGJheWxpYnJlLmNvbT4KLS0t
CiBkcml2ZXJzL210ZC9zcGktbm9yL2NvbnRyb2xsZXJzL2hpc2ktc2ZjLmMgIHwgNCArKy0tCiBk
cml2ZXJzL210ZC9zcGktbm9yL2NvbnRyb2xsZXJzL254cC1zcGlmaS5jIHwgNCArKy0tCiAyIGZp
bGVzIGNoYW5nZWQsIDQgaW5zZXJ0aW9ucygrKSwgNCBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQg
YS9kcml2ZXJzL210ZC9zcGktbm9yL2NvbnRyb2xsZXJzL2hpc2ktc2ZjLmMgYi9kcml2ZXJzL210
ZC9zcGktbm9yL2NvbnRyb2xsZXJzL2hpc2ktc2ZjLmMKaW5kZXggNGY2NjMxOTUwYTViLi5hMmEx
YThmNDRiODYgMTAwNjQ0Ci0tLSBhL2RyaXZlcnMvbXRkL3NwaS1ub3IvY29udHJvbGxlcnMvaGlz
aS1zZmMuYworKysgYi9kcml2ZXJzL210ZC9zcGktbm9yL2NvbnRyb2xsZXJzL2hpc2ktc2ZjLmMK
QEAgLTQ3Myw4ICs0NzMsOCBAQCBzdGF0aWMgdm9pZCBoaXNpX3NwaV9ub3JfcmVtb3ZlKHN0cnVj
dCBwbGF0Zm9ybV9kZXZpY2UgKnBkZXYpCiB9CiAKIHN0YXRpYyBjb25zdCBzdHJ1Y3Qgb2ZfZGV2
aWNlX2lkIGhpc2lfc3BpX25vcl9kdF9pZHNbXSA9IHsKLQl7IC5jb21wYXRpYmxlID0gImhpc2ls
aWNvbixmbWMtc3BpLW5vciJ9LAotCXsgLyogc2VudGluZWwgKi8gfQorCXsgLmNvbXBhdGlibGUg
PSAiaGlzaWxpY29uLGZtYy1zcGktbm9yIiB9LAorCXsgfQogfTsKIE1PRFVMRV9ERVZJQ0VfVEFC
TEUob2YsIGhpc2lfc3BpX25vcl9kdF9pZHMpOwogCmRpZmYgLS1naXQgYS9kcml2ZXJzL210ZC9z
cGktbm9yL2NvbnRyb2xsZXJzL254cC1zcGlmaS5jIGIvZHJpdmVycy9tdGQvc3BpLW5vci9jb250
cm9sbGVycy9ueHAtc3BpZmkuYwppbmRleCAzMGZlMmQ0MTRmMDcuLmQ3ZWU0MDlhYWU5YiAxMDA2
NDQKLS0tIGEvZHJpdmVycy9tdGQvc3BpLW5vci9jb250cm9sbGVycy9ueHAtc3BpZmkuYworKysg
Yi9kcml2ZXJzL210ZC9zcGktbm9yL2NvbnRyb2xsZXJzL254cC1zcGlmaS5jCkBAIC00MzksOCAr
NDM5LDggQEAgc3RhdGljIHZvaWQgbnhwX3NwaWZpX3JlbW92ZShzdHJ1Y3QgcGxhdGZvcm1fZGV2
aWNlICpwZGV2KQogfQogCiBzdGF0aWMgY29uc3Qgc3RydWN0IG9mX2RldmljZV9pZCBueHBfc3Bp
ZmlfbWF0Y2hbXSA9IHsKLQl7LmNvbXBhdGlibGUgPSAibnhwLGxwYzE3NzMtc3BpZmkifSwKLQl7
IC8qIHNlbnRpbmVsICovIH0KKwl7IC5jb21wYXRpYmxlID0gIm54cCxscGMxNzczLXNwaWZpIiB9
LAorCXsgfQogfTsKIE1PRFVMRV9ERVZJQ0VfVEFCTEUob2YsIG54cF9zcGlmaV9tYXRjaCk7CiAK
Ci0tIAoyLjUzLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX18KTGludXggTVREIGRpc2N1c3Npb24gbWFpbGluZyBsaXN0Cmh0dHA6Ly9saXN0
cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtbXRkLwo=
