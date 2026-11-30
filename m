Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7A5F606A33B
	for <linux-mtd@archiver.kernel.org>; Mon, 30 Nov 2026 12:58:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YAjlHYZ1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=J1V63MvQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fHp1FusuIbj+1xmBM5VE/XmtoF6NNMQQdotqLMDkHpE=; b=YAjlHYZ13Hgy4y0Ittxaw8M+2A
	HLPH45btOiVwL1GgLBKzamdO38ZYpF0z/sIxkbTVNzXkZjP6P3etrl+NL7IZj4Xl9oPaIQx8PdfnP
	YYNwtGdnGC985xDdv+J/+RtsYmgfvhKApgS1DgYPmsTMQA0Q0s/oDD5CcLwU/fSV3vDsQtOUKTu9a
	fNQgb4gn1FW/RDoTDZgw6kyGbGNO7pOOZLNI5wsuAEeMxPJ6evP27Z48qRaa5F7Y4SecnXTPVkpxa
	R3LLtzDnFNWhmejIqRVyXoi96LPgfIuY38yMNkEhUlnzdxt7sA278pXCJjJaniKwiloNDaa6piont
	Ctlgup5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0xq-00000004agO-1ISf;
	Mon, 30 Nov 2026 12:58:38 +0000
Received: from mail-qv1-xf35.google.com ([2607:f8b0:4864:20::f35])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY0wx-00000004aGk-1R4l
	for linux-mtd@lists.infradead.org;
	Mon, 30 Nov 2026 12:57:53 +0000
Received: by mail-qv1-xf35.google.com with SMTP id 6a1803df08f44-9213f004a14so137097886d6.3
        for <linux-mtd@lists.infradead.org>; Mon, 30 Nov 2026 04:57:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796043462; cv=none;
        d=google.com; s=arc-20260327;
        b=BC7Z6nlcsYN3o94Cy+2K28nHBF3pEwvRmxcD9GaMP+BZkeMxOPukaFxoRomMtn26NM
         iXwyjIRgratq5WqW+ZHspQwkhpJ+EjfTT5uu/Hc4dE2GpkjWt2ve5VQUtmnwATADK5eo
         sByHgizzvM6QhUuv2rPeP2HT8XqGlWPHjucnJwPaHHn9Nv6d1kUoARdmQNgCbGo0D1uk
         grAWjVv4d67crI8+AGrgEYxxpAswnzO4106KDpNW8YQ4UpLPHebhWqpeytuG6IL0Wp7a
         h1B4c8BZUvRGui5O9J+aT6C9DeQmmZibCcMAesm0UlJBYbIgMKIPeJ62MTeZK7BR3zuh
         1ZwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=YJg9F6H2ay73Udff2CQwnSh3MRlBU9xqcOvKh4zq5eY=;
        fh=kG/eo7C9QDW57Mkwq6iKmZuSqjR56ECKlN9OwgW0oww=;
        b=k23B40NbjJSQgIvSpRUU6qrsy6ljK5B+wsMltB1yHHfvOjq23SNKH5zip7CbGBMXWH
         x5668Mq/XzT+HFrUTGMKq31WMDh4NvlXffxC51YOYmYlOaDBb9P9FuLFyFiL2EjXSn6x
         svtPEaGrrLfRDfh5njEgVtr6OZO9SdYHoCg3JBM3lc757k2s17MiYvit5GTa1N3vb+aD
         gTuTEq/9opxjettsatugzn8CWXmdQzI4FTmP4PBT3t2rm3zVO/iJOM0KnDgxtEUTfy6f
         Po31oR4vPCclU6wIelk/cbCy/Vl1Bvt4fIW6Q7RMqdGJyuYSYwH2yYWz8rXKwhHSqNL1
         /48A==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thegoodpenguin-co-uk.20260707.gappssmtp.com; s=20260707; t=1796043462; x=1796648262; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YJg9F6H2ay73Udff2CQwnSh3MRlBU9xqcOvKh4zq5eY=;
        b=J1V63MvQp69cf3ZCBu9y3F2nz6/9O6CAjsTo2JjP+Fm41GjmC7Ux8KggT7HGzuD3CY
         ZNdfb54xdUkQmYN/wiYNs0RtFxjp046VlW1fxS45Kt2MKTKnttypA4+6MkLVknfrD//Q
         9xMqf0+ehXMv+JgDtrv1fyVABG9ClqcRLKEffVtK/COn98JDJpGSiRHv3oGG8zI7TRcf
         TWXpnGnzbBA/UXfNSPaa27o42CX8nAB6WLVys3x4IGZb3QBLDFk6YjixboZOs0cH5TwX
         VdtzKfdO3DFLLDN+bgbGYSV0ZSNbWKN7Rfh9tBN3eUU12aKQ7rw0hOd/3IPteJEAelpT
         MJ+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043462; x=1796648262;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YJg9F6H2ay73Udff2CQwnSh3MRlBU9xqcOvKh4zq5eY=;
        b=p0MYJKX2kk9F95hvD161I6+ucALgsA9usOjY/E88PTv8MbcmQuNW2ZiaVKidjcHDoW
         YqIyabkFsQKTSMBF2ko76Hkgiq0ioE5uAnTyPwqG+ilGBeLOjz/bhYUccFwTHw8xA52F
         bQhZteyzIZIrXUe7itoNmzjZd/WiVnPIrC0vP+EvG+P+HtuRd83nbHpEISf5gP9s/mgg
         n5GGN790l6v0XxbzRrXLFY4ADkQVRkrJ1lsi16vr7eUkcuziCIzBxQdiup9ZYGn94CPn
         Y2QlxUjQczFjgeuSzYHZ5wvEWJUW5sZkSdl9YeZnkUT1ztX7Og6Yqd19A/7Wrb9DNRO6
         odYQ==
