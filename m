Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCB2160A5BCC
	for <linux-mtd@archiver.kernel.org>; Tue,  1 Dec 2026 16:19:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=q8RW+swy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=JarqSdLW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PT2WtY3d7csB15ZJB2QGwFxRhoUIFh9o4/ndqi3wUKA=; b=q8RW+swy+/Peq+PzKU6vIYPU71
	YyPsg6YdBWCUEAZBBmHqA4rxHSAWlo3Pc2/1qI4+wsyw71VJ/rgv1FsaouXskIF76cW0rwL/4tkNL
	ag3uPRclzs4/DeA4e6NyIOmXd08Xg4wZ/4OsgHrVzenvx5A2HYs5MrHgFwB8OE5/LoWcayPEFFL/Q
	XWOU9wZg3TgLyxZlhKrUIgYhpsFl8tdaRCwZgRMG7DdbiQ+4EHupKs1/HXuJVi8jb2ccYYugN8n2U
	ZgkkW8LGiOKuTaLgEqThK2rl87AOx+d4jt42pmhfBsogdOghUxxeRvPlyqBG01P/vg9CWRml54gI5
	S1OsLBdA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYQZt-00000008grl-0XQk;
	Tue, 01 Dec 2026 16:19:37 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYQZZ-00000008gKj-02K3
	for linux-mtd@lists.infradead.org;
	Tue, 01 Dec 2026 16:19:25 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso121038125e9.1
        for <linux-mtd@lists.infradead.org>; Tue, 01 Dec 2026 08:19:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thegoodpenguin-co-uk.20260707.gappssmtp.com; s=20260707; t=1796141955; x=1796746755; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C1mmrp0kJA4I8Sw5pPACutCr+d3j5YBF1VfmYfx7zgU=;
        b=JarqSdLWrE6NzZ4SoqMSG+9OICARdDsTj5aros3B3/SJTyvt9FG16tMiiYqBn2pQ4W
         S8ZnSsB5AHTspWe76jk4WZObePRVETcGQF1ug8Lkoa0E8w1kjHAjVJ5t8cXm4ZIkes7H
         6UDWfId1Jmagb3XJDpQSpV82PxeUVU+9Nh0DYTMfGc70f5HILOGGstaDkaQYIhYduakj
         3mbNBUQ/Ufbws7XvTJ2Y8r2Qnv3zd754wZqz2QSuYjXmDNT7bTeG2EG1zzqkM/2BCzBT
         VZ+TSC0m7pmVkpwW2R0CTLZwcZRXRgs18CC8MO7qKBejBV6ZG3D5Nq8N2q8m2GdRzcLg
         R9Kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141955; x=1796746755;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C1mmrp0kJA4I8Sw5pPACutCr+d3j5YBF1VfmYfx7zgU=;
        b=LaTx/RCbhXVj3l/GbyFZGXUqCK5vP5ArheO7h1mgjkNvc5l6uktBJgrwFECacsHe5u
         db+ffvzxBhm+aQhdf0eti/whPSnwp4ElWgWLmoDxF4D9LaDHMtHlymo486JjBD8cUh24
         UYsJ+CAuGXnC8GHGK2whdJhQSBj8SbeHuafTUd9XYbwdSkUWxS1ILzbsVCOy9L3fs5mt
         8wIFRrdw3G0j1BJKDNpl+2jdCz/DWN57vFwjfW1JG7WoORBbDTm30wGk3jnXoH5sIlWj
         9Rp9Qd9LJxvqwk5CQpCtBXNUmzoRR2lnFQ7hozOsT/v8AIsOOxTCccVzcDR27R4XwI+5
         sEOA==
X-Gm-Message-State: APuU4Z9lJEsgvSXEgBKmyge5RKgsUHutIXMjHm9CCjynGJTHp1NiVOXK
	6ijBavdjYIMt7bvla1mNXK1w/bowHpuWp4gne1khEYGV6idEp32LBapmQxfa+RDC+GI=
