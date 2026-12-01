Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1195F606E622
	for <linux-mtd@archiver.kernel.org>; Tue,  1 Dec 2026 16:19:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=21cH3IzL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qZhKXSSw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TmV1jBmMbkQvHhi55Wf3OdOs7B6lA+O1VbIQXXpjfP0=; b=21cH3IzL0oXJxTf3PG3vrmyjDv
	DSRU/m4990jQl5J7BbsX1cxWMV9RlSx2E1gVeY1JNejMcyAosPUnXyb7W2TjLCn7IwLicKDUbgRwj
	OGC825qZGKftvFMdUAeVJbveXyhEYTFfmCGYdDuY43+x9EsGkgDPIzAaTnJJ1iyNpFVOLuPFWetTY
	4RRgS/Nr4Nxlp2ERMy79B3Nv5+3J4S+vEAXiVgBab5eNZsB/nJOWl+ZbYmUaWRNC616Kwf9ul1oFd
	F8YvFbANEb5OBhQjYzgycl8tlXHzlW+UL4KkOYGfPJdyV6RBtMoI7sJeHa3dlQHLArueinr8PfRYn
	Ejirac+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYQZU-00000008gFz-12RZ;
	Tue, 01 Dec 2026 16:19:12 +0000
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYQZQ-00000008g9R-1x9P
	for linux-mtd@lists.infradead.org;
	Tue, 01 Dec 2026 16:19:10 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so152638825e9.1
        for <linux-mtd@lists.infradead.org>; Tue, 01 Dec 2026 08:19:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thegoodpenguin-co-uk.20260707.gappssmtp.com; s=20260707; t=1796141947; x=1796746747; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T+8i/vEVJx3de7UOw9VyRxS3eNbeZeQ8Ayo5OyqtAqY=;
        b=qZhKXSSwroKL+n4bYys3pVAV13rQE3au7l4bguzEqNgVo8smDD3ybcP4dAJICu7F+u
         izmaaBHdcAmfGmTLf4VzxtcbQp96pnkkXb2qWzJ/DrtCFd1ntI5XDB+uymeCIYQCkaDv
         zUGF3J7xKB6SKt+JazavFGkAATC5xvWLmpQJgb2XnOF/le/ybnUgvZC5kd6iTCahzwuu
         X0K4+uvSeut8NPE71kpd+Lroq15U/9QySvUgz7tP7kcPzHV5QqB9nZ+j28T50j1HSJuz
         rKLNZ4wcN/v1MBO1EW5ImBDJ9u1Ca2h9Bm09U43EoCo0qZ8yhplSvi94+vFZXuCTd061
         QJrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141947; x=1796746747;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T+8i/vEVJx3de7UOw9VyRxS3eNbeZeQ8Ayo5OyqtAqY=;
        b=FsN9HJWpyslU0ECKgDXGF1JXapZrc6OIw8UF2OtO56IUzm+Q4QBf5kZ4qj7ZGkpH3h
         h6CW6zuzT6f1QuMpd2KCF/GGMya3v3+b0CSodWY5xiw/csTCF7YiX9ZMgpHx3wOjpq6E
         v7AQjlnlGHeVyD6s7cmRslZi5423c7Tez7MX/GurxFVJ99/BoemBwvov8twz3k+b9i9A
         8C8/Q2ntiQ+5aiIQskThyud1I+vdvFDB1LhPJBKaKlEjI+obwLtKLbeZKVnHxj4VduJt
         W6up6oFNFP9xD9ZMf9Wwz/I04gWgiDOcBqk4GdToH6hq8TsnSZ7d/oeCJhpRrmc3vYZe
         IckA==
X-Gm-Message-State: APuU4Z+XXi0AzpfVQiWFUL2YBsf7qsZ2r+kroBgGxBbjoYtcdbXBqCXc
	97eVuoNBlPF/RRLZ9fJU//6LxKA6zpcB/+/qGN5KJALPVj8vToorhk2vtu9Z8T9xYoY=
