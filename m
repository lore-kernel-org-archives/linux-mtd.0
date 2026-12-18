Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B617606A32E
	for <linux-mtd@archiver.kernel.org>; Fri, 18 Dec 2026 16:38:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YTT+yvty;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=QieJ8Mkc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DLqO09BbrAjQmWl9sbkJgVfPUq8Ujz3aE0L12ZKqlQY=; b=YTT+yvtynj/UR3pDGKWVZ3tkkJ
	QRfzhepRYv4t4Bo/eTAm/2PV6vEpLSE+Ji/gX0rbJitJsNqN18QUOzbO/rvwL0DX34uAVnVq3EaJP
	tfbZ5A5QFdUKPU2lJCbM9YAwx/r/9H99abXHmpIFBSMoQdELfC+UoOzftykoeHusGFN3gVivEF3mT
	St3zJzJGWtQsx/CADpgdfShw/KZt45JR2yZX/pn86zho61DYy9d3G11asEBc/NAuoeIAQDBKAEHP7
	gTgnfnlCfmw1ctL+ohq63J2EtRaVZYGt5WGJEjlj7DuGM0ip6IiFrzH2lBMu6Cz+yemuDXSRX06sg
	DSlUTlYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeays-000000039tO-3M4O;
	Fri, 18 Dec 2026 16:38:54 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeayk-000000039oi-0zHp;
	Fri, 18 Dec 2026 16:38:51 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 2089B1A1B15;
	Fri, 18 Dec 2026 16:38:43 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id DE74B6044E;
	Fri, 18 Dec 2026 16:38:42 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D93A9103C1ABE;
	Fri, 18 Dec 2026 17:38:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797611916; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 in-reply-to:references; bh=8zWBDd8wFY88C84V6rwppxleB1Kypup8J+FE6htg5NQ=;
	b=QieJ8MkcOj1xy+ZrLybdmIdnPWsX4O81utalpHoFlb9/zXKwAXCuf8guhpqx/xzwkH7QXr
	KSptXs5bqYlEcPm/2eOeAHKtkbsahTPg068GvuMlIA9DwNSwhDIhexlxUQ0/xVoum9APa/
	LBknN4n9gCCtOI8Gso2ByWuNVEtWu9sR6VeJrDKFxBcjJxuOeFd5WxIdN4htUVHbuqxQVg
	brYnfJMkvhRP8f/y9Sy8S/+YtHZiVhS2W/jX/tOwZZ2XVk3zsNQBjKKpizRyj6Id0qF6H1
	d5FBakU1X972ObT4W9DRuQ7yk5/XKKDKuWw1tJB8uPXvaRFu2IXp0sIWZdKj4A==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: "Michael Walle" <mwalle@kernel.org>
Cc: "Mark Brown" <broonie@kernel.org>,  "Liang Yang"
 <liang.yang@amlogic.com>,  "Feng Chen" <feng.chen@amlogic.com>,  "Xianwei
 Zhao" <xianwei.zhao@amlogic.com>,  "Han Xu" <han.xu@nxp.com>,  "Conor
 Dooley" <conor.dooley@microchip.com>,  "Valentina Fernandez"
 <valentina.fernandezalanis@microchip.com>,  "Daire McNamara"
 <daire.mcnamara@microchip.com>,  "Haibo Chen" <haibo.chen@nxp.com>,  "Jyan
 Chou" <jyanchou@realtek.com>,  "Yu-Chun Lin" <eleanor.lin@realtek.com>,
  "Maxime Coquelin" <mcoquelin.stm32@gmail.com>,  "Alexandre Torgue"
 <alexandre.torgue@foss.st.com>,  "Pratyush Yadav" <pratyush@kernel.org>,
  "Takahiro Kuwano" <takahiro.kuwano@infineon.com>,  "Richard Weinberger"
 <richard@nod.at>,  "Vignesh Raghavendra" <vigneshr@ti.com>,  "Tudor
 Ambarus" <tudor.ambarus@linaro.org>,  "Steven Rostedt"
 <rostedt@goodmis.org>,  "Masami Hiramatsu" <mhiramat@kernel.org>,
  "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>,  "Nicolas Ferre"
 <nicolas.ferre@microchip.com>,  "Alexandre Belloni"
 <alexandre.belloni@bootlin.com>,  "Claudiu Beznea"
 <claudiu.beznea@tuxon.dev>,  "Matthias Brugger" <matthias.bgg@gmail.com>,
  "AngeloGioacchino Del Regno" <angelogioacchino.delregno@collabora.com>,
  "Yogesh Gaur" <yogeshgaur.83@gmail.com>,  "Chris Packham"
 <chris.packham@alliedtelesis.co.nz>,  Jonathan =?utf-8?Q?Neusch=C3=A4fer?=
 <j.neuschaefer@gmx.net>,  "Michal Simek" <michal.simek@amd.com>,  "Thomas
 Petazzoni" <thomas.petazzoni@bootlin.com>,  "Alvin Zhou"
 <alvinzhou@mxic.com.tw>,  "Cheng Ming Lin" <chengminglin@mxic.com.tw>,
  <linux-spi@vger.kernel.org>,  <linux-kernel@vger.kernel.org>,
  <linux-amlogic@lists.infradead.org>,  <imx@lists.linux.dev>,
  <linux-riscv@lists.infradead.org>,
  <linux-stm32@st-md-mailman.stormreply.com>,
  <linux-arm-kernel@lists.infradead.org>,  <linux-mtd@lists.infradead.org>,
  <linux-trace-kernel@vger.kernel.org>,
  <linux-mediatek@lists.infradead.org>,  <openbmc@lists.ozlabs.org>