X-Gm-Gg: AZFdTZeiupUouWAkCoaifrnzrnih6EtTi5Zpz90u1vo8JXUHq9/D0OGqG+aJmJTFfsv
	Riax7PH1/FZWgUa4FZMV4vCM5bP+ABn4xZUOwnSXZg/gPZmRJQ/YDC+hl1TPHeMgkUsYtLMIJ6m
	rLckFF/edFd5rdEnZGx61Si9ELRSArtlYD3XrXiYy9Kg1nvBHZVdv0QiqeUkL3Q5cjt/fT6dTlu
	gh2bOvTR3M0Q0aeuX7bSO+0mKzVH9+tIeq0q/huOv43HHWAqgReyObclKs+4h3T19jUiBFXQQZP
	zC2HOsh+8/iEz3PVSLfXI6naq15folINZ+TCfMck93uePLOlHjzDQBDMJpTpqzuYOz318d4nvCX
	vkqlX3KcZAAxjdy6nEUIn/qKxvAb4SPIhJx0FbRfSSjRDxJPdArQxiI/ygQK32gH1h/N3PPfMOV
	hsRBq/iZp9N0EzUnytoXWpIRA6TL7IfmDjJV4sn7lmhQMP6LgfOR4DrnHUKTYt0ylQx46FYKICU
	p6oEE3BZcbvDUtTv/glPl33BQd26e3K+VDpcb9jGTNINJQPxoNUQvqcbrspohyS75FHlhQk7Ji+
	s57dDIBrIYrQ8oiveAbQ+dZvJP9CKbIy8lehjqON+6gdR+OuUE0XN+0QePfZPi+uZhdRfLuCUEX
	rB6bx
X-Received: by 2002:a05:600c:c84:b0:4a8:9a2f:d27 with SMTP id 5b1f17b1804b1-4bb8881f47emr774300895e9.25.1796141955336;
        Tue, 01 Dec 2026 08:19:15 -0800 (PST)
