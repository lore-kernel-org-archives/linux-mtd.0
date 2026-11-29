Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D321606A323
	for <linux-mtd@archiver.kernel.org>; Sun, 29 Nov 2026 19:55:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W0lxFAPZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=alliedtelesis.co.nz header.i=@alliedtelesis.co.nz header.a=rsa-sha256 header.s=mail181024 header.b=o8dEP0kp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Content-ID:In-Reply-To:
	References:Message-ID:Date:Subject:CC:To:From:Reply-To:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YzhafIZYponufPnTR/tiGr174WvJTdtzZJbhvqXBl0Q=; b=W0lxFAPZ6qXDOENi/5UwwhbTVg
	QjU5fPl/IaSjM2J/TF5u9RiPeXy165IF26xGhpaGCBbemIFATM7Jh8libfCpbzWj9rJrUhoJLkOAJ
	+QN2UTVQpwyMaFqqMLaZTLM9rKlY6wd9WsYE0ZTnNfnLLpGWyRds2JlKMjWcZ+d5PCT2PE7WQXK6j
	P7TUocaMXe+QDoUNXCcALKram8dZYqUKiOm1OhiMvqJyxRNVD9RMIR+Zv32FB2xm7aA2OXfJipeuf
	a6GK4jDBq3HycQorFjl8EM78g7FRQjTX+FNFn69+0neUWkEsEC8kz/4F9aIUWLl3a8A3H6iNI4ekS
	MZlj4d2Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXkzJ-00000002QVM-130P;
	Sun, 29 Nov 2026 19:55:05 +0000
