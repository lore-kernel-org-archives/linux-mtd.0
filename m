Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA195606A325
	for <linux-mtd@archiver.kernel.org>; Thu, 10 Dec 2026 02:21:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=H6IUrBLx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XKL2Vniz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7RrgH1EeEHO2aStArfJMm/kC55R+AN2Cr3AHKB8989w=; b=H6IUrBLxdPm7Hs6PKkUl6JlUfS
	OCfz1D+WlJVKsmxLMEBbR/cV6IZDjo5M7g7jtemCpLaWiRcQYRYlsZuang0ifn2neyPn6eKzB1Efm
	E6cHzIwcBiEudoG3VBORKD2JIF4cR112OUm+LYAc9fo3DQQVUWO4xdmDIfxBEnbTGvXHptT0rZu+H
	k9gF6vjcFe3wAoBW9mDueLu4mcacEp1Kgo0qSAt5sP10bDrRUHpNeg6y7mI3KN2MFW5H45JNCw284
	bpi2xITaZGPpNolA8NjDLmBZIDtqE+/AyEVn5iFtd12N/H5ewJEEzSeMT9OvmcXYA/Un2/E2Qw+tM
	bHm0KiRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbTmz-0000000Dgyq-2rgB;
	Thu, 10 Dec 2026 02:21:45 +0000
