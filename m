Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C16DF606A321
	for <linux-mtd@archiver.kernel.org>; Sun,  6 Dec 2026 02:24:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vOTauVmg;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=m5jNpm+1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=O6OqMfbseXSWYqobVguFbks9wW+NVRJHof16QKntEsU=; b=vOTauVmgSwXCYYIJLEqYb7B/Dp
	DCCl1HHmHCKi2/GtMLpA5yraIfkOTsDeAfhGivjIu8vHL4XeSt7NJbmuf6FxO39pFT83er5RaqbeF
	paWMh8z3KKq3RJxfzUtuKOK4dmZaHAM/C1+17I+i3b/LQ5RkbcFdRjxscOyUIjCZYV3QsW6j41SkC
	VkgszwpJCfc1/Ipwn9JW6xperGqfGq0D8JHvbdmbJSDyQ2AYow9WF/F3uB2uZJlCH2dIvOsWQfvJl
	vz0DWk2J+zKI2SCe67eA+FZw/dWBmscg877VimpodVPhOqwr8Z9hRtwM7Km3eV+GKtj3QiCJ07zNj
	oQArKUNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa1vA-0000000389p-37tC;
	Sun, 06 Dec 2026 02:24:12 +0000
Received: from mail-dl1-x122a.google.com ([2607:f8b0:4864:20::122a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xa1v6-0000000389E-1zb0
	for linux-mtd@lists.infradead.org;
	Sun, 06 Dec 2026 02:24:11 +0000
Received: by mail-dl1-x122a.google.com with SMTP id a92af1059eb24-1aefd1bf74aso1434631c88.1
        for <linux-mtd@lists.infradead.org>; Sat, 05 Dec 2026 18:24:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796523847; cv=none;
        d=google.com; s=arc-20260327;
        b=rxEFXgNyfuGyXqD9mKj4FynHpgJDvBAn87FvEi2mjb6cEMMb766LfrnEtZ7nQONy0U
         dI6P55m2x30MRF72khDBS30J3jG46WAL2iS3X5VplC+opxcIPWc9umeipHcUyFmH2qsD
         Kx4yKnaf8rCZwIU0wla7RreiQtr5gfmzE8Y7Oleu9xCLW3+DuvXmCIw/pNXzRDgB9VBo
         dSa36TC4xvgV3eXpPKYIQEozbNEzWVC8wm3iQpa7w8tRymJo2r9H+xB6YBJQ+zo4T1Td
         zdlXhY/oQ6CWMgQwskTenDwotHsZAF88rIBOTxhAXY6XgaFkw/4+U2yEktPOSpIi8UJI
         T4AA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Ym94FszyqycKgiH6IEhmFELGIBqTjIk92WQFkF6CkOg=;
        fh=Q/fu9TAhi7MQGcU/DrhXgodATSmQ9qo7Lpec6elLN5I=;
        b=I8gTmoqE+4nqccIpDWdynARzohb425qFrIwT68xwfqrqRYa2NPNOlPOyWgA/NAaGKZ
         4sm/uXBrzOl45iTjRq50Gn0NPehUk8pUblGPOWeZQrcgCJDgqGAO63YED3OZ7X7egP7f
         Ryc87n7AoAaxRBtsYipoGVil9uyxDA9K3KN80LPplC5f67E58MEfotvYXdOrCCu7UbAC
         MU1qJbjjJz4VDb4FIK2VXahNczFAfuCVttsBoZv+ULuLJGwEKILXLK06RK4NyWEtTmuT
         rVTUTs9YhGl9uV+sKzgSJ7WJofhcinpvMVCrVGru90s0scTFRrL8z+VL5NeSEOf/PWkB
         /dfw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1796523847; x=1797128647; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ym94FszyqycKgiH6IEhmFELGIBqTjIk92WQFkF6CkOg=;
        b=m5jNpm+12L/j6q6mNDptYTuKpg/5fQwQ9eQvfrTP+aY4IfrI5YNwVMS9E7RNS+duKU
         +A5HislcRjVUU5w8obaekXmJYSJj4gx4jyVnbjmATIGgXEfIcfsjRsuLdBnaPnJd2lee
         yAMqN5AeAkDhjifv5232cjkkYn4HH8fQwP0d4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796523847; x=1797128647;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ym94FszyqycKgiH6IEhmFELGIBqTjIk92WQFkF6CkOg=;
        b=TB61KUBaJ3AGSLgjZbyfheUsrqfjH9dkGgvuONj8s2GuxQ+oabHfsztuMyUizk1Ms7
         BM+D3/MjJkY7iCpuKbocjQhpzGwFJLRctUpeCIeA/ZwRgQhl40FZZuUgJ/AaC4e4xaKH
         AYZhB/Ei0w8rTSCZHBPrVEAD5zJ3A+M4xZj27/vXnqx45UluKIcfpZVm428XEO8rUjpo
         BSSJP/lSfPDhUM2T3mrG4GXrGgdreXJZoASpetm7GFxyYMEDDn6lzwVYQOIyZBTMpjkF
         W46PkD1SJYR1hDqqH3CrBMfoJmgr0noqEo7Vdja3RhIZ+uNxJImvN/3sCKsonuHtl1qL
         LT9w==
X-Forwarded-Encrypted: i=1; AL+hErEoGqyZXLG+za9pTcnpLeymeEa4jL4uSIcdqQcb3Ee8UyzOB9r7PTazqQb+sgkvBwNsOAKocWSwtvc=@lists.infradead.org
X-Gm-Message-State: APuU4Z98dzdS6wB2KjXQjQoqPan3AAtFzNwzWD/AqBukoKIGYkDkX09M
	CLzDNjBTys16PYXKlRHht0yv6tpzdepafKH4+9xiaq+TZLnN2IRJQe1xKEfbg4hqp1K/qB+T4Ze
	jYREsGa4EjvVeYMYLo3YGi95BAoaHecg+snEg5vX08A==
X-Gm-Gg: AZFdTZfhefznnLguhXNyGH677AksRXDqgsagQ0AIJ2WhuMTm9U33PI/HVxugpz8r/DI
	IKf041HYcRNP98UBRZGd44kPK8AHND/WQHGcfghYQ0+21r5V/qd/HGRYFWUmnUUZQ2GKa4A5HcQ
	PJPGzoUIuaY0d1nQxV0lfnZInsUsJqEE8k30JcUlxHIpdanqYlnWhoFrCDKJAqNvbbYWayuaKh5
	TdNJPytoJ+0jzzk4RdA4pBxiBO/7QzuW2mIL/rXC3joc9E3XHycRCAp1wKsSXEcPmsK8E3VsovX
	+vfjdiJxSlOs221jab/44h5oAln8J7+uEmtEUjoq6RWaSjgf/6GNSRFcGf8k4Jdh2/Xi1GASGU7
	q2sl8plCSC6/TqLh44PHB5jQmby008lnnil2DQQ==
X-Received: by 2002:a05:701b:2089:10b0:181:6b8:31f1 with SMTP id
 a92af1059eb24-1b5ced83aadmr8688417c88.10.1796523846957; Sat, 05 Dec 2026
 18:24:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <tencent_1C2EB0529BA7F35EC3D29801F15479667909@qq.com>
In-Reply-To: <tencent_1C2EB0529BA7F35EC3D29801F15479667909@qq.com>
From: Daniel Palmer <daniel@0x0f.com>
Date: Sun, 6 Dec 2026 11:23:55 +0900
X-Gm-Features: Aa3M54oll2wuaJ6-eAzjf1z7YI6YLvRtsxr3bRB5Er-STOK6c7kjFY9HMXH6T60
Message-ID: <CAFr9PX=FkxtxrdO8NojnZ7Qa2QWY2rO0r0msQ3G-4yhgzXb1-A@mail.gmail.com>
Subject: Re: [PATCH] mtd: spinand: foresee: Add support for FS35ND01G-S1Y2
To: Pengji Li <wjjsn@qq.com>
Cc: Miquel Raynal <miquel.raynal@bootlin.com>, linux-mtd@lists.infradead.org, 
	Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, linux-kernel@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_182408_518333_86D3047E 
X-CRM114-Status: GOOD (  12.37  )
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
X-Spam-Status: No, score=-9.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Pengji,

On Sun, 6 Dec 2026 at 10:56, Pengji Li <wjjsn@qq.com> wrote:
>
> Add the CD EA 11 device using the geometry and cache read operations
> from Daniel Palmer's earlier submission. Reuse the existing FORESEE
> program-load and cache-update variants for single and quad writes.
>
> The device requires four bits of ECC per 512 bytes. Reuse the default
> SPI-NAND ECC status handling and OOB layout. Status 00 does not
> distinguish a clean read from up to three corrected bits in an ECC
> step; status 01 reports four corrected bits.
>
> The device allows one PROGRAM EXECUTE per page and requires programming
> pages in increasing order within an eraseblock. The driver uses the
> existing SPI-NAND write path without tracking the history of each page.
>
> Link: https://lore.kernel.org/linux-mtd/20210811084924.52293-1-daniel@0x0f.com/
> Signed-off-by: Pengji Li <wjjsn@qq.com>

I think since this is based on my earlier patch maybe it should have a
co-authored tag.
But I don't mind either way. I'm just glad to have one less patch in
my personal trees that I have to rebase. :)

Cheers,

Daniel

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
