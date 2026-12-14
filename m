Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6281606A327
	for <linux-mtd@archiver.kernel.org>; Mon, 14 Dec 2026 11:40:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z/dvsr/9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iR9Nj7mU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Date:
	Message-Id:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ncSwVMs0oOZE9YEj8ZtrWa4PZtvtaEOw2TgiWb52S1M=; b=z/dvsr/99md97OqBd8iuFBal5z
	9wy/vZHAMi/Sz3Y2ZD+Z2+rRRj2OOvJQXyREZYPa4Gdeo0TifHqqTtB5TY2/y90HTlt99+i8WId3C
	Bp2u8N3lB/eiiBcSN1aKF0h80u5PbKJISKiPImfgA4roGdDt7CyDsPV9PFX2tUJgdlYhPfA6KOOfs
	/OoWdV/JWEyFRSkfoyyUdg8bt7urRyvGXdv0ZTmnU6NfKuHdFASZaMSZu+YpktBlfmPC4nK0Yyrt+
	ud0yGzrxnlZYO3NZt8sTMVdGS9XLKmVWc2NTiPB0kOtAXunUS9qJyAV8xkufigpuoe0oVrzdlPaaw
	RGV0IWRQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4Pf-00000007NnY-0DQT;
	Mon, 14 Dec 2026 11:40:15 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd4Pd-00000007Nmx-32E9
	for linux-mtd@lists.infradead.org;
	Mon, 14 Dec 2026 11:40:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2E989620E0;
	Mon, 14 Dec 2026 11:40:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC1491F00936;
	Mon, 14 Dec 2026 11:40:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797248412;
	bh=btkouDfht1IjMajSfZk1LYUQj0S5KQFRwPjTxar1WYk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=iR9Nj7mUv5Ye0MsKokuCRSIXbHGEjY8tuMonIb9C6izEoKgg48O5IdsaJ7yLGHG53
	 5jDkOpmVMdLS4zZL0RHkv9Lge89GxjmSo11BFzE+4h76/gSjHJu1bp0/Yd7I+6KBy6
	 0lmh1AbPDO5fRF+nh9vhknw/bFPqiQrJMTekiMA+DyXtSLD8EH+s17Nw3DYQmSbspG
	 DhcX2lzlO+bGJVBbz6T1ZkAAXBmF00bCTX/vEyQvM6DsLy3Gtt3wiwgT+UQXSyzFKV
	 9CkN0s55NYlkY7OyjNYsHrKEy8hJ08enK1zs3krxIbk3CTLuFYp63X37N5WTNIGsA4
	 1dwPIY5HU0zNQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3CF03808236;
	Mon, 14 Dec 2026 11:40:12 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH 00/10] mtd: use desginated initializers in *_device_id
 arrays
From: patchwork-bot+linux-mtd@kernel.org
Message-Id: <179724841139.2863862.16720240718153139689.git-patchwork-notify@kernel.org>
Date: Mon, 14 Dec 2026 11:40:11 +0000
References: <20261125-acpi-mtd-v1-0-42ad2f645bee@thegoodpenguin.co.uk>
In-Reply-To: <20261125-acpi-mtd-v1-0-42ad2f645bee@thegoodpenguin.co.uk>
To: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Cc: linux-mtd@lists.infradead.org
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This series was applied to mtd/linux.git (mtd/next)
by Miquel Raynal <miquel.raynal@bootlin.com>:

On Wed, 25 Nov 2026 16:28:26 +0000 you wrote:
> This series is converting lists that contain the *_device_id structs,
> to make use of named initializers (which they do not use currently).
> This work is part of the on going effort in the kernel associated with
> device-ids [1]
> 
> The plan is to convert *_device_id::driver_data to have an anonymous
> union, like it was introduced for PCI and I2C device ID tables.
> The goal is to increase type-safety (most of the existing casts are gone),
> to improve readability and to make use intent a bit more clear:
> 
> [...]

Here is the summary with links:
  - [01/10] mtd: maps: pismo: Use named initializers for i2c_device_id
    https://git.kernel.org/mtd/c/749734102285
  - [02/10] mtd: spi-nor: Use named initializers for spi_device_id
    (no matching commit)
  - [03/10] mtd: maps: int0800: Use named initializers for acpi_device_id
    https://git.kernel.org/mtd/c/7a9d3429e6ff
  - [04/10] mtd: spi-nor: Unify of_device_id list terminator
    (no matching commit)
  - [05/10] mtd: devices: Unify *_device_id list terminator.
    https://git.kernel.org/mtd/c/913c7d8d5f16
  - [06/10] mtd: nand: raw: Unify list terminator for *_device_id lists
    https://git.kernel.org/mtd/c/8c3eff80a5e0
  - [07/10] mtd: hyperbus: Unify list terminator for *_device_id lists
    https://git.kernel.org/mtd/c/79d7b9a175d0
  - [08/10] mtd: maps: Unify list terminator for of_device_id lists
    https://git.kernel.org/mtd/c/3bdef2f61efd
  - [09/10] mtd: nand: Unify list terminator for *_device_id lists
    https://git.kernel.org/mtd/c/12d6377f756f
  - [10/10] mtd: parsers: Unify list terminator for of_device_id lists
    https://git.kernel.org/mtd/c/74a1327345dc

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