Received: from mail-pf1-x434.google.com ([2607:f8b0:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbTmx-0000000Dgwu-0EKU
	for linux-mtd@lists.infradead.org;
	Thu, 10 Dec 2026 02:21:44 +0000
Received: by mail-pf1-x434.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so52545b3a.2
        for <linux-mtd@lists.infradead.org>; Wed, 09 Dec 2026 18:21:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796869302; x=1797474102; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O+4xBMI2oLlV+MSnZSLWmb2Tiz6iJR/6xL8rKePjqmc=;
        b=XKL2VnizZVosMKKoADV4Do4B6/KgFy4t/aU1WYG4FFycMEDbIJ0i2TbZ/Dh0bbQTAw
         rcEaj4/XwC6zp0O3FntdUhFf19perqlilEevkYlutl3V+t4/3+JvAk9tNos7f0AxSc5j
         Fdkh6qWIexyvREvp2+z7kwSY0NqmVDGoIJ3C6GP15nESDyYKWCDGhkdrSQmxbGr5Izog
         qdcllMRkmMDwPKWtawCN1wuazL2qLa8SfiBTXIcPIeTdr35jkVMhkZdkTHbixG3QOZC9
         s3QiYsZNMOgW/jsxqyJlQ/ToREyqdplirE7Jf13hSPdxXnJU6FBhEgn901gGJxy74zOD
         m+yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869302; x=1797474102;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O+4xBMI2oLlV+MSnZSLWmb2Tiz6iJR/6xL8rKePjqmc=;
        b=FACIpgVn0S4X/USvJVb6hg1T4EX5sfToiYc6SHIOWeBEnbJNlu4pFlyeDpwOlE2hkm
         +QnS6qbXU3TAeEvjjZq7RqG4wEZvuZf52TeLJkdMOXbZAJZUZ1CISkKEyN74nuduInsE
         G3vV4oqkhJSyOvSgPvGDmB6hXUCzGTpqI2Gkv/zcng7bVregUmMy1xyQBQ6E/jc9wLtD
         25OEQdbs41wtK78nqRtGYGFs63nj/+JMkAJq9nNzqGhQ6X6454iLxC7niQjtmJ+bVCnL
         IyLe6O59ZIb2KvIt4JL8yIrX3KfByilq3sDhoBmdLD4UjwgUCkCxeBCRGX/7RuOQFpcQ
         gqfw==
X-Forwarded-Encrypted: i=1; AL+hErFVoHju6zfYCyHvfEIzNw7WjwQid/WYEqQW1TOvS2Ux4WIdT7qOwddWAPRA2GW4TjgNM0barapMFYE=@lists.infradead.org
X-Gm-Message-State: AB4q+uHhbJKdcurGXKR7eoffRuxM8gAME/2L2K88UiEtIa98whx3XIOR
	k4NaZQIP8Y/G++jGeV6ABs3qgzI/+MANGzEEiw+vVIqFx4BmtJv3rBLY
X-Gm-Gg: AZFdTZeG/1YkxbaO2zw3Abkc4X/9R06XzUgbkwsQlka8I7hxN5eQFKnARDpKrUX7orw
	GO0UDi2Ux5zBm7WGuj56JASafH5RBSY9ZUvsPVfHQh6gaw20AoWx986+gxnNt035PgZEM/nXjNa
	ll1nT6or48s1L8It577jrZDgYv4iiHIt8SjlK/JCnuoAn9lkXbAiVFod4JJLFR/B4noSksGZNk/
	f1WPCNLVyFSRg/aV45uXRxbe+USUH5heKXfCIKAfnAPGvAfWDmorxyHNyDm3+HBLcH0oai+CEGy
	g+S0QsTLwkXoAW8lnqarCpGvY8e5Co8M8MA+X33MRiETLI35AKyV+TImcRAsSeVKfSn93hwMLYU
	pJg1ynRdT8qkP6Lfc6NI8DrdrdUzkwBWCaCrKDyrEYr/j3r1a748ffOkfekWFMtmET2y7Y0HMoo
	dDlDgioa2R/gkSlIn7qUlvWXrdaB9qXpL5IlPZMq2yRbdzJTQ0CSbqkZmr+rm5Vpv+cfn4qF99K
	yZP99dnQAAXaRiN5uXnYSAXrlQkrF65oW7RYlMy6GhIOlx220FGlEVLZ0v5ie8DPGZhSx0fRtk2
	dtpTMyT5FutxWaaEu51j6WClAXmOYyOMyCA5QZW7AAcEXOqzzA==
X-Received: by 2002:a05:6a00:1898:b0:8e2:bb3d:bb95 with SMTP id d2e1a72fcca58-8e4fffae139mr5271093b3a.49.1796869301660;
        Wed, 09 Dec 2026 18:21:41 -0800 (PST)
Received: from twhmp6px (mxsmtp211.mxic.com.tw. [211.75.127.162])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e6b52ea479sm249549b3a.13.2026.12.09.18.21.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:21:41 -0800 (PST)
From: Cheng Ming Lin <linchengming884@gmail.com>
X-Google-Original-From: Cheng Ming Lin <chengminglin@mxic.com.tw>
Received: from hqs-appsw-a2o.mp600.macronix.com (unknown [172.17.236.67])
	by twhmp6px (Postfix) with ESMTPS id F2C714163B7C;
	Thu, 10 Dec 2026 10:21:38 +0800 (CST)
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: Michael Walle <mwalle@kernel.org>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Takahiro Kuwano <takahiro.kuwano@infineon.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Paul Cercueil <paul.cercueil@bootlin.com>,
	Alvin Zhou <alvinzhou@mxic.com.tw>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [PATCH v2 1/2] mtd: spi-nor: sfdp: get the 1-1-8 and 1-8-8 page programs from 4BAIT
Date: Thu, 10 Dec 2026 10:21:31 +0800
Message-Id: <20261210022131.337933-1-chengminglin@mxic.com.tw>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <871p7q6bb9.fsf@bootlin.com>
References: <20260914-mtd-spi-nor-new-issi-chip-v2-0-3cd4d7e434b2@analog.com> <20260914-mtd-spi-nor-new-issi-chip-v2-1-3cd4d7e434b2@analog.com> <20261209014028.233661-1-chengminglin@mxic.com.tw> <DNG2FF2ZHP5I.52HUJ443ZV14@kernel.org> <20261209090009.267177-1-chengminglin@mxic.com.tw> <871p7q6bb9.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_182143_097734_6BD3AFCA 
X-CRM114-Status: UNSURE (   7.25  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgTWlxdcOobCwKCk9uIFdlZCBEZWMgOSwgMjAyNiwgTWlxdWVsIFJheW5hbCB3cm90ZToKPiBJ
c24ndCB0aGlzIGFscmVhZHkgY292ZXJlZCBieSB0aGUgcGF0Y2ggZnJvbSBteSBjb2xsZWFndWUg
UGF1bD8KClllcywgaXQgaXMsIHNvcnJ5IEkgbWlzc2VkIGl0LiBUaGUgTVgyNVU1MTI0NUcgaXMg
YXQgU0ZEUCAxLjYsIHNvIHdpdGgKUGF1bCdzIHYyIHRoZSBvY3RhbCBwYWdlIHByb2dyYW0gYml0
cyBhcmUgc2tpcHBlZCBhbmQgdGhlIHdyaXRlCnByb3RvY29sIGdvZXMgYmFjayB0byAxUy00Uy00
Uy4gSSB3b24ndCBzZW5kIG15IHBhdGNoLgoKSSBsZWZ0IGEgY29tbWVudCBvbiBQYXVsJ3MgdjIg
YWJvdXQgdGhlIHJldmlzaW9uIGNoZWNrOiB0aGVzZSBiaXRzIGFyZQphbHJlYWR5IGRlZmluZWQg
aW4gSkVTRDIxNkMsIHNvIDwgSkVTRDIxNkMgc2hvdWxkIGJlIGVub3VnaC4KClRoYW5rcywKQ2hl
bmcgTWluZyBMaW4KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpMaW51eCBNVEQgZGlzY3Vzc2lvbiBtYWlsaW5nIGxpc3QKaHR0cDovL2xpc3Rz
LmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1tdGQvCg==
