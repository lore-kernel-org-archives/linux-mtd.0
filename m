Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 107BD606E620
	for <linux-mtd@archiver.kernel.org>; Tue,  1 Dec 2026 16:19:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cjYmrzBz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=aVmKTD6i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Uvy+d58zW/RoAz952IwGIFwEq6h/YXi6VlANiFgquXM=; b=cjYmrzBzJq0AFvkqsSVkDAyY8a
	I5qNB/ZYKQmpeCC9i4/A+gTmZwdOFOalYLrBwfH9ptSwYFtupTu5IT+aat75SPTUCwolbz1dF5qd+
	dzV7j7jd3wf/i3yOhx7JrwScE3v5P17NgbV09Y1aqJkFpxLhRNQPdpYG9GtQqf8TfEDDLZ7UGjcAQ
	pTOtv//Kmx5N9+LW7NTyKhrh2b69mFPVDgVXg76cbsr80b8iCEexa9cdNYQak7DkUV2K6pR4Guyag
	+XaeB6glYBVkRc59Y/y20I6GY9zSrZQX6U1aEokbMrYjW7V1e/wAOE2TsI10f26f8tmQp60X1rAos
	1L+EU4ZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYQZT-00000008gEf-2yhQ;
	Tue, 01 Dec 2026 16:19:11 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYQZN-00000008g85-3SOA
	for linux-mtd@lists.infradead.org;
	Tue, 01 Dec 2026 16:19:09 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so97145935e9.3
        for <linux-mtd@lists.infradead.org>; Tue, 01 Dec 2026 08:19:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thegoodpenguin-co-uk.20260707.gappssmtp.com; s=20260707; t=1796141944; x=1796746744; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LuCWJTXKuGjY2wYDjp/APb98HlEkQFU6OBoiqpWv68E=;
        b=aVmKTD6iXv332v2OtiuOPPpMEHW8ywgBhJG+k0NiipacttXCnlxhrQLos79xKH31Nf
         T+UjWYD/KqtM0qTTO5LGcp3HAXgaZdMPDacoExi7aV26daOufSedu6eUgCcsqbCTjnWc
         2nX6RsM1fv2TNlFf0tD9SGhD/LqAmjMobOnxV6sjjaoZKxJ1wB+1OlAmhwSX8qUoFVWk
         Jg6BC/zjbIuNxFCE9bT6iPiElL/fN0JKq3XEC1/MtTrOm/n1DnxIB48elpFiausVvhYL
         ixSJw0sW1fwiUXPGaX0zJ5P/oBXPpyaAecpsh282mJ4MnXQrBz3pW37jmpv5rw6w0kyY
         rpSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141944; x=1796746744;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LuCWJTXKuGjY2wYDjp/APb98HlEkQFU6OBoiqpWv68E=;
        b=E2ebE6iAhSuvk5YF1PFg6ItILlqvz3iO2qWC5QSR1Apn4p49ozySIjQ2L6pRrsiKw+
         dUdxa/X/yru72ycsPYnWPHfI09uZsEobTQoB3l8Oes9/5GQovx21rI/5yHEb4+VKGiKJ
         j+CwoPgcye6xf4u2gOi9DCjK3aiO2Mdzs6wRTA/PAQdW5sANsLcIDTg5GlIin+j0Td9V
         BZG/BnFY66bglv0PyifEtYO1AeXqeglLbKNcONTtdek2AY5Wqu+f9B0BjA1Y6TGuTfjm
         dxh8Dx7KNg8ofswHZbLzoJ5yqAocbCGp4lMTaQujDsbuGR6DOu/PycHaJ0wivYx8ywDH
         k8pg==
X-Gm-Message-State: APuU4Z8v0zXZShJySzq/U+G+QiFCyDqSJ4eWlkMBeI6PnxfdJYqiK0O2
	QbtNsZyJPypTncVkVTKovdCQ0qRYvO178wS9ZxchpujnQr7OMTt8n+JoeLracMNXlTk=
X-Gm-Gg: AZFdTZffjGytJnuhDwPFIOgs5u6rQ8xUP+/EGIQY9duIhPQE4Xo4Z1MmfYU62XED6Ff
	GytBtjlpTygM0zPL7dMuDKWjGPruxArkBzhuRB0ml0P6VS6v8xafwO5cGqjo8VwJ8Q2ZEewMTMi
	iN16I6R3bFL0gB2M/uGVOXkXla9UpMmbWF6hCzxR1zNT2Y7xiKL3t4KTkIPDx9l+BMvVKgEDChY
	zX6hAOTA55Zy6vAVL+iyKgXilSAT7Tru5Eqiox2gNrB3+1v5qKh/ksV0uNyttVcuqyvVNJ4YulN
	f/2SCg5hJxViXoNMjdYFs6BZkkqgS3dHn74+Dl3US7WvssAXzOOM9aOFBZnt6kJKp9C2cOqF8bT
	FJI14QQtgGsis+7yU4xPBbdbTPxaUih5hTL8xb6FgpynovlKEkvEDUbAI3m5faBWcwVci6ZdaGw
	dBigfUMxEMcjM8ZHm6Inc+OAjpJu2Dhh3BtDz7l6Ejn74cq8ZbR6KnMPMRjIuuvesrw8Sh/zAnA
	AqhJkoj6zwkIHsQrhP4AkKlT/FHZ/D4Hiy1YvU9jn3NdmV4tTfEEdwwGxOwEd3pY5AplZYHXlTW
	GW+8hqKZvrAYn/s+rMV8pTj8S5GrXzSeZ4cpXGInbYCzVD6vbpvkBb6yhh8sSQHymNFkmJd0zTo
	yABoe