Received: from [10.42.0.1] ([2a00:23c7:1d1a:9c01:30e5:6d0:8d5d:1fe7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a15absm945231845e9.9.2026.12.01.08.19.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:19:14 -0800 (PST)
From: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Date: Tue, 01 Dec 2026 16:18:51 +0000
Subject: [PATCH v2 05/10] mtd: devices: Unify list terminator for
 *_device_id lists
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261201-acpi-mtd-v2-5-e3323514e85b@thegoodpenguin.co.uk>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796141937; l=5748;
 i=pzalewski@thegoodpenguin.co.uk; s=20260430; h=from:subject:message-id;
 bh=RQJSJWaElB7DoYReTwICkaq+mn9DbCR37JcPRW6NR1Q=;
 b=W6J8Le0HA56FdwP8qr15sCmqCj6/51GU2f0jYl27C3OUS55E/wXvxLVvev8kYxc8k9PqPiA1a
 1r2SJc+TXFxAmOMNjWNyczWer2uQ+Gzlago6WTEf2R4vqGxnzNoQORl
X-Developer-Key: i=pzalewski@thegoodpenguin.co.uk; a=ed25519;
 pk=vHq4n9IonORH2GTzLv8r6CWAFHzgfBuNkQPXA8NSly0=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_081921_774604_45262E95 
X-CRM114-Status: GOOD (  19.66  )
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
IGRyaXZlcnMvbXRkL2RldmljZXMvZG9jZzMuYyAgICAgICAgIHwgMiArLQogZHJpdmVycy9tdGQv
ZGV2aWNlcy9tY2hwMjNrMjU2LmMgICAgfCA0ICsrLS0KIGRyaXZlcnMvbXRkL2RldmljZXMvbWNo
cDQ4bDY0MC5jICAgIHwgNCArKy0tCiBkcml2ZXJzL210ZC9kZXZpY2VzL210ZF9kYXRhZmxhc2gu
YyB8IDggKysrKy0tLS0KIGRyaXZlcnMvbXRkL2RldmljZXMvbXRkX2ludGVsX2RnLmMgIHwgNCAr
LS0tCiBkcml2ZXJzL210ZC9kZXZpY2VzL3BocmFtLmMgICAgICAgICB8IDIgKy0KIGRyaXZlcnMv
bXRkL2RldmljZXMvcG93ZXJudl9mbGFzaC5jIHwgMiArLQogZHJpdmVycy9tdGQvZGV2aWNlcy9z
cGVhcl9zbWkuYyAgICAgfCAyICstCiBkcml2ZXJzL210ZC9kZXZpY2VzL3N0X3NwaV9mc20uYyAg
ICB8IDIgKy0KIDkgZmlsZXMgY2hhbmdlZCwgMTQgaW5zZXJ0aW9ucygrKSwgMTYgZGVsZXRpb25z
KC0pCgpkaWZmIC0tZ2l0IGEvZHJpdmVycy9tdGQvZGV2aWNlcy9kb2NnMy5jIGIvZHJpdmVycy9t
dGQvZGV2aWNlcy9kb2NnMy5jCmluZGV4IGE4YTc3ZGUxYzZmMC4uMWYwYjFiMGY0YTgzIDEwMDY0
NAotLS0gYS9kcml2ZXJzL210ZC9kZXZpY2VzL2RvY2czLmMKKysrIGIvZHJpdmVycy9tdGQvZGV2
aWNlcy9kb2NnMy5jCkBAIC0yMDUxLDcgKzIwNTEsNyBAQCBzdGF0aWMgdm9pZCBkb2NnM19yZWxl
YXNlKHN0cnVjdCBwbGF0Zm9ybV9kZXZpY2UgKnBkZXYpCiAjaWZkZWYgQ09ORklHX09GCiBzdGF0
aWMgY29uc3Qgc3RydWN0IG9mX2RldmljZV9pZCBkb2NnM19kdF9pZHNbXSA9IHsKIAl7IC5jb21w
YXRpYmxlID0gIm0tc3lzdGVtcyxkaXNrb25jaGlwLWczIiB9LAotCXt9CisJeyB9CiB9OwogTU9E
VUxFX0RFVklDRV9UQUJMRShvZiwgZG9jZzNfZHRfaWRzKTsKICNlbmRpZgpkaWZmIC0tZ2l0IGEv
ZHJpdmVycy9tdGQvZGV2aWNlcy9tY2hwMjNrMjU2LmMgYi9kcml2ZXJzL210ZC9kZXZpY2VzL21j
aHAyM2syNTYuYwppbmRleCAwNWE0ZWJlMjFlNGIuLjMxYzBmNDE0ZjQ0OSAxMDA2NDQKLS0tIGEv
ZHJpdmVycy9tdGQvZGV2aWNlcy9tY2hwMjNrMjU2LmMKKysrIGIvZHJpdmVycy9tdGQvZGV2aWNl
cy9tY2hwMjNrMjU2LmMKQEAgLTIyNSw3ICsyMjUsNyBAQCBzdGF0aWMgY29uc3Qgc3RydWN0IG9m
X2RldmljZV9pZCBtY2hwMjNrMjU2X29mX3RhYmxlW10gPSB7CiAJCS5jb21wYXRpYmxlID0gIm1p
Y3JvY2hpcCxtY2hwMjNsY3YxMDI0IiwKIAkJLmRhdGEgPSAmbWNocDIzbGN2MTAyNF9jYXBzLAog
CX0sCi0Je30KKwl7IH0KIH07CiBNT0RVTEVfREVWSUNFX1RBQkxFKG9mLCBtY2hwMjNrMjU2X29m
X3RhYmxlKTsKIApAQCAtMjM4LDcgKzIzOCw3IEBAIHN0YXRpYyBjb25zdCBzdHJ1Y3Qgc3BpX2Rl
dmljZV9pZCBtY2hwMjNrMjU2X3NwaV9pZHNbXSA9IHsKIAkJLm5hbWUgPSAibWNocDIzbGN2MTAy
NCIsCiAJCS5kcml2ZXJfZGF0YSA9IChrZXJuZWxfdWxvbmdfdCkmbWNocDIzbGN2MTAyNF9jYXBz
LAogCX0sCi0Je30KKwl7IH0KIH07CiBNT0RVTEVfREVWSUNFX1RBQkxFKHNwaSwgbWNocDIzazI1
Nl9zcGlfaWRzKTsKIApkaWZmIC0tZ2l0IGEvZHJpdmVycy9tdGQvZGV2aWNlcy9tY2hwNDhsNjQw
LmMgYi9kcml2ZXJzL210ZC9kZXZpY2VzL21jaHA0OGw2NDAuYwppbmRleCBjNmU4Mzc3NTYzOGQu
LjYwZGZlMDk4MDU1NyAxMDA2NDQKLS0tIGEvZHJpdmVycy9tdGQvZGV2aWNlcy9tY2hwNDhsNjQw
LmMKKysrIGIvZHJpdmVycy9tdGQvZGV2aWNlcy9tY2hwNDhsNjQwLmMKQEAgLTM3Miw3ICszNzIs
NyBAQCBzdGF0aWMgY29uc3Qgc3RydWN0IG9mX2RldmljZV9pZCBtY2hwNDhsNjQwX29mX3RhYmxl
W10gPSB7CiAJCS5jb21wYXRpYmxlID0gImZ1aml0c3UsbWI4NXJzMTI4dHkiLAogCQkuZGF0YSA9
ICZtYjg1cnMxMjh0eV9jYXBzLAogCX0sCi0Je30KKwl7IH0KIH07CiBNT0RVTEVfREVWSUNFX1RB
QkxFKG9mLCBtY2hwNDhsNjQwX29mX3RhYmxlKTsKIApAQCAtMzg1LDcgKzM4NSw3IEBAIHN0YXRp
YyBjb25zdCBzdHJ1Y3Qgc3BpX2RldmljZV9pZCBtY2hwNDhsNjQwX3NwaV9pZHNbXSA9IHsKIAkJ
Lm5hbWUgPSAibWI4NXJzMTI4dHkiLAogCQkuZHJpdmVyX2RhdGEgPSAoa2VybmVsX3Vsb25nX3Qp
Jm1iODVyczEyOHR5X2NhcHMsCiAJfSwKLQl7fQorCXsgfQogfTsKIE1PRFVMRV9ERVZJQ0VfVEFC
TEUoc3BpLCBtY2hwNDhsNjQwX3NwaV9pZHMpOwogCmRpZmYgLS1naXQgYS9kcml2ZXJzL210ZC9k
ZXZpY2VzL210ZF9kYXRhZmxhc2guYyBiL2RyaXZlcnMvbXRkL2RldmljZXMvbXRkX2RhdGFmbGFz
aC5jCmluZGV4IGU3NjYyNThkNzZmNy4uNjA3YzVjYmQyYTgzIDEwMDY0NAotLS0gYS9kcml2ZXJz
L210ZC9kZXZpY2VzL210ZF9kYXRhZmxhc2guYworKysgYi9kcml2ZXJzL210ZC9kZXZpY2VzL210
ZF9kYXRhZmxhc2guYwpAQCAtOTksMTUgKzk5LDE1IEBAIHN0cnVjdCBkYXRhZmxhc2ggewogc3Rh
dGljIGNvbnN0IHN0cnVjdCBvZl9kZXZpY2VfaWQgZGF0YWZsYXNoX2R0X2lkc1tdID0gewogCXsg
LmNvbXBhdGlibGUgPSAiYXRtZWwsYXQ0NSIsIH0sCiAJeyAuY29tcGF0aWJsZSA9ICJhdG1lbCxk
YXRhZmxhc2giLCB9LAotCXsgLyogc2VudGluZWwgKi8gfQorCXsgfQogfTsKIE1PRFVMRV9ERVZJ
Q0VfVEFCTEUob2YsIGRhdGFmbGFzaF9kdF9pZHMpOwogI2VuZGlmCiAKIHN0YXRpYyBjb25zdCBz
dHJ1Y3Qgc3BpX2RldmljZV9pZCBkYXRhZmxhc2hfc3BpX2lkc1tdID0gewotCXsgLm5hbWUgPSAi
YXQ0NSIsIH0sCi0JeyAubmFtZSA9ICJkYXRhZmxhc2giLCB9LAotCXsgLyogc2VudGluZWwgKi8g
fQorCXsgLm5hbWUgPSAiYXQ0NSIgfSwKKwl7IC5uYW1lID0gImRhdGFmbGFzaCIgfSwKKwl7IH0K
IH07CiBNT0RVTEVfREVWSUNFX1RBQkxFKHNwaSwgZGF0YWZsYXNoX3NwaV9pZHMpOwogCmRpZmYg
LS1naXQgYS9kcml2ZXJzL210ZC9kZXZpY2VzL210ZF9pbnRlbF9kZy5jIGIvZHJpdmVycy9tdGQv
ZGV2aWNlcy9tdGRfaW50ZWxfZGcuYwppbmRleCA1NWE5NDVjMWE2N2EuLjYzNjg1NjE1YTAyZCAx
MDA2NDQKLS0tIGEvZHJpdmVycy9tdGQvZGV2aWNlcy9tdGRfaW50ZWxfZGcuYworKysgYi9kcml2
ZXJzL210ZC9kZXZpY2VzL210ZF9pbnRlbF9kZy5jCkBAIC04NjMsOSArODYzLDcgQEAgc3RhdGlj
IGNvbnN0IHN0cnVjdCBhdXhpbGlhcnlfZGV2aWNlX2lkIGludGVsX2RnX210ZF9pZF90YWJsZVtd
ID0gewogCXsKIAkJLm5hbWUgPSAieGUubnZtIiwKIAl9LAotCXsKLQkJLyogc2VudGluZWwgKi8K
LQl9CisJeyB9CiB9OwogTU9EVUxFX0RFVklDRV9UQUJMRShhdXhpbGlhcnksIGludGVsX2RnX210
ZF9pZF90YWJsZSk7CiAKZGlmZiAtLWdpdCBhL2RyaXZlcnMvbXRkL2RldmljZXMvcGhyYW0uYyBi
L2RyaXZlcnMvbXRkL2RldmljZXMvcGhyYW0uYwppbmRleCBiNDJjYWRjZDc2YjEuLjdjNmIyODUy
OTE2YyAxMDA2NDQKLS0tIGEvZHJpdmVycy9tdGQvZGV2aWNlcy9waHJhbS5jCisrKyBiL2RyaXZl
cnMvbXRkL2RldmljZXMvcGhyYW0uYwpAQCAtMzcxLDcgKzM3MSw3IEBAIE1PRFVMRV9QQVJNX0RF
U0MocGhyYW0sICJNZW1vcnkgcmVnaW9uIHRvIG1hcC4gXCJwaHJhbT08bmFtZT4sPHN0YXJ0Piw8
bGVuZ3RoPlssCiAjaWZkZWYgQ09ORklHX09GCiBzdGF0aWMgY29uc3Qgc3RydWN0IG9mX2Rldmlj
ZV9pZCBwaHJhbV9vZl9tYXRjaFtdID0gewogCXsgLmNvbXBhdGlibGUgPSAicGhyYW0iIH0sCi0J
e30KKwl7IH0KIH07CiBNT0RVTEVfREVWSUNFX1RBQkxFKG9mLCBwaHJhbV9vZl9tYXRjaCk7CiAj
ZW5kaWYKZGlmZiAtLWdpdCBhL2RyaXZlcnMvbXRkL2RldmljZXMvcG93ZXJudl9mbGFzaC5jIGIv
ZHJpdmVycy9tdGQvZGV2aWNlcy9wb3dlcm52X2ZsYXNoLmMKaW5kZXggNGJkN2I0MWEwM2I3Li41
OTZkNTkyYThlZGUgMTAwNjQ0Ci0tLSBhL2RyaXZlcnMvbXRkL2RldmljZXMvcG93ZXJudl9mbGFz
aC5jCisrKyBiL2RyaXZlcnMvbXRkL2RldmljZXMvcG93ZXJudl9mbGFzaC5jCkBAIC0yNzgsNyAr
Mjc4LDcgQEAgc3RhdGljIHZvaWQgcG93ZXJudl9mbGFzaF9yZWxlYXNlKHN0cnVjdCBwbGF0Zm9y
bV9kZXZpY2UgKnBkZXYpCiAKIHN0YXRpYyBjb25zdCBzdHJ1Y3Qgb2ZfZGV2aWNlX2lkIHBvd2Vy
bnZfZmxhc2hfbWF0Y2hbXSA9IHsKIAl7IC5jb21wYXRpYmxlID0gImlibSxvcGFsLWZsYXNoIiB9
LAotCXt9CisJeyB9CiB9OwogCiBzdGF0aWMgc3RydWN0IHBsYXRmb3JtX2RyaXZlciBwb3dlcm52
X2ZsYXNoX2RyaXZlciA9IHsKZGlmZiAtLWdpdCBhL2RyaXZlcnMvbXRkL2RldmljZXMvc3BlYXJf
c21pLmMgYi9kcml2ZXJzL210ZC9kZXZpY2VzL3NwZWFyX3NtaS5jCmluZGV4IGRjNjZlZDg1MmQ4
MC4uOTQ3ZDgyYmViZTRhIDEwMDY0NAotLS0gYS9kcml2ZXJzL210ZC9kZXZpY2VzL3NwZWFyX3Nt
aS5jCisrKyBiL2RyaXZlcnMvbXRkL2RldmljZXMvc3BlYXJfc21pLmMKQEAgLTEwNzksNyArMTA3
OSw3IEBAIHN0YXRpYyBTSU1QTEVfREVWX1BNX09QUyhzcGVhcl9zbWlfcG1fb3BzLCBzcGVhcl9z
bWlfc3VzcGVuZCwgc3BlYXJfc21pX3Jlc3VtZSk7CiAjaWZkZWYgQ09ORklHX09GCiBzdGF0aWMg
Y29uc3Qgc3RydWN0IG9mX2RldmljZV9pZCBzcGVhcl9zbWlfaWRfdGFibGVbXSA9IHsKIAl7IC5j
b21wYXRpYmxlID0gInN0LHNwZWFyNjAwLXNtaSIgfSwKLQl7fQorCXsgfQogfTsKIE1PRFVMRV9E
RVZJQ0VfVEFCTEUob2YsIHNwZWFyX3NtaV9pZF90YWJsZSk7CiAjZW5kaWYKZGlmZiAtLWdpdCBh
L2RyaXZlcnMvbXRkL2RldmljZXMvc3Rfc3BpX2ZzbS5jIGIvZHJpdmVycy9tdGQvZGV2aWNlcy9z
dF9zcGlfZnNtLmMKaW5kZXggOTQ4NzJlMDNhMDRkLi5hYmRjZWYzYzkxYjAgMTAwNjQ0Ci0tLSBh
L2RyaXZlcnMvbXRkL2RldmljZXMvc3Rfc3BpX2ZzbS5jCisrKyBiL2RyaXZlcnMvbXRkL2Rldmlj
ZXMvc3Rfc3BpX2ZzbS5jCkBAIC0yMTI0LDcgKzIxMjQsNyBAQCBzdGF0aWMgREVGSU5FX1NJTVBM
RV9ERVZfUE1fT1BTKHN0ZnNtX3BtX29wcywgc3Rmc21mc21fc3VzcGVuZCwgc3Rmc21mc21fcmVz
dW1lKQogCiBzdGF0aWMgY29uc3Qgc3RydWN0IG9mX2RldmljZV9pZCBzdGZzbV9tYXRjaFtdID0g
ewogCXsgLmNvbXBhdGlibGUgPSAic3Qsc3BpLWZzbSIsIH0sCi0Je30sCisJeyB9CiB9OwogTU9E
VUxFX0RFVklDRV9UQUJMRShvZiwgc3Rmc21fbWF0Y2gpOwogCgotLSAKMi41My4wCgoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1U
RCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWls
bWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
