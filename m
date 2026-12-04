Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E80AB606A32D
	for <linux-mtd@archiver.kernel.org>; Fri,  4 Dec 2026 14:12:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z1x4wyAR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Jaz6Y+ia
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Date:Cc:To:From:Subject:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yiFi5ozyCPr3fpkU8LfukpAxyTU/C0YsxtMloTOtmyE=; b=Z1x4wyARTflvnxSvdKNZmE3qKX
	wSOLV8FoWXd3cogRfTjBIyMh0b/AEua3U2vczwa6kMVmacAtQbYU3PZVvlGmwFr176LpBFzSjgQVr
	nWDsB29pXRCI3ndSDICRpRy/oWtm9DuwzIFWrhyld5g9JNI+bcXRqviLcM0uhyFok94OVQiO02Ecc
	fgeAGntMQfBQVkfM57krTcxvVyNBRWcM+rp8uvkm6sL1SQqS7DPgYUelf5z0mUWhiLNzcFGPfDxNS
	3s8uFISJ9w/HWs/KiaSh886FPt2OWa8K5M1fNhaxDjLS7SUr3Zq4G78KtTa8gN0NRrdcJjpA7xHDF
	5TZ0BR7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZU1p-00000000Xta-1SD9;
	Fri, 04 Dec 2026 14:12:49 +0000
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZU1d-00000000Xrg-0dRL
	for linux-mtd@lists.infradead.org;
	Fri, 04 Dec 2026 14:12:47 +0000
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::4e])
	(Authenticated sender: pza@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 71B472023F4;
	Fri, 04 Dec 2026 15:12:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796393551;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/4cBRCGeKpvS71d0s6+2LWK6Pya0zQnrjTDOzd6htoI=;
	b=Jaz6Y+iaoJgHdW9t8gXIotqsMmvxkTsRmW48Kr8gkWOc0S0A0Jc5deDEaDf33mZOtVi9VU
	jLW/fuMCTgUZ4hvbAPuvnnjBiHEc7M3EnhUcRIaZMtq2Fm7nkOWbuVPwRdcLtdK8wmHFGf
	9e6ukWqGcYtAmKHacgR7PZ+LcsSIHhME6GB+59xZN7TCFM+A4j3qkZ2tfKyfbcWUoEI9OV
	iCR06bhLQWzokDkZAcVkXrJRJU4B3nZdgGzjfQgi/x/BZFEcNUfcFLzEIysciDnVmb4DnH
	muHcpWaaAvIl9u756o8Pf/cujndDatASo5JsCjRDg1I5Qkc5xJzslbilLtkXlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796393551;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=/4cBRCGeKpvS71d0s6+2LWK6Pya0zQnrjTDOzd6htoI=;
	b=bPwW7sc4RBSKbteN/QATER5W+qkY3S38r63KyvRzYzkeQudrZixZrDmSYNfweT74tV/FKy
	2GLh7ntRAqiNshF3UTrlvbFMZPlWOmGKQixc+aWVrHr5JO2dfu1lmay2Dw4donf3d4iMRx
	9MNy61cJvvdYZbm9Q8yT2rlaXW8DVJA5Tdzn07yeD2o2y8gsOfUnbaVKUZ54KcNuDEpc7B
	MO/o+B5VqKQhATrtJ+zKP7rVZZi2j7vx0QEfW5er5DBDNZlvTci0Y9ndIBddDZ0OsM4Eh3
	FhlDpOhI4IeXFi6flQhRYK06Jfl9XFco76cjGRYrJfzflOIgWa9/NNdX0hIzhg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796393551; a=rsa-sha256;
	cv=none;
	b=WHecwsz9ZLY/6tFRtLYIFV6DNzFJ8we3lKIPWnEkhjvJDLZ/rCGcGI3y+jiz+Td8y68hsS
	KI6VpcK0fTY/fzWcWTkKHVjtZILUn4u73U+RftBdS12Fd6FQboaEiMxSrnj7TIy2DgZzb1
	dJHn97OEtm0/gKIL5jdFs/LQPQ6OMq/su3TB388meUKnywl3LWaZ0z05x1ZXZVpaFSkLXl
	5GxFy6GDLFop6Ivvngfyf3TrA6tpJHCw6ETcOd6MX2fhwPBYAPxXhbKDIhyqsC5iym5xnx
	4mHjgQxCu5OFB+FvxzykTpOnC7Uv4bRlvz7aZHXLFpfpQ8YhOvq4K7R4AkFrkg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
Message-ID: <379149174f8118ff0a85960727e26ed627338cc3.camel@pengutronix.de>
Subject: Re: [PATCH v8 3/4] mtd: rawnand: Add Cortina CS7542 controller
 support
From: Philipp Zabel <p.zabel@pengutronix.de>
To: filipp.dunsky@gmail.com, Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger
	 <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, Rob Herring
	 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
	 <conor+dt@kernel.org>
Cc: linux-mtd@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Fri, 04 Dec 2026 15:12:31 +0100
In-Reply-To: <20261204-b4-cs7542-nand-v8-3-bb068644f71f@gmail.com>
References: <20261204-b4-cs7542-nand-v8-0-bb068644f71f@gmail.com>
	 <20261204-b4-cs7542-nand-v8-3-bb068644f71f@gmail.com>
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_061245_304101_2BBEC1D5 
X-CRM114-Status: GOOD (  18.43  )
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
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fr, 2026-12-04 at 17:03 +0300, Fil Dunsky via B4 Relay wrote:
> From: Fil Dunsky <filipp.dunsky@gmail.com>
> 
> Add programmed-I/O support for the CS7542 NAND controller. Use the
> NAND operation parser to validate complete instructions and populate
> the native command, address and data registers. Transfer the requested
> bytes directly between the controller and the NAND core's buffer.
> 
> Reset the controller at probe and program its default asynchronous bus
> timing. Keep the AXI clock rate fixed while the timing is in use.
> Poll the controller and the NAND R/B pin with distinct timeouts.
> 
> Keep the existing 256-byte Hamming step and OOB layout used by Almond+.
> Disable the on-host Hamming and BCH engines for software ECC and for
> raw NAND operations. The initial driver supports one 8-bit target on
> either of the two hardware chip selects.
> 
> The flash controller is fixed. An open MTD device pins its module, but
> sysfs unbind bypasses that reference and can release the live
> controller state. Suppress manual bind/unbind until the MTD devices
> can be detached safely.
> 
> Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
> ---
>  drivers/mtd/nand/raw/Kconfig       |  11 +
>  drivers/mtd/nand/raw/Makefile      |   1 +
>  drivers/mtd/nand/raw/cs752x_nand.c | 756 +++++++++++++++++++++++++++++++++++++
>  3 files changed, 768 insertions(+)
> 
[...]
> diff --git a/drivers/mtd/nand/raw/cs752x_nand.c b/drivers/mtd/nand/raw/cs752x_nand.c
> new file mode 100644
> index 000000000..690067b9b
> --- /dev/null
> +++ b/drivers/mtd/nand/raw/cs752x_nand.c
> @@ -0,0 +1,756 @@
[...]
> +static int cs752x_nand_probe(struct platform_device *pdev)
> +{
[...]
> +	reset = devm_reset_control_get_optional_exclusive(dev, NULL);

The dt-binding calls this reset "shared", but here we request exclusive
access, which is correct?

> +	if (IS_ERR(reset))
> +		return dev_err_probe(dev, PTR_ERR(reset), "flash reset\n");
> +
> +	if (reset) {
> +		err = reset_control_assert(reset);
> +		if (err)
> +			return dev_err_probe(dev, err, "assert flash reset\n");
> +
> +		udelay(2);
> +		err = reset_control_deassert(reset);
> +		if (err)
> +			return dev_err_probe(dev, err, "release flash reset\n");
> +	}

regards
Philipp

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