X-Received: by 2002:a05:600c:470a:b0:4a1:d459:db4b with SMTP id 5b1f17b1804b1-4bb8893071fmr723788415e9.24.1796141943794;
        Tue, 01 Dec 2026 08:19:03 -0800 (PST)
Received: from [10.42.0.1] ([2a00:23c7:1d1a:9c01:30e5:6d0:8d5d:1fe7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a15absm945231845e9.9.2026.12.01.08.19.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:19:03 -0800 (PST)
From: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Date: Tue, 01 Dec 2026 16:18:47 +0000
Subject: [PATCH v2 01/10] mtd: maps: pismo: Use named initializers for
 i2c_device_id
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261201-acpi-mtd-v2-1-e3323514e85b@thegoodpenguin.co.uk>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796141937; l=911;
 i=pzalewski@thegoodpenguin.co.uk; s=20260430; h=from:subject:message-id;
 bh=P/I4FyG5cDodw96HqiXIt4Vu15aZo6QqwmTjAPbMRjI=;
 b=ckbuKzD9lcf4Fddd4NZXN3hWLrNx2v0NEAugrIyKiStmYj/H938LpBpQQ0DQuG1zFpn1pNryW
 cfGSHfBrP8OCo6uo8YWBY498pN0xyDVudo/mnLTy6nQBHGDb+bjIDpC
X-Developer-Key: i=pzalewski@thegoodpenguin.co.uk; a=ed25519;
 pk=vHq4n9IonORH2GTzLv8r6CWAFHzgfBuNkQPXA8NSly0=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_081905_952926_A898E5A0 
X-CRM114-Status: GOOD (  15.38  )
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

VXNlIGEgZGVzaWduYXRlZCBpbml0aWFsaXplciBmb3IgdGhlIGkyY19kZXZpY2VfaWQgZmllbGRz
IHdoaWNoIG1ha2VzIHRoZQpjb2RlIG1vcmUgcmVhZGFibGUgYW5kIGNvbnNpc3RlbnQgd2l0aCBo
b3cgbGlzdHMgYXJlIGluaXRpYWxpemVkIGluIHRoZQpyZXN0IG9mIHRoZSBrZXJuZWwgY29kZSBi
YXNlLgoKVW5pZnkgdGhlIGxpc3QgdGVybWluYXRvciB0byBoYXZlIGEgc2luZ2xlIHNwYWNlIGJl
dHdlZW4gdGhlIGJyYWNrZXRzIGFuZApubyB0cmFpbGluZyBjb21tYS4KClNpZ25lZC1vZmYtYnk6
IFBhd2VsIFphbGV3c2tpIDxwemFsZXdza2lAdGhlZ29vZHBlbmd1aW4uY28udWs+CkFja2VkLWJ5
OiBVd2UgS2xlaW5lLUvDtm5pZyA8dS5rbGVpbmUta29lbmlnQGJheWxpYnJlLmNvbT4KLS0tCiBk
cml2ZXJzL210ZC9tYXBzL3Bpc21vLmMgfCA0ICsrLS0KIDEgZmlsZSBjaGFuZ2VkLCAyIGluc2Vy
dGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZHJpdmVycy9tdGQvbWFwcy9w
aXNtby5jIGIvZHJpdmVycy9tdGQvbWFwcy9waXNtby5jCmluZGV4IGIwMzEwZmRkY2FhMy4uYmFi
YjZkMzY3NjIzIDEwMDY0NAotLS0gYS9kcml2ZXJzL210ZC9tYXBzL3Bpc21vLmMKKysrIGIvZHJp
dmVycy9tdGQvbWFwcy9waXNtby5jCkBAIC0yNTAsOCArMjUwLDggQEAgc3RhdGljIGludCBwaXNt
b19wcm9iZShzdHJ1Y3QgaTJjX2NsaWVudCAqY2xpZW50KQogfQogCiBzdGF0aWMgY29uc3Qgc3Ry
dWN0IGkyY19kZXZpY2VfaWQgcGlzbW9faWRbXSA9IHsKLQl7ICJwaXNtbyIgfSwKLQl7IH0sCisJ
eyAubmFtZSA9ICJwaXNtbyIgfSwKKwl7IH0KIH07CiBNT0RVTEVfREVWSUNFX1RBQkxFKGkyYywg
cGlzbW9faWQpOwogCgotLSAKMi41My4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkxpbnV4IE1URCBkaXNjdXNzaW9uIG1haWxpbmcgbGlz
dApodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LW10ZC8K
