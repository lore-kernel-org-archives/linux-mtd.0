Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D63D606A32F
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 04:41:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IrkYAnj+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P9wOr+qP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iCoTc0Uffx4RKkTNnBKiniS5SRpHipOmX3u+iBnQ+tU=; b=IrkYAnj+OKOzJGAo3v/7C6NjLO
	UiSNHcUFTxQ1Uxbt1MiJB3zpmESpWelyikBFjmvOE/S9YeNRcvH6yrH/UWTkDQtImIWajNf0a/1ST
	YwIpDAEy5MX20XLyoE3LcF93dbQMf+Gm1OTTY76Tfsyxjj2W6x3NBMHYsvpclYebKWS1+kF6KCjqy
	RniNvHarsR8FLYiq33NiYuU1eF6pj3+SFWdILy21XnyR2Tmi0SM3vx4c7QxzxgBwZp8EG5xFn3KD9
	jcrz4DLBizfqcwUU6D8jveVeM3VM3iqKoNo/tNo6H4OLmahZ6Pctr9HENuSd4xikNr6RNlb20+HvY
	TwVl8nuw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb9UX-0000000AqKM-19b7;
	Wed, 09 Dec 2026 04:41:21 +0000
Received: from mail-oa1-x2d.google.com ([2001:4860:4864:20::2d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb9UN-0000000AqFb-1iKA
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 04:41:19 +0000
Received: by mail-oa1-x2d.google.com with SMTP id 586e51a60fabf-4932b13c4ccso326258fac.3
        for <linux-mtd@lists.infradead.org>; Tue, 08 Dec 2026 20:41:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796791270; x=1797396070; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RqeFu6RFkeay0Mboec1JTFfV+PNhHI4wlz2/6vX0n4E=;
        b=P9wOr+qPLcwGs2L87ktmaeOxjQE4tRvZlWTd/D3qXM4AHUSKCjxCOgaL1QB857BZgy
         fVUfmgK2jD/BM1lU5838eseaYadc+Ck2q6aBqSlLE+Zs4Db71sA06Rt81U3MK7j/EmBU
         chQ8PhP238/Ua07exHZIO8f+8dcMuPUb6roJsVn3BRJfDwivi4OxMQYPYyZAn5ekRo7E
         V0s6Nun9BKdbGYMsgbS8V/p0wu2rhmHq/a36PmgXMbT61zdHEPwkVzYv7/SAPXMvgWBX
         8D6Uc3aa2avFx4jPwlwEObv+OGYXQhFrVBwhAnN99UXORPK3Lbvxthnt2zxZPOkUNXZF
         DJ/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796791270; x=1797396070;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RqeFu6RFkeay0Mboec1JTFfV+PNhHI4wlz2/6vX0n4E=;
        b=xrswJ95hWHkCMojDXzxQC+qMQl8y5MY49dGe3UEW+u7/aTXVLrfUUM804UJ/xHf9XA
         TnER6wmHkc5BFuNJmNvkuOIjOdzC810MA1XItY8zdTEopcANgd0k8qzwRgOV5mjIjars
         nz10C6/4TVpr8IH7hPO7c2E8q9iGhTR8aJO+5Q54MgmPRWVWt+xWS12h93KvU2U4Pzkm
         UpcIZvNPzkgqGQS7yWsaDCOChaC5D4Brp/yZDSAL8dbUAPa0KzphmDpBGWniaXAJ0Xim
         AEwt1TrgUWydmyjt6LfiNPI9QVg0N3n03jGUkui0wcEaRrk2JLMYa+goifFdm7zWyaA7
         Z2Pw==
X-Forwarded-Encrypted: i=1; AL+hErEsbUVR/cBmimHsBsqiP6uMABoJTq+2s+3ug8utZM7uQ95joQePVTBtqBGxjAyYp5l7tmMnYgIm+Xg=@lists.infradead.org
X-Gm-Message-State: AB4q+uEiHiqYHqXo2yrPfyeJQN/MD6gkb8N9xQryqFSPVsb5DEwOeVte
	qxtEybk202aDJnDxuB3iKz82ccB4xsWvVn6GSbleb59C7MzqyxlpmQMk
X-Gm-Gg: AZFdTZfrkgpmYqWVt3XkCJTa+LkF3LYgA3bSioB+vy0yzQsBq4sqxlDSjU76GABJYKW
	zTzrxPLpaWnI4sFy6vc5KUces3gFkAvg5BcrTkbbmsQDT67nOHSJbhHwwwb6XVdP7qHl1+1pQtV
	W0z6pQjTf7Syef/2Vz6q5Qk53qRAOe89RmuRbDBjELYzQmLHVYBbIfMUz1jEkP4lY0rx1bbUZN0
	Ii7QowswkuuFkPOkUivBhrZFJUqyDmDgSLUGw1RnCUSBLL9y4RU2AfdlmPdst5oaWMKol5MiEtE
	Ww+pnz9joKVg5UTrliZUS/Smbgc3C7v+0vWjVqeMLZj1CUZvoW/4uorsCaKj66skUgKuSa+Qchg
	8KRzAxpPhfZnQLoAFGaBzGWdZHWfSypWOkeAdihfLTHTNfIy7NS+dxIJTvqvLUi58slRb72LJKY
	LVwunqQ5LG8atpZojU9GoZWfzJnrMVRotAPs/JEUPVji9+lx9lYnQWMRosh5JGQbi0FrRG90ryb
	4cvRSPUBdlaWd+ULXcbHRvVyWObf1Ancq9PQSu9GMZl9WR6RjurAXBzWkj7ZZjIJwXDRXDuGKQJ
	WtVohfRt0IQavOSDwA+/SFx2pLIbRYsd+JEA/2+SKDx/cKUbTSUMZl7EdY+583cCLQg8ZcpYulL
	XQCt5FqkPv7NeVlQvl1KUbj5Wi1/4KJf46Zkj3lMQmwx1RFvDfgZd1msCjM8mF6KAZdasWh3IgA
	mlHw8jL4eWLKbbh4s9ynq9BRDr5Lvo2cn6uzVaQcwPLk8pC+cNd6Bgy2c=
X-Received: by 2002:a05:6870:7020:b0:48f:e137:dc7f with SMTP id 586e51a60fabf-4f51564c60fmr977789fac.57.1796791270357;
        Tue, 08 Dec 2026 20:41:10 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c230c5cdsm1303798fac.17.2026.12.08.20.41.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 20:41:09 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 08 Dec 2026 21:41:00 -0700
Subject: [PATCH v4 2/3] mtd: core: initialize master partition state in a
 helper
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261208-submit-mtd-partition-publication-v1-v4-2-75c711c0a746@gmail.com>
References: <20261208-submit-mtd-partition-publication-v1-v4-0-75c711c0a746@gmail.com>
In-Reply-To: <20261208-submit-mtd-partition-publication-v1-v4-0-75c711c0a746@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>
Cc: Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Yuqiang Sun <izaiahsun@gmail.com>, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_204114_302307_F2D9F3E5 
X-CRM114-Status: GOOD (  11.40  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mtd_set_dev_defaults() fills in the owner and name of an MTD device,
and also initializes the partition list and the two locks that a master
owns. Move that initialization to mtd_init_master() so that a master
registered without mtd_device_parse_register() can use it as well.

No functional change.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdcore.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/mtd/mtdcore.c b/drivers/mtd/mtdcore.c
index 3033e19ae35a..2070dc80d943 100644
--- a/drivers/mtd/mtdcore.c
+++ b/drivers/mtd/mtdcore.c
@@ -914,7 +914,17 @@ static void mtd_set_dev_defaults(struct mtd_info *mtd)
 	} else {
 		pr_debug("mtd device won't show a device symlink in sysfs\n");
 	}
+}
 
+/**
+ * mtd_init_master - initialize the partition list and locks of a master
+ * @mtd: MTD device without a parent
+ *
+ * Partitions use the locks of their master, so this must run before the
+ * master is registered.
+ */
+static void mtd_init_master(struct mtd_info *mtd)
+{
 	INIT_LIST_HEAD(&mtd->partitions);
 	mutex_init(&mtd->master.partitions_lock);
 	mutex_init(&mtd->master.chrdev_lock);
@@ -1126,6 +1136,7 @@ int mtd_device_parse_register(struct mtd_info *mtd, const char * const *types,
 	int ret, err;
 
 	mtd_set_dev_defaults(mtd);
+	mtd_init_master(mtd);
 
 	ret = mtd_otp_nvmem_add(mtd);
 	if (ret)

-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