X-Gm-Gg: AZFdTZfUjUVgMB/oMZbT7lNImjISjIe9aAyi0zOOSSwGkHO2zLiBzQdP/gjyhhVdUKk
	+NvHjcivdmR4oMlCbeviC2x8VWMbBoukOgPpj6Od9xvM+J2eIOZH/EdWKFiOIDWCNJxJibvDNdy
	2MhHQHDvnK3tDYk3NRjucICYy82SkS2d1T7mSjSMDT1zc3ldGxyE59FnOTr3KDyU9Z7bxrtetu/
	XZZys1J6nY7h9Kwugf2zevlZMBIvy2OgamSoLlYnibsWvh7Vt+2s9LCFQdX4gx8EidaIUm8zNqo
	KV1Jr38V9FdxH+UBoiuRLWZbum6DUHKl9HKdsC7HQX25DOaEvndzmkhiKkRTmHZNNKAVN7md47Q
	KIt5B1tz9C+/x4ZQUuSRityXqKUMH26RASPVafKBZOw5tfE6ujyKmJqCE6mIrlS3Uw0WjZDwp+B
	arCGD8yDsPrn2VlGCxAxc3rMMNFA/5LAX6l3I4mTX38g7hoEkK4Fe/MfPSRE5f6IDFMLSr5LDi3
	z4jxz0CxJOQ4BiJ6YcHpKyb7zs6nFrtnj6Y2RWfIYAKNIu4lMn+CTIYk+8yGsNXyZ2RkRGm/nrZ
	R3Zn4kylOBDuEuHlmWIKrum7G6VLUroQ5/Nysgzaf2VlV596bO6lxDxT1qLP9AirccIPRdk9oHX
	4sOjk
X-Received: by 2002:a05:600c:3547:b0:4a1:c27d:e1a8 with SMTP id 5b1f17b1804b1-4bb8880b88fmr743514305e9.10.1796141946842;
        Tue, 01 Dec 2026 08:19:06 -0800 (PST)
