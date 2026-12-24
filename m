Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2F47606A33A
	for <linux-mtd@archiver.kernel.org>; Thu, 24 Dec 2026 10:24:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nJ7dJuL6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=jNaUqakU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JMHXdVxgnShBrw3BToQoijK1rBKbwR5cC/8KtsaIgM4=; b=nJ7dJuL6DmUwljXn9/uZesEyRr
	XdytraOYn5Qiy41+795DpZNuHN1E0C/FoiTNnKUWnzUc20szI/iE+BmbhAsS11QfFsfSQMNixraDp
	BLPTFzBAPBejQX/an0+yxXuf115FuNmyczrUdAF3OyATjD8t1io6WPz/LLS3t/mwhB2g26+nDrP1n
	AJScOhJ2Nr2uQaKdwB1C66YGkjGVrOUfNR8OGSRJr/OICP7XvHHQDK7ajboQxsxo6KODojAbWBMK8
	2eBCGQmjOmdLtV0MVA0r1DwJUtnxIVCvrk/2Z2b94AlwCKpTthCA+an32wL759y0fEI09xIiKXv4l
	XxZaliQg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfzt-0000000EstD-0N8d;
	Thu, 24 Dec 2026 10:24:33 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgfzq-0000000Esrg-3owx
	for linux-mtd@lists.infradead.org;
	Thu, 24 Dec 2026 10:24:32 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 5C083C0D603;
	Thu, 24 Dec 2026 10:24:25 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0C8B8604ED;
	Thu, 24 Dec 2026 10:24:26 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 23807103C0F75;
	Thu, 24 Dec 2026 11:24:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798107863; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=uL73P5K2Y4Fa6DiklIwMM7onPQ2BPIWI27gJVJIZ9/I=;
	b=jNaUqakUhovHgyI/szOzNrFSDdWKrBMQI0pG8IR7+BbYLaZSlQyCSN82OYAZXHWFJkuJJ8
	5Qt7GNpHbTertmKeoviH3smz9MceVkz9r+ipEzcO0dRv3zfKqRYbj3h7uVBG4HqYztxcTM
	YB/a8CMlTlijcOH8w38HmVQ8rucWmPr+9NWC0OFd2jI2NiCsjE8JBK1yIT3J3BMkHU7QRu
	sPr3fVxEGUPFnZOGUsLYSKGp4dVWVO9/fbdj2r/P9UEjy6Er6xOSCvV6Hpq7OjO5XGgKjO
	mWw4xUQkdpl97cTF3P3Wx3gZ9N7RJSSuQp1lTn+z/UMwmNVVM9NEzFQCfsRCMw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: <Takahiro.Kuwano@infineon.com>
Cc: <mwalle@kernel.org>,  <broonie@kernel.org>,  <liang.yang@amlogic.com>,
  <feng.chen@amlogic.com>,  <xianwei.zhao@amlogic.com>,  <han.xu@nxp.com>,
  <conor.dooley@microchip.com>,  <valentina.fernandezalanis@microchip.com>,
  <daire.mcnamara@microchip.com>,  <haibo.chen@nxp.com>,
  <jyanchou@realtek.com>,  <eleanor.lin@realtek.com>,
  <mcoquelin.stm32@gmail.com>,  <alexandre.torgue@foss.st.com>,
  <pratyush@kernel.org>,  <richard@nod.at>,  <vigneshr@ti.com>,
  <tudor.ambarus@linaro.org>,  <rostedt@goodmis.org>,
  <mhiramat@kernel.org>,  <mathieu.desnoyers@efficios.com>,
  <nicolas.ferre@microchip.com>,  <alexandre.belloni@bootlin.com>,
  <claudiu.beznea@tuxon.dev>,  <matthias.bgg@gmail.com>,
  <angelogioacchino.delregno@collabora.com>,  <yogeshgaur.83@gmail.com>,
  <chris.packham@alliedtelesis.co.nz>,  <j.neuschaefer@gmx.net>,
  <michal.simek@amd.com>,  <thomas.petazzoni@bootlin.com>,
  <alvinzhou@mxic.com.tw>,  <chengminglin@mxic.com.tw>,
  <linux-spi@vger.kernel.org>,  <linux-kernel@vger.kernel.org>,
  <linux-amlogic@lists.infradead.org>,  <imx@lists.linux.dev>,
  <linux-riscv@lists.infradead.org>,
  <linux-stm32@st-md-mailman.stormreply.com>,
  <linux-arm-kernel@lists.infradead.org>,  <linux-mtd@lists.infradead.org>,
  <linux-trace-kernel@vger.kernel.org>,
  <linux-mediatek@lists.infradead.org>,  <openbmc@lists.ozlabs.org>
Subject: Re: [PATCH RFC v2 00/35] spi: spi-mem: Express the dummy phase
 using cycles when relevant
In-Reply-To: <MA9PR03MB6724383B85555A20BB0A3B54A19326A@MA9PR03MB672438.eurprd03.prod.outlook.com>
	(Takahiro Kuwano's message of "Thu, 24 Dec 2026 09:17:37 +0000")
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
	<DNNQUB3190DU.YL4SFPAJ2L4Z@kernel.org> <87qzffaqit.fsf@bootlin.com>
	<DNNRP55XDJQT.WUB3Z2UN2OVW@kernel.org> <87ld5mc329.fsf@bootlin.com>
	<DNNY8STV3M9W.7BO68LKN6R56@kernel.org> <87a4m2bl37.fsf@bootlin.com>
	<MA9PR03MB6724383B85555A20BB0A3B54A19326A@MA9PR03MB672438.eurprd03.prod.outlook.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 24 Dec 2026 11:24:03 +0100
Message-ID: <874ic3564c.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_022431_090532_48011225 
X-CRM114-Status: GOOD (  11.80  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-5.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


>> >>>>> That being said, there is another angle to this: mode bits. At the
>> >>>>> moment, spi-nor just conflate both phases into the dummy phase,
>> >>>>> assuming they are only used for xip, which we don't support or ever
>> >>>>> intent to support. *But* the jedec standard says the controller
>> >>>>> shall tristate their output during dummy cycles, so they are not
>> >>>>> just wait states but also a turnaround time for bidirectional signal
>> >>>>> lines (so you don't have two drivers on one signal line). So if a
>> >>>>> controller will tristate it's output the (conflated) mode bits might
>> >>>>> sample as random values. Thus I think we must not conflate the mode
>> >>>>> cycles and the dummy cycles. During mode cycles the controller has
>> >>>>> to drive a known value on the bus; that is also what the standard
>
> Yes, this is a known issue. During 1-4-4 read, if the last 4 address
> bits match with the pattern, the device enters continuous mode [1].

Aouch.

This would require a lot more than just identifying the mode bits. It
requires a buffer attached to the dummy operation or, as hinted on the
wepage, 16 byte aligned reads (which is mostly fine in Linux I guess).

I will have a look this afternoon, I saw the Cadence xspi also seems to
support mode bits. We will see if I can do something useful with it.

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