X-Forwarded-Encrypted: i=1; AL+hErEYSc4ccJcJGzUSJ4qbx4voY1bSkKPNVzt/X2gOOFC9lldFt9557MpSq5035zk2wZpaWWhEXX5JnLU=@lists.infradead.org
X-Gm-Message-State: APuU4Z+3byUY47HuQYYVw1RGjRhZlfyuGpfyXfusRYXAF39d/UpzhONd
	WVP6MI2dVLIrO88B407BsWYk6cq90AKFUZqPBusLBuWWhR8NkVjI1l2olyaZeHV7m1JuEoc8cRi
	JvDg5v3C38kkmzcsfMyI0jK+eUFyFYi5s9l3dorZsow==
X-Gm-Gg: AZFdTZch62NOWHfn1jYPoTQw9g/x7cK2uwkOHmUNvswZqdUnTUB5XpUp2HL8/SKhoBr
	q+H67RixSrarLgBonStnZl0VyfcI+4hZF6w6xu4zPFG5a8I/+W2f6AlNsBkpbDkbclD6DNkIKSI
	wTLnrtPFsJ+VA4mNUe8iFtHnqRuk+2UPSCJHrsyqMznVRl7VAuN+iqyYnK1TKyDedTxzkNrp2Lf
	Xa2NzwwlkyketqZBSyZ75yqxTgClkBMnELuaDbd8MGMDLON+mTJZvNxLeBxYT5tVVy66sV3LfV3
	6ZwbmjWSa8YVHy9t2d/+AS6JZC8+RyS8QGlio3ZtcmCWzBy/LjBBX5E+VNgtvFUcOVk/j7xX/oa
	GUtjrB19RXB8Roo59OZOB8eCvRSBys5yJ75QQOmqHSP8opgJlj8mUOtAvZ3zQqgZJLNMXZa3tFX
	N/LZpNFpNU08sjlprlfmwT+7F8B606sTg=
X-Received: by 2002:a05:6214:3a83:b0:921:30d0:14c1 with SMTP id
 6a1803df08f44-92134a5d8b5mr642493416d6.28.1796043461809; Mon, 30 Nov 2026
 04:57:41 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261125-acpi-mtd-v1-0-42ad2f645bee@thegoodpenguin.co.uk>
 <20261125-acpi-mtd-v1-2-42ad2f645bee@thegoodpenguin.co.uk> <DN8E7IDQ3FMA.C1F6Q88WCQJV@kernel.org>
In-Reply-To: <DN8E7IDQ3FMA.C1F6Q88WCQJV@kernel.org>
From: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Date: Mon, 30 Nov 2026 12:57:30 +0000
X-Gm-Features: Aa3M54oukolaST3QxU3isSbw9kbduP0DGCi_etP6gp1oqynrtkV2EP5aXXJAc6M
Message-ID: <CAA6zWZL4eO4cyyi6M2eEyuqaae7EaOSiiw3RLv_rW4j-t5vJag@mail.gmail.com>
Subject: Re: [PATCH 02/10] mtd: spi-nor: Use named initializers for spi_device_id
To: Michael Walle <mwalle@kernel.org>
Cc: Miquel Raynal <miquel.raynal@bootlin.com>, Richard Weinberger <richard@nod.at>, 
	Vignesh Raghavendra <vigneshr@ti.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Takahiro Kuwano <takahiro.kuwano@infineon.com>, Vladimir Zapolskiy <vz@mleia.com>, 
	Robert Jarzmik <robert.jarzmik@free.fr>, Alexander Usyskin <alexander.usyskin@intel.com>, 
	Joern Engel <joern@lazybastard.org>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, Michal Simek <michal.simek@amd.com>, 
	Nicolas Ferre <nicolas.ferre@microchip.com>, 
	Alexandre Belloni <alexandre.belloni@bootlin.com>, Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
	Brian Norris <computersforpeace@gmail.com>, Kamal Dasu <kamal.dasu@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	William Zhang <william.zhang@broadcom.com>, Anand Gore <anand.gore@broadcom.com>, 
	Kursad Oney <kursad.oney@broadcom.com>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>, Han Xu <han.xu@nxp.com>, 
	Paul Cercueil <paul@crapouillou.net>, Harvey Hunt <harveyhuntnexus@gmail.com>, 
	Keguang Zhang <keguang.zhang@gmail.com>, Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>, 
	Liang Yang <liang.yang@amlogic.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, Manivannan Sadhasivam <mani@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, Stefan Agner <stefan@agner.ch>, Lucas Stach <dev@lynxeye.de>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Linus Walleij <linusw@kernel.org>, 
	Kyungmin Park <kyungmin.park@samsung.com>, linux-mtd@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org, 
	imx@lists.linux.dev, linux-mips@vger.kernel.org, 
	linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, linux-arm-msm@vger.kernel.org, 
	linux-rockchip@lists.infradead.org, linux-stm32@st-md-mailman.stormreply.com, 
	linux-sunxi@lists.linux.dev, linux-tegra@vger.kernel.org, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_045743_411565_5C04F5F9 
X-CRM114-Status: GOOD (  12.88  )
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Honestly, this is old legacy code and it's not expected that there
> will be any new entries. And I'm not sure this improves readability.
> Since they don't use the data pointers, this is not really needed
> for the conversion, correct?
Yes, that's correct. This patch is not crucial to complete the task
outlined in the cover letter; it's more for completeness to align with
other arrays and can be dropped. I do think it improved readability
but I do not really care if it goes in or not.

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