Received: from [10.42.0.1] ([2a00:23c7:1d1a:9c01:30e5:6d0:8d5d:1fe7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a15absm945231845e9.9.2026.12.01.08.19.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:19:06 -0800 (PST)
From: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Date: Tue, 01 Dec 2026 16:18:48 +0000
Subject: [PATCH v2 02/10] mtd: spi-nor: Use named initializers for
 spi_device_id
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261201-acpi-mtd-v2-2-e3323514e85b@thegoodpenguin.co.uk>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796141937; l=4243;
 i=pzalewski@thegoodpenguin.co.uk; s=20260430; h=from:subject:message-id;
 bh=uwFyeIOqSxnXTDpqm+P0tfpeT9Y5AHu4PRZoVNMT0bk=;
 b=wAmgVlvTr0iQMelKj4NghJ7tEnx5b++Tw+fBPrPqgKOuB7iOGW5rpTpPjxHXIRg4WFEsondsd
 c9ITPLnOytsCU1teMX3BHUE3eTjMzYAq+zbkiCyMlkH67E4YWTNkF9K
X-Developer-Key: i=pzalewski@thegoodpenguin.co.uk; a=ed25519;
 pk=vHq4n9IonORH2GTzLv8r6CWAFHzgfBuNkQPXA8NSly0=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_081908_582602_58184B6C 
X-CRM114-Status: GOOD (  16.73  )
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

VXNlIGEgZGVzaWduYXRlZCBpbml0aWFsaXplciBmb3IgdGhlIHNwaV9kZXZpY2VfaWQgZmllbGRz
IHdoaWNoIG1ha2VzIHRoZQpjb2RlIG1vcmUgcmVhZGFibGUgYW5kIGNvbnNpc3RlbnQgd2l0aCBo
b3cgbGlzdHMgYXJlIGluaXRpYWxpemVkIGluIHRoZQpyZXN0IG9mIHRoZSBrZXJuZWwgY29kZSBi
YXNlLgoKUHV0IGV2ZXJ5IGxpc3QgaXRlbSBvbiBhIG5ldyBsaW5lIGFuZCB1bmlmeSB0aGUgbGlz
dCB0ZXJtaW5hdG9yIHRvIGhhdmUKYSBzaW5nbGUgc3BhY2UgYmV0d2VlbiB0aGUgYnJhY2tldHMg
YW5kIG5vIHRyYWlsaW5nIGNvbW1hLgoKU2lnbmVkLW9mZi1ieTogUGF3ZWwgWmFsZXdza2kgPHB6
YWxld3NraUB0aGVnb29kcGVuZ3Vpbi5jby51az4KQWNrZWQtYnk6IFV3ZSBLbGVpbmUtS8O2bmln
IDx1LmtsZWluZS1rb2VuaWdAYmF5bGlicmUuY29tPgotLS0KIGRyaXZlcnMvbXRkL3NwaS1ub3Iv
Y29yZS5jIHwgNzcgKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrLS0tLS0tLS0tLS0t
LQogMSBmaWxlIGNoYW5nZWQsIDU1IGluc2VydGlvbnMoKyksIDIyIGRlbGV0aW9ucygtKQoKZGlm
ZiAtLWdpdCBhL2RyaXZlcnMvbXRkL3NwaS1ub3IvY29yZS5jIGIvZHJpdmVycy9tdGQvc3BpLW5v
ci9jb3JlLmMKaW5kZXggYTA0ZDIyZDJlMmUxLi5hNzZjNjY5MDAwZDggMTAwNjQ0Ci0tLSBhL2Ry
aXZlcnMvbXRkL3NwaS1ub3IvY29yZS5jCisrKyBiL2RyaXZlcnMvbXRkL3NwaS1ub3IvY29yZS5j
CkBAIC0zNjYyLDQyICszNjYyLDc1IEBAIHN0YXRpYyBjb25zdCBzdHJ1Y3Qgc3BpX2RldmljZV9p
ZCBzcGlfbm9yX2Rldl9pZHNbXSA9IHsKIAkgKiBoYWNrIGFyb3VuZCB0aGUgZmFjdCB0aGF0IHRo
ZSBTUEkgY29yZSBkb2VzIG5vdCBwcm92aWRlIHVldmVudAogCSAqIG1hdGNoaW5nIGZvciAub2Zf
bWF0Y2hfdGFibGUKIAkgKi8KLQl7InNwaS1ub3IifSwKKwl7IC5uYW1lID0gInNwaS1ub3IiIH0s
CiAKIAkvKgogCSAqIEVudHJpZXMgbm90IHVzZWQgaW4gRFRzIHRoYXQgc2hvdWxkIGJlIHNhZmUg
dG8gZHJvcCBhZnRlciByZXBsYWNpbmcKIAkgKiB0aGVtIHdpdGggInNwaS1ub3IiIGluIHBsYXRm
b3JtIGRhdGEuCiAJICovCi0JeyJzMjVzbDA2NGEifSwJeyJ3MjV4MTYifSwJeyJtMjVwMTAifSwJ
eyJtMjVweDY0In0sCisJeyAubmFtZSA9ICJzMjVzbDA2NGEiIH0sCisJeyAubmFtZSA9ICJ3MjV4
MTYiIH0sCisJeyAubmFtZSA9ICJtMjVwMTAiIH0sCisJeyAubmFtZSA9ICJtMjVweDY0IiB9LAog
CiAJLyoKIAkgKiBFbnRyaWVzIHRoYXQgd2VyZSB1c2VkIGluIERUcyB3aXRob3V0ICJqZWRlYyxz
cGktbm9yIiBmYWxsYmFjayBhbmQKIAkgKiBzaG91bGQgYmUga2VwdCBmb3IgYmFja3dhcmQgY29t
cGF0aWJpbGl0eS4KIAkgKi8KLQl7ImF0MjVkZjMyMWEifSwJeyJhdDI1ZGY2NDEifSwJeyJhdDI2
ZGYwODFhIn0sCi0JeyJteDI1bDQwMDVhIn0sCXsibXgyNWwxNjA2ZSJ9LAl7Im14MjVsNjQwNWQi
fSwJeyJteDI1bDEyODA1ZCJ9LAotCXsibXgyNWwyNTYzNWUifSx7Im14NjZsNTEyMzVsIn0sCi0J
eyJuMjVxMDY0In0sCXsibjI1cTEyOGExMSJ9LAl7Im4yNXExMjhhMTMifSwJeyJuMjVxNTEyYSJ9
LAotCXsiczI1ZmwyNTZzMSJ9LAl7InMyNWZsNTEycyJ9LAl7InMyNXNsMTI4MDEifSwJeyJzMjVm
bDAwOGsifSwKLQl7InMyNWZsMDY0ayJ9LAotCXsic3N0MjV2ZjA0MGIifSx7InNzdDI1dmYwMTZi
In0seyJzc3QyNXZmMDMyYiJ9LHsic3N0MjV3ZjA0MCJ9LAotCXsibTI1cDQwIn0sCXsibTI1cDgw
In0sCXsibTI1cDE2In0sCXsibTI1cDMyIn0sCi0JeyJtMjVwNjQifSwJeyJtMjVwMTI4In0sCi0J
eyJ3MjV4ODAifSwJeyJ3MjV4MzIifSwJeyJ3MjVxMzIifSwJeyJ3MjVxMzJkdyJ9LAotCXsidzI1
cTgwYmwifSwJeyJ3MjVxMTI4In0sCXsidzI1cTI1NiJ9LAorCXsgLm5hbWUgPSAiYXQyNWRmMzIx
YSIgfSwKKwl7IC5uYW1lID0gImF0MjVkZjY0MSIgfSwKKwl7IC5uYW1lID0gImF0MjZkZjA4MWEi
IH0sCisJeyAubmFtZSA9ICJteDI1bDQwMDVhIiB9LAorCXsgLm5hbWUgPSAibXgyNWwxNjA2ZSIg
fSwKKwl7IC5uYW1lID0gIm14MjVsNjQwNWQiIH0sCisJeyAubmFtZSA9ICJteDI1bDEyODA1ZCIg
fSwKKwl7IC5uYW1lID0gIm14MjVsMjU2MzVlIiB9LAorCXsgLm5hbWUgPSAibXg2Nmw1MTIzNWwi
IH0sCisJeyAubmFtZSA9ICJuMjVxMDY0IiB9LAorCXsgLm5hbWUgPSAibjI1cTEyOGExMSIgfSwK
Kwl7IC5uYW1lID0gIm4yNXExMjhhMTMiIH0sCisJeyAubmFtZSA9ICJuMjVxNTEyYSIgfSwKKwl7
IC5uYW1lID0gInMyNWZsMjU2czEiIH0sCisJeyAubmFtZSA9ICJzMjVmbDUxMnMiIH0sCisJeyAu
bmFtZSA9ICJzMjVzbDEyODAxIiB9LAorCXsgLm5hbWUgPSAiczI1ZmwwMDhrIiB9LAorCXsgLm5h
bWUgPSAiczI1ZmwwNjRrIiB9LAorCXsgLm5hbWUgPSAic3N0MjV2ZjA0MGIiIH0sCisJeyAubmFt
ZSA9ICJzc3QyNXZmMDE2YiIgfSwKKwl7IC5uYW1lID0gInNzdDI1dmYwMzJiIiB9LAorCXsgLm5h
bWUgPSAic3N0MjV3ZjA0MCIgfSwKKwl7IC5uYW1lID0gIm0yNXA0MCIgfSwKKwl7IC5uYW1lID0g
Im0yNXA4MCIgfSwKKwl7IC5uYW1lID0gIm0yNXAxNiIgfSwKKwl7IC5uYW1lID0gIm0yNXAzMiIg
fSwKKwl7IC5uYW1lID0gIm0yNXA2NCIgfSwKKwl7IC5uYW1lID0gIm0yNXAxMjgiIH0sCisJeyAu
bmFtZSA9ICJ3MjV4ODAiIH0sCisJeyAubmFtZSA9ICJ3MjV4MzIiIH0sCisJeyAubmFtZSA9ICJ3
MjVxMzIiIH0sCisJeyAubmFtZSA9ICJ3MjVxMzJkdyIgfSwKKwl7IC5uYW1lID0gIncyNXE4MGJs
IiB9LAorCXsgLm5hbWUgPSAidzI1cTEyOCIgfSwKKwl7IC5uYW1lID0gIncyNXEyNTYiIH0sCiAK
IAkvKiBGbGFzaGVzIHRoYXQgY2FuJ3QgYmUgZGV0ZWN0ZWQgdXNpbmcgSkVERUMgKi8KLQl7Im0y
NXAwNS1ub25qZWRlYyJ9LAl7Im0yNXAxMC1ub25qZWRlYyJ9LAl7Im0yNXAyMC1ub25qZWRlYyJ9
LAotCXsibTI1cDQwLW5vbmplZGVjIn0sCXsibTI1cDgwLW5vbmplZGVjIn0sCXsibTI1cDE2LW5v
bmplZGVjIn0sCi0JeyJtMjVwMzItbm9uamVkZWMifSwJeyJtMjVwNjQtbm9uamVkZWMifSwJeyJt
MjVwMTI4LW5vbmplZGVjIn0sCisJeyAubmFtZSA9ICJtMjVwMDUtbm9uamVkZWMiIH0sCisJeyAu
bmFtZSA9ICJtMjVwMTAtbm9uamVkZWMiIH0sCisJeyAubmFtZSA9ICJtMjVwMjAtbm9uamVkZWMi
IH0sCisJeyAubmFtZSA9ICJtMjVwNDAtbm9uamVkZWMiIH0sCisJeyAubmFtZSA9ICJtMjVwODAt
bm9uamVkZWMiIH0sCisJeyAubmFtZSA9ICJtMjVwMTYtbm9uamVkZWMiIH0sCisJeyAubmFtZSA9
ICJtMjVwMzItbm9uamVkZWMiIH0sCisJeyAubmFtZSA9ICJtMjVwNjQtbm9uamVkZWMiIH0sCisJ
eyAubmFtZSA9ICJtMjVwMTI4LW5vbmplZGVjIiB9LAogCiAJLyogRXZlcnNwaW4gTVJBTXMgKG5v
bi1KRURFQykgKi8KLQl7ICJtcjI1aDEyOCIgfSwgLyogMTI4IEtpYiwgNDAgTUh6ICovCi0JeyAi
bXIyNWgyNTYiIH0sIC8qIDI1NiBLaWIsIDQwIE1IeiAqLwotCXsgIm1yMjVoMTAiIH0sICAvKiAg
IDEgTWliLCA0MCBNSHogKi8KLQl7ICJtcjI1aDQwIiB9LCAgLyogICA0IE1pYiwgNDAgTUh6ICov
CisJeyAubmFtZSA9ICJtcjI1aDEyOCIgfSwgLyogMTI4IEtpYiwgNDAgTUh6ICovCisJeyAubmFt
ZSA9ICJtcjI1aDI1NiIgfSwgLyogMjU2IEtpYiwgNDAgTUh6ICovCisJeyAubmFtZSA9ICJtcjI1
aDEwIiB9LCAgLyogICAxIE1pYiwgNDAgTUh6ICovCisJeyAubmFtZSA9ICJtcjI1aDQwIiB9LCAg
LyogICA0IE1pYiwgNDAgTUh6ICovCiAKLQl7IH0sCisJeyB9CiB9OwogTU9EVUxFX0RFVklDRV9U
QUJMRShzcGksIHNwaV9ub3JfZGV2X2lkcyk7CiAKQEAgLTM3MDcsNyArMzc0MCw3IEBAIHN0YXRp
YyBjb25zdCBzdHJ1Y3Qgb2ZfZGV2aWNlX2lkIHNwaV9ub3Jfb2ZfdGFibGVbXSA9IHsKIAkgKiBK
RURFQyBSRUFEIElEIG9wY29kZSAoMHg5RikuIFVzZSB0aGlzLCBpZiBwb3NzaWJsZS4KIAkgKi8K
IAl7IC5jb21wYXRpYmxlID0gImplZGVjLHNwaS1ub3IiIH0sCi0JeyAvKiBzZW50aW5lbCAqLyB9
LAorCXsgfQogfTsKIE1PRFVMRV9ERVZJQ0VfVEFCTEUob2YsIHNwaV9ub3Jfb2ZfdGFibGUpOwog
CgotLSAKMi41My4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlzdApodHRwOi8vbGlz
dHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
