Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0140606A31A
	for <linux-mtd@archiver.kernel.org>; Fri, 11 Dec 2026 11:36:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J1kD0vh8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cUP9UxV2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5PTkNeGSm/GsJ5eELPvmRV07X9ZTNEzHRDJ++91OvrU=; b=J1kD0vh86AYmRCWwQ9V3qDJ+hp
	rIGgdVOwo2DrfyUtpxl4Oj/h7xbtvuNSrd1+seMcacebvzgAKoOFin+zOCDCSzL3x5yxZjNv4u2w+
	PBwH1xp2vfmJgGVxojbq37G5s2GYxZvBht7vSc41CD8iZ9aFwFBzPbD66g1FfJiUXGTnL6X+hvZnw
	cGZR+CPiEB4zQTW0GL49SXTYrd8UpVVCpGZle1W+D5iGV06evudRTG5QrbcULMUxU6JJ5JeUpbhJY
	fogpGdweAPDf2Kr575/BohD2yqBqbj36Vo3jSWqZAT6ZBQFT9kael2NMz5G58kiZSKGqTIJSRTlpV
	a3txlobg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyuu-00000000ZfZ-0I5n;
	Fri, 11 Dec 2026 11:36:00 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyur-00000000Zei-4BYM
	for linux-mtd@lists.infradead.org;
	Fri, 11 Dec 2026 11:35:59 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-4a42b34e930so415032f8f.2
        for <linux-mtd@lists.infradead.org>; Fri, 11 Dec 2026 03:35:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796988956; x=1797593756; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mCaEwyaqyi/0ASym4y2ptMPsPpcZH3cwtMfA43DkIHQ=;
        b=cUP9UxV2XLmiBEn7V7tmSeKrZlP4Gkco0WzDxQgaXB338Tkf9qwwOlHW/sB6NUlzeO
         VO49MP6Th+Xqn3QuUPBG2asQ6bCUIbN05egqzDtzhWe9bSwCuH++enZI4E/f6bKY6V00
         G4ni4Gq/MWVekJ+bGrB2LwRn2mA+C6D9wpahfdCJEuxRuD/ORV9Z0/z9d4bl4wCPNRJ8
         UQJHMoTcY+8lgdZfsjBwe1T0jAdu+IxXgBpAQ1py+rouLP0GxwVKrjrYKR24BbW1iqqs
         iMlvIERT6VnjhKGxUqfTAwPV+bjyRQcUSnPTiquqo/1okzubvpXZg3SHdEZcMaUm337F
         wvmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796988956; x=1797593756;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mCaEwyaqyi/0ASym4y2ptMPsPpcZH3cwtMfA43DkIHQ=;
        b=yK7I9I3tyXzxgnEUCnNLQtgz760GgWlpP9ZFjPsJDCWPbkyHtcAquT60IxE49Qf9jD
         D+Pf7s/cCqLVT5MIs4BKzmhMkiwDWjUVquZOodBfb6Rd/teBVfhpMshBFtGFZoIovEyz
         zMdVMkjIPbqkvOYkL0rgUGXxQp/Wq8wUZ1pqlcNCeLFlLUtOigL0XkJQLyWz1PK3ckas
         nq4Ui1wPz7RYRNj9x+dxtPzQiHUBUjY9B67QUCK+Kt0xVj7omFuls3ucduwZpIcBOTM7
         uJ2HisM/fWHs6I4ohvkTzLyfiPLPDwZ3K2Un36e8A/MOLoiBcCXxJscltgrkgtnW0kRU
         fAuA==
X-Forwarded-Encrypted: i=1; AL+hErF4MAG2kXR8Ewb8g5A8wA5eozp6858/gUPZBwduVrugSC8BbcJUlG581FJx2FEjEi417lm0c3d5FoM=@lists.infradead.org
X-Gm-Message-State: AB4q+uHvoQvY+nzUC7cWCnLFx+ipkMeLPLWCrF3oz8kDwDAFC8KyOttM
	NyP1TFacVmEUX8uqLepDVbl2oXT7FuawzXqcsKodYdWYJykXTUBbU0YZ
X-Gm-Gg: AZFdTZe9H7LJ5+YCrGKaIwbNj3rcIQooB4pcgtrE7El6tB6h5h9T0sH653Wqaef8xGP
	LcB5QSza+AEBrn09IOuDeUv/Fz1EVUQJC+CMmzC9wHzeFf5UGzjcGV9E4b4dCd0+eQn0Sh+U8h/
	MkNjFY7akPt3FJdJ7fuejyQcVhblWvqZDjW/nkrlILpltkCeJ/8ErRvgqxHE5meoxwlNs9i76g6
	LTz/lNn8X3kzq6QbXMEbxH2n3twzjMoo+5BGamoQrAlBKM+lWMxqYCHEPuTMNCOSEhBlN1hMPJW
	X/ozchj7XFOh/w+9kzGaCYESu6HOlbN1yAwc7GXVsug3gJTRL5MvhPFyx/BWojnlG9yaPUXS1Gv
	NQiTVPw8lbsmVznmsNdwcXV5EmT8c0psfyzIWJD7NAptS3qVQ17uSPWPum5/DLym1pLWFO61IM6
	wcDixnPsOfNOnQdmjAOITO1fPi9LYQaWO5RllOwbwF3EGXRZSTbtR6UwkhWHLNz3xO/kfIx5MRB
	Rrk/QrxnaePTTwV/6Ig+ms1jV3/TaPbXZwaxyYpEcEMZBvJfmVz6jAMiB80JCICRdBGVhsH7luW
	Hm3o8LsX0lyFItRZQzzrSFutNggIQo10zrP6zl0CNdnPVRhU2VSZ+BeOgT1dovPGgwppOCYE6n8
	C
X-Received: by 2002:a5d:5f50:0:b0:4e4:3cc1:d565 with SMTP id ffacd0b85a97d-4e43cc1d5f9mr242675f8f.15.1796988955761;
        Fri, 11 Dec 2026 03:35:55 -0800 (PST)
Received: from center.. ([131.189.143.225])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342fc23f8sm5339930f8f.51.2026.12.11.03.35.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:35:53 -0800 (PST)
From: Orgad Shaneh <orgads@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>
Cc: richard@nod.at,
	vigneshr@ti.com,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	lkp@intel.com,
	oe-kbuild-all@lists.linux.dev
Subject: Re: [PATCH v2] mtd: cfi_cmdset_0002: point() only through map->cached
Date: Fri, 11 Dec 2026 11:35:51 +0000
Message-ID: <20261211113551.3798996-1-orgads@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179681337719.2394714.10900429171974972380.b4-ty@bootlin.com>
References: <20261207081122.1626801-1-orgads@gmail.com> <20261207192032.1839464-1-orgads@gmail.com> <179681337719.2394714.10900429171974972380.b4-ty@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_033558_043141_4F8F99AD 
X-CRM114-Status: UNSURE (   5.17  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Miquel,

Thanks! mtd/next was rebased after you applied this, so the commit it
fixes is now 3f633d7f4f88 and the tag in 630e1e5cf3ba points at the old
hash. It should read:

Fixes: 3f633d7f4f88 ("mtd: cfi_cmdset_0002: implement point() for simple linear maps")

Orgad

______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