Received: from gate2.alliedtelesis.co.nz ([2001:df5:b000:5::4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXkzG-00000002QTo-1DQB
	for linux-mtd@lists.infradead.org;
	Sun, 29 Nov 2026 19:55:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alliedtelesis.co.nz;
	s=mail181024; t=1795982091;
	bh=XyxU8rnsRTziLXeqmndNaFLkvFp9fECpX3JgjxUrIWM=;
	h=From:To:CC:Subject:Date:References:In-Reply-To:From;
	b=o8dEP0kpD/DQ1FxNSJA+mvnVZWWHYm8sVGQXVPhsBJBgO1c9+jwFllIymrg03pxX2
	 8M/qrKM91pNHScKWdfVdDdSOWU3aQPyRWsO/1ez3q2us/0D7CVdAFnI2GgTG36Rsdb
	 qlBjHxma4h0ljQfzLruGFOiZCA+aVthNnDYXk5zoQ5jeZZuYbMHiOUARLsWP3lEaoI
	 pTir583xCTPP+sXp4bH9ijG4KAOFn4CurP+srf2rYqRPzGe2k5228XgaPC1RnwRjY4
	 H9FFkh6AiyVEG0IHt8psShjgGCtrziGroTUNicEtl/u8Q1fRaxoegFFCc97vu79f0Y
	 RidKdtMQbnKmw==
Received: from svr-chch-seg1.atlnz.lc (mmarshal3.atlnz.lc [10.32.18.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(Client did not present a certificate)
	by gate2.alliedtelesis.co.nz (Postfix) with ESMTPS id 3A87F2C056D;
	Mon, 30 Nov 2026 08:54:51 +1300 (NZDT)
Received: from svr-chch-ex2.atlnz.lc (Not Verified[2001:df5:b000:bc8::76]) by svr-chch-seg1.atlnz.lc with Trustwave SEG (v8,2,6,11305)
	id <B6b0c830a0000>; Mon, 30 Nov 2026 08:54:50 +1300
Received: from svr-chch-ex2.atlnz.lc (2001:df5:b000:bc8::76) by
 svr-chch-ex2.atlnz.lc (2001:df5:b000:bc8::76) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 08:54:50 +1300
Received: from svr-chch-ex2.atlnz.lc ([fe80::a9eb:c9b7:8b52:9567]) by
 svr-chch-ex2.atlnz.lc ([fe80::a9eb:c9b7:8b52:9567%15]) with mapi id
 15.02.2562.057; Mon, 30 Nov 2026 08:54:50 +1300
From: Chris Packham <Chris.Packham@alliedtelesis.co.nz>
To: Miquel Raynal <miquel.raynal@bootlin.com>, Mark Brown
	<broonie@kernel.org>, Liang Yang <liang.yang@amlogic.com>, Feng Chen
	<feng.chen@amlogic.com>, Xianwei Zhao <xianwei.zhao@amlogic.com>, Han Xu
	<han.xu@nxp.com>, Conor Dooley <conor.dooley@microchip.com>, "Valentina
 Fernandez" <valentina.fernandezalanis@microchip.com>, Daire McNamara
	<daire.mcnamara@microchip.com>, Haibo Chen <haibo.chen@nxp.com>, Jyan Chou
	<jyanchou@realtek.com>, Yu-Chun Lin <eleanor.lin@realtek.com>, "Maxime
 Coquelin" <mcoquelin.stm32@gmail.com>, Alexandre Torgue
	<alexandre.torgue@foss.st.com>, Pratyush Yadav <pratyush@kernel.org>,
	"Michael Walle" <mwalle@kernel.org>, Takahiro Kuwano
	<takahiro.kuwano@infineon.com>, Richard Weinberger <richard@nod.at>, Vignesh
 Raghavendra <vigneshr@ti.com>, Tudor Ambarus <tudor.ambarus@linaro.org>,
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>,
	"Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>, Nicolas Ferre
	<nicolas.ferre@microchip.com>, Alexandre Belloni
	<alexandre.belloni@bootlin.com>, Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>, Yogesh Gaur
	<yogeshgaur.83@gmail.com>, =?utf-8?B?Sm9uYXRoYW4gTmV1c2Now6RmZXI=?=
	<j.neuschaefer@gmx.net>, Michal Simek <michal.simek@amd.com>
CC: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, Alvin Zhou
	<alvinzhou@mxic.com.tw>, Cheng Ming Lin <chengminglin@mxic.com.tw>,
	"linux-spi@vger.kernel.org" <linux-spi@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"linux-amlogic@lists.infradead.org" <linux-amlogic@lists.infradead.org>,
	"imx@lists.linux.dev" <imx@lists.linux.dev>,
	"linux-riscv@lists.infradead.org" <linux-riscv@lists.infradead.org>,
	"linux-stm32@st-md-mailman.stormreply.com"
	<linux-stm32@st-md-mailman.stormreply.com>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-mtd@lists.infradead.org"
	<linux-mtd@lists.infradead.org>, "linux-trace-kernel@vger.kernel.org"
	<linux-trace-kernel@vger.kernel.org>, "linux-mediatek@lists.infradead.org"
	<linux-mediatek@lists.infradead.org>, "openbmc@lists.ozlabs.org"
	<openbmc@lists.ozlabs.org>
Subject: Re: [PATCH RFC v2 23/35] spi: realtek-rtl-snand: Drop redundant check
Thread-Topic: [PATCH RFC v2 23/35] spi: realtek-rtl-snand: Drop redundant
 check
Thread-Index: AQHdfntO5zWrX1uk50u48O4I3Qyo+bdEoBcA
Date: Sun, 29 Nov 2026 19:54:50 +0000
Message-ID: <63409a27-5ee9-4fe4-8ce1-8c46cc62e23b@alliedtelesis.co.nz>
References: <20261127-macronix-upstreaming-spi-mem-cycles-v2-0-5c93f5e5d630@bootlin.com>
 <20261127-macronix-upstreaming-spi-mem-cycles-v2-23-5c93f5e5d630@bootlin.com>
In-Reply-To: <20261127-macronix-upstreaming-spi-mem-cycles-v2-23-5c93f5e5d630@bootlin.com>
Accept-Language: en-NZ, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Content-ID: <ED466D67A0E5DF43B5D0EB3793C5CA8E@alliedtelesis.co.nz>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-SEG-SpamProfiler-Analysis: v=2.4 cv=Hs/VGFTS c=1 sm=1 tr=0 ts=6b0c830a a=Xf/6aR1Nyvzi7BryhOrcLQ==:117 a=xqWC_Br6kY4A:10 a=drD7vYo3kbIA:10 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=P-IC7800AAAA:8 a=TN3tQTKVxuuONqAUpoAA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=d3PnA9EDa4IxuAV0gXij:22
X-SEG-SpamProfiler-Score: 0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_115502_836772_8209FACB 
X-CRM114-Status: GOOD (  15.74  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Miquel,

On 28/11/2026 03:22, Miquel Raynal wrote:
> The core already sanitizes the spi-mem operations, this check is
> redundant so let's drop it.
>
> Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
Reviewed-by: Chris Packham <chris.packham@alliedtelesis.co.nz>
> ---
>   drivers/spi/spi-realtek-rtl-snand.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/spi/spi-realtek-rtl-snand.c b/drivers/spi/spi-realtek-rtl-snand.c
> index 61fe54d8167a..e2394842800b 100644
> --- a/drivers/spi/spi-realtek-rtl-snand.c
> +++ b/drivers/spi/spi-realtek-rtl-snand.c
> @@ -54,7 +54,7 @@ static bool rtl_snand_supports_op(struct spi_mem *mem,
>   {
>   	if (!spi_mem_default_supports_op(mem, op))
>   		return false;
> -	if (op->cmd.nbytes != 1 || op->cmd.buswidth != 1)
> +	if (op->cmd.buswidth != 1)
>   		return false;
>   	return true;
>   }
>
______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
