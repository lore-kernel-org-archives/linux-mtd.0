Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EEBD606A6A7
	for <linux-mtd@archiver.kernel.org>; Sat,  5 Dec 2026 05:49:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aKesKnmE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ma663uoL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=+uBlUGBWwR01icUjrHl83e2P4iMXRNGpkLJOJZvGA28=; b=aKesKnmEB8aQ/eETCiMce9Dnh3
	kTCxeNGA1PGOJbjf2oUkQw4wBTcNX79DBOBWF7CQX0u3tmB3o6ovO1gyKdlo/ck71chXDoHlhzJi7
	3pXp2mUrssC3R96IW3K19tgFDLxqgJtsSkPksK5wENxMLZOokvoUQ9M3JwQz3HCRNXDgzGU/2pKkP
	GWLRUTZObY5JQnZAknHGQLBXfGVxWN7IGDs95lbujxI+DbTpoR+MqKYvWCnraNbgX5FwIU7kdz4kd
	1gdYoanNngs+8rpndYRIrooJT39+iRIqbbHGzLRFckzzNJWTMDYk7LLt23VUMqHAUqwZRQ6ITC7/A
	Zlx1EHJw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZieR-000000022s1-3CMt;
	Sat, 05 Dec 2026 05:49:39 +0000
Received: from mail-ot1-x331.google.com ([2607:f8b0:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZieN-000000022qj-3ioZ
	for linux-mtd@lists.infradead.org;
	Sat, 05 Dec 2026 05:49:38 +0000
Received: by mail-ot1-x331.google.com with SMTP id 46e09a7af769-8629fc8ad64so934899a34.1
        for <linux-mtd@lists.infradead.org>; Fri, 04 Dec 2026 21:49:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796449774; x=1797054574; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RmjBQ/mvuuNcjCDMCcwJcvXfCeTeVA2kOK1wPDiYFXA=;
        b=ma663uoLVVyBZkBx0FNv5gqBpbbc6CxfiEh5KQPDfhINS6WLAeYxAL3UuiAKL890+b
         1EbBwkKnep4P2RWwFJW2rVAVCs0b8bYAbyySKNOeJYVfGwMQIjbpp4NyY2MuOsAz4VfZ
         EtjKAzP2MDnp2q4mwPfhmaUzk4ZH+aA6i/0j5/OdZ0JeKMQ5cBwhbou5k8gtR2PkvNt5
         K7V0AO1BZvfdBr4mgoXYss7ZVcQ2VhJVnnuVk9XnyoJlvCDcNHpmOROoXxKabt6nL6jO
         GZRBfuaxyyYy85dBRIGjl7T+m4UqeFC7umDGaPL49J1RldGomTGca2m/N9/Mcsnw9YHB
         vtyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796449774; x=1797054574;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RmjBQ/mvuuNcjCDMCcwJcvXfCeTeVA2kOK1wPDiYFXA=;
        b=u/sFcZweo0Dq3X2ahE0X+nx9tzmq+N+Jsi13NqUjQD7ky6zmPbc0jITV/2F6G7VkDL
         pDhY7kqc6h8fNjU0enzvCUh9LDKw9+sVAmqiumPJKQ4luGUjvqCB6s0bMNPwSk+rRrRE
         pGWWXby6cmtSiUs4FRnBi/0Vs6A2wKC5ENU4Q434AHcw3+PTW6zAHKs3BtcR1TGMr3yp
         3bEXz3GRy9FMQNi8eRnei2Hry34YEtiwqf0ekbjls8eiBui711BnViz1tWnPwpFapV/r
         w7n5FgwPvyn1SXrgzSbULMk+dcX9ZtchAaCevEQEMARGZusgDxFZLVuO38BsT+f1cX9L
         aYOA==
X-Gm-Message-State: APuU4Z/8iTxRq94Lt7tm/znDgdm4xjMNQfEqtiF3d09puPB22MtxnPmB
	4IHgy9AhVdjzrXAiKTmnUyVPcvVs7GnVgA8/GLAWhsyngvL0hki1YiJS
X-Gm-Gg: AZFdTZcAayFSNFRFtC0G/tA02AmayNDDRXJ4JvAY0M5OgkAdzb1X3K25oEtPZUu9Vwt
	2Qvht4QQRdEwCo3g9j5mGNefLIntDgYf7stijXaSY3FURLNrPWjCx3SxM7NMMRa22prCNwsCrO6
	bDLzoqjQ0636og5T8T3IvQeKdjklz0Q7MNIQgyDS3VE2kqQkZ0IMuRC02rrKS7ijAjnJqvgROUl
	gOhxHNWvp+yAxXyzz3/UptHFgKV+WqXwVWimFvYUfe6bYso7qINaDTroBs/xnj7XnBe14drasza
	lhX87rFVZEsco/7I9i+zH6996qivHCGqNzdQDlsS+1d9fGMtv/X+VfRz/78vl+3JE7Ol/cY4XhB
	Ad+dcJkTZUQiiE349Jz5UPy5roqcMaN8r2ivs9KpTMLEcu8e3HgzWnc3cH3qcbOg47SIMdT4MhR
	vm7TNH06dgO1W7+IWdjUcaVyE8hPVT6TqlGDLBvr3SChdNDenQ5YeKoPcNqd8yh/ZBZvV8w9qqs
	a5GVGBsOm8WsRwkZAB7ixtMA3YmRJscdIVbTVmYSvvkTj1dTwz3pXJFCLC51Ef263kkqX9N8oE4
	NPA1vIsvyTeyunG8GZ1jQ1YuZZKfQmDfJzUjAMe09DM24LL930LC1X2rY/2I/BJXRzkuGzQY3R9
	IB6R9Pu5799pmWwfcBxXhCNe/N3tK5OH17rBBsiXvsQBa/qy7ggImpKmnUX2MO1EsXU+o7287I1
	HPNS4Hp6zkMWP6ZDBxFmCTZec4KsVOIaOT+7oxs15q4BpMAs/etWFfRxkL604TFYD3K640IUB5u
	tNw
X-Received: by 2002:a05:6830:2b10:b0:81c:4784:a5e2 with SMTP id 46e09a7af769-863f89e1a04mr5668768a34.6.1796449774585;
        Fri, 04 Dec 2026 21:49:34 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8331d0csm3931160a34.21.2026.12.04.21.49.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 21:49:33 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH 0/5] mtd: docg3: fix spare-area transfers and ECC reporting
Date: Fri, 04 Dec 2026 22:49:26 -0700
Message-Id: <20261204-submit-docg3-oob-fixes-v1-v1-0-ea0bf6c535ca@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMSw6DMAxEr4K8rlUSUH9XqbrIx4ArkVRxipAQd
 29CF168mXneQCgxCTyaDRItLBxDAXVqwE0mjITsC4Nu9UXptkf52pkz+ujGDmO0OPBKgovCzjh
 F6q6H21VD8T+Jjq7oz9efi/wml+vDurBGCG0ywU01mrM/1wu0Ztj3H+kSxUmcAAAA
X-Change-ID: 20261204-submit-docg3-oob-fixes-v1-3ac1e192f872
To: Robert Jarzmik <robert.jarzmik@free.fr>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Ivan Djelic <ivan.djelic@parrot.com>, 
 David Woodhouse <David.Woodhouse@intel.com>, 
 Mike Dunn <mikedunn@newsguy.com>, 
 Brian Norris <computersforpeace@gmail.com>, 
 Artem Bityutskiy <artem.bityutskiy@linux.intel.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_214937_629211_1CA86165 
X-CRM114-Status: UNSURE (   7.81  )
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-mtd" <linux-mtd-bounces@lists.infradead.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DiskOnChip G3 exposes eight free bytes in its 16-byte spare area. An
AUTO read can return ECC bytes instead of those free bytes; an OOB-only
write of all eight free bytes is rejected. A later page write can also
pick up stale spare bytes instead of the bytes supplied by its caller.

Use the selected OOB layout for reads and writes. Retire staged bytes
after a successful program of their page or erase of their block pair.
On full-page reads, correct BCH errors in the buffer containing the
affected byte. Report the highest bitflip count across all pages read.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

---
James Hilliard (5):
      mtd: docg3: check whole-page OOB writes in the selected mode
      mtd: docg3: invalidate staged OOB on page write and block erase
      mtd: docg3: correct BCH errors in the buffer holding the affected byte
      mtd: docg3: return the requested spare bytes in the selected OOB mode
      mtd: docg3: report the maximum bitflip count across read pages

 drivers/mtd/devices/docg3.c | 266 +++++++++++++++++++++-----------------------
 1 file changed, 128 insertions(+), 138 deletions(-)
---
base-commit: 4e5457fcbc14d21e7c004c3159e78fc63838029e
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.git mtd/next
change-id: 20261204-submit-docg3-oob-fixes-v1-3ac1e192f872

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