Subject: Re: [PATCH RFC v2 00/35] spi: spi-mem: Express the dummy phase
 using cycles when relevant
In-Reply-To: <DNNY8STV3M9W.7BO68LKN6R56@kernel.org> (Michael Walle's message
	of "Fri, 18 Dec 2026 16:04:40 +0100")
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
	<DNNQUB3190DU.YL4SFPAJ2L4Z@kernel.org> <87qzffaqit.fsf@bootlin.com>
	<DNNRP55XDJQT.WUB3Z2UN2OVW@kernel.org> <87ld5mc329.fsf@bootlin.com>
	<DNNY8STV3M9W.7BO68LKN6R56@kernel.org>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Fri, 18 Dec 2026 17:38:20 +0100
Message-ID: <87a4m2bl37.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_083846_425871_ADF0F1B2 
X-CRM114-Status: GOOD (  25.63  )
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
X-Spam-Status: No, score=-5.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 18/12/2026 at 16:04:40 +01, "Michael Walle" <mwalle@kernel.org> wrote:

> On Fri Dec 18, 2026 at 11:10 AM CET, Miquel Raynal wrote:
>> On 18/12/2026 at 10:56:53 +01, "Michael Walle" <mwalle@kernel.org> wrote:
>>
>>> On Fri Dec 18, 2026 at 10:26 AM CET, Miquel Raynal wrote:
>>>>> That being said, there is another angle to this: mode bits. At the
>>>>> moment, spi-nor just conflate both phases into the dummy phase,
>>>>> assuming they are only used for xip, which we don't support or ever
>>>>> intent to support. *But* the jedec standard says the controller
>>>>> shall tristate their output during dummy cycles, so they are not
>>>>> just wait states but also a turnaround time for bidirectional signal
>>>>> lines (so you don't have two drivers on one signal line). So if a
>>>>> controller will tristate it's output the (conflated) mode bits might
>>>>> sample as random values. Thus I think we must not conflate the mode
>>>>> cycles and the dummy cycles. During mode cycles the controller has
>>>>> to drive a known value on the bus; that is also what the standard
>>>>> says. If you prepare such a large series, I think it makes sense to
>>>>> then have both a ncycles for dummy and ncycles for the mode. For
>>>>> both, buswidth and dtr should be ignored. If I read the standard
>>>>> correct, it assumes the mode bit width follows the bit width of the
>>>>> address phase.
>>>>
>>>> There are no users of those mode bits, so I didn't plan to describe use
>>>> them. But if we ever have such a need, the conversion will be much
>>>> easier than today. I am also not aware of any mode bits in SPI NAND at
>>>> this stage.
>>>
>>> Even if there are no users of the mode bits, they actively has to be
>>> driven as either 0 or 1. While during the dummy cycles the IO lines
>>> has to be tristate. Yes, we probably don't do this today either -
>>> maybe some controllers do some magic - but that doesn't mean it is
>>> correct. Thus we need do distinguish between the dummy cycles and
>>> the mode cycles.
>>
>> Yes, but maybe not now? I honestly don't think controllers today make
>> any use of it, because it is too easy to just turn the lines tristate
>> sometimes during the dummy phase. If we ever need this, we can add a
>> spi-mem capability 'mode-bits' and add a second field 'nmodes' next to
>> 'ncycles' in the dummy structure and fill those fields based on SPI NOR
>> SFDP data.
>>
>> But at this stage I would like to spare myself the need to think about
>> those other possible use cases. It's already quite complex to stop using
>> bytes, bus width and DTR information everywhere without breaking all
>> those controller drivers. Let's not extend this 70-patch series with a
>> feature nobody uses today?
>
> If I look at the NXP fspi driver (just because I know that driver),
> I see that it's actually wrong and it uses the dummy bits for
> everything. Honestly, not surprising as there are no mode cycles
> available. I don't expect you to fix all the drivers, but at least
> lay the ground work so that drivers can be fixed. I.e. split the
> dummy cycles into dummy cycles and mode cycles. The spi-nor already
> reads that from SFDP.

Can you show me how to use those mode bits in the fspi driver? If you
can give me a diff that can be applied and writes nmodes and ndummy cycles
to the correct fields, I'll have a look. Don't bother about the external
details, just assume you get those two u8 variables as part of the
op->dummy structure, show me how you would use them.

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
