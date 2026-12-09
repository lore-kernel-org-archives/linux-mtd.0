Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67BDB606A32D
	for <linux-mtd@archiver.kernel.org>; Wed,  9 Dec 2026 04:41:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bXNIWw+x;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vaE0G54v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=E7HiZqRfSwDihp02w9c/M0vgb74J4Ln1oys9wPvoW8o=; b=bXNIWw+xO0aJW8eU0S/rdacEWd
	pF+wf8BarKTyc/BVEJniW6NeX6F/CEQP/82ETKx8ZTraj2JD1R79Frw2zi3yJsh7gjeqwjcv3hOgW
	S2B7OzkOtWXRSu+9jXcXfe3WlgUjwXP9zGOGbqonWiqtCYKUmOb7Wcviy66eCUh7ZWM6XogN4ulvv
	n2ifCPqIEEEXisTubPaoB1eR4j5VIjejc0PjdlkPourWVZuYTO2G5gZnT1bAjLhvdnY2jF7vryBKQ
	5dzNQG+kUvIJ2CwECMRb8I6SIG/lVV0bQuu2RST7QAIoP0/N32t12QJgR1QIEya3QX6TRzRPgF7aD
	0bprkFuQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb9UW-0000000AqJs-0e2Z;
	Wed, 09 Dec 2026 04:41:20 +0000
Received: from mail-oa1-x29.google.com ([2001:4860:4864:20::29])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb9UN-0000000AqFW-1o4F
	for linux-mtd@lists.infradead.org;
	Wed, 09 Dec 2026 04:41:18 +0000
Received: by mail-oa1-x29.google.com with SMTP id 586e51a60fabf-4adea5b7a2fso225793fac.2
        for <linux-mtd@lists.infradead.org>; Tue, 08 Dec 2026 20:41:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796791269; x=1797396069; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qru+f3PH8XkuaM9Q4O4BlDe8MHdQ6SGzW3k99o65qWM=;
        b=vaE0G54v75G/qd8LpcgM0ms+vjKA/JYHrMFCXyVYJJ1pkayfBOFYsuCYFI1qoKGHeu
         0nn/lqRiMTB0+X1ES3yYxEskLzFgkmVbEDGkav7ScpgZw1DW4x5Os1A/cWl1W9kSBwLJ
         2/3AXGE3owhpvVAeToWuk/atuB3gR04SL8BSduN7onuViXJlvg+bQbk58AEVQVzflxrC
         jMuqTmIoqCFL2FnqFtMIlT7sicLwVM9vNhq8zv/VPiozyz3AbdDFAz1kV/XgUUA88hra
         ohIi8qem8knMoGQ/WQPP5WAZrcPJPUtNrlQK58tNSqgIOIXhgY6uMPptzoIJ/4LSYiHQ
         SEbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796791269; x=1797396069;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qru+f3PH8XkuaM9Q4O4BlDe8MHdQ6SGzW3k99o65qWM=;
        b=C3I/YTDEqFRTaW8/rzFYeZxcHKI8tvMfRamonoxXQh28NKzUOKK99Qu3vxsytFdiYn
         G6puAK8coDYwmoKqZT5f+CA1D5+HMZXrfNmH+SG6W9P+2Yk2fw4cRTSDOWqkgSznHaJf
         on+6v21XY++stxLCPbwBHmM4eGXoksj3ggQ8K1R82rni0hOn9fZCNcU+zFPioJhH6Qs/
         TcJifcTmkU0S2g87Y1ZNCdeEvHQ3IUEFZHHFwWR0MBq7chgn9dYBCk+e5wcC2cjW0YLA
         r2wwhYOnviOaYezMd9rKn+ZYelIDMAAW1oH6DWN3a/2FY0uMkpGdCnUpE/963V4/FXT/
         1BoQ==
X-Forwarded-Encrypted: i=1; AL+hErFADpI7i865+LX0Q3glHYqsiHr5m+X9+bU20zdF9+ZJCbOUE0N0Z1zHzvrPXo2M1iMEImH48RanOco=@lists.infradead.org
X-Gm-Message-State: AB4q+uG04YlcnAnknSQ1uhRO7IWwwe7b8/Tk56CyoK5bh7StdXhzuJSn
	TFBt2uUq/sola7BgcniWNk7s4hEvdX7CClJ185xvQfdFzd0TWT2lNjtM
X-Gm-Gg: AZFdTZfov0BCQDpMG0r9koosow7b5Sk8mznbBwyhIhZGWvJZgWbxZ4VyndRMyiVzkMe
	hbfnhRVDJaoFCa84Au/ef6r3AKYgSJlVeXzo9/yq/KZS90RyWeMoJI7O/e8aRZszGhKh+nbRWSY
	+n5vlWS1wGypdfa0djG5Wo0scqWzek+uuN/j7S8Pna5K02pKsppE18ZFVpo8phnAb1k+7ttR5RL
	gPDKzyvfKERLfSe4M/omC6JHh0P1ey6zeOfJuPfOXdyEtLXeOlyC+L+gMk87lXmlqHvwU1difDH
	YZP1VIi10xY9WAn7IgKxzOQ9dWFhkamM9GUHuRJLCv+aSP5CCj1m9vNeTqsBN7PbZTia34JLboa
	Dqs7ispY6LV5g0WaTx7BYRKpgHJkc0FX2X1/p3fumxREW0fcoPs336/mf4cc/5YLyeS/K9MATjp
	PwckUPQ+n2NSYuWOYNBCmC51sPrTZAybPxVCUEYttNE5IgxH9wOOu4WcAnyM68B8ul2NgiYOcLm
	MIyYDcGUPgvuLK4Y6Wqjs9gQa91I2XhbD6AzJmBQLAUtEGpo78SeDD8yFLEArTRS2DrSkRznw2P
	OxO01Oo89dAPjz73ArbR8KdW3buD8QBf7YrScihCwiXdAs7zEd+t6k8ii0JyY0Hfjic4vFAIyzx
	XPhHz7y/qhc/6Qc6BVWjS8pBUHKK8IUam9+urZQeL4XtUY/SoMAANhSczxi+eQZcPAV14RKHbKF
	hr7hhUKQkQ0qCikHlaYV3iiuhUDT9XCH+WJSHnZ73HA5uJ2u/dhSoMcJk=
X-Received: by 2002:a05:6870:7192:b0:493:5dc4:e58e with SMTP id 586e51a60fabf-4f514871180mr876473fac.37.1796791268728;
        Tue, 08 Dec 2026 20:41:08 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c230c5cdsm1303798fac.17.2026.12.08.20.41.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 20:41:08 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 08 Dec 2026 21:40:59 -0700
Subject: [PATCH v4 1/3] mtd: serialize dynamic partition registration with
 removal
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261208-submit-mtd-partition-publication-v1-v4-1-75c711c0a746@gmail.com>
References: <20261208-submit-mtd-partition-publication-v1-v4-0-75c711c0a746@gmail.com>
In-Reply-To: <20261208-submit-mtd-partition-publication-v1-v4-0-75c711c0a746@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>
Cc: Amit Kumar Mahapatra <amit.kumar-mahapatra@amd.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Yuqiang Sun <izaiahsun@gmail.com>, linux-mtd@lists.infradead.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_204114_284684_46031985 
X-CRM114-Status: GOOD (  20.96  )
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

If a BLKPG partition update runs while the flash driver is being
removed, a new partition can stay registered after the driver frees the
master, or removal can free it while the ioctl is still adding its sysfs
files.

mtd_add_partition() links the partition into the master's list before
registering it and adding those files. Removal can unlink it before it
is registered, leaving the ioctl to register it afterwards, or delete
it before the files are added. An update that starts after removal has
deleted the existing partitions is not refused either. With
CONFIG_MTD_PARTITIONED_MASTER, a partition added while the master's
partitions are still being parsed can be left behind in the same way
if registration then fails.

Accept BLKPG updates only after mtd_device_parse_register() has
succeeded and until mtd_device_unregister() starts. The native and
compat ioctls hold the master's chrdev_lock across BLKPG and every other
command, so removal takes that lock to wait for an ioctl in progress on
the master or its partitions, then refuses new updates with -ENODEV.

Fixes: 5daa7b21496a ("mtd: prepare partition add and del functions for ioctl requests")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdchar.c   | 5 +++++
 drivers/mtd/mtdcore.c   | 9 +++++++++
 include/linux/mtd/mtd.h | 4 ++++
 3 files changed, 18 insertions(+)

diff --git a/drivers/mtd/mtdchar.c b/drivers/mtd/mtdchar.c
index bf01e6ac7293..5bde1973559c 100644
--- a/drivers/mtd/mtdchar.c
+++ b/drivers/mtd/mtdchar.c
@@ -541,6 +541,7 @@ static int get_oobinfo(struct mtd_info *mtd, struct nand_oobinfo *to)
 static int mtdchar_blkpg_ioctl(struct mtd_info *mtd,
 			       struct blkpg_ioctl_arg *arg)
 {
+	struct mtd_info *master = mtd_get_master(mtd);
 	struct blkpg_partition p;
 
 	if (!capable(CAP_SYS_ADMIN))
@@ -549,6 +550,10 @@ static int mtdchar_blkpg_ioctl(struct mtd_info *mtd,
 	if (copy_from_user(&p, arg->data, sizeof(p)))
 		return -EFAULT;
 
+	lockdep_assert_held(&master->master.chrdev_lock);
+	if (!master->master.partition_updates_allowed)
+		return -ENODEV;
+
 	switch (arg->op) {
 	case BLKPG_ADD_PARTITION:
 
diff --git a/drivers/mtd/mtdcore.c b/drivers/mtd/mtdcore.c
index b170c3144ca8..3033e19ae35a 100644
--- a/drivers/mtd/mtdcore.c
+++ b/drivers/mtd/mtdcore.c
@@ -1180,6 +1180,10 @@ int mtd_device_parse_register(struct mtd_info *mtd, const char * const *types,
 		register_reboot_notifier(&mtd->reboot_notifier);
 	}
 
+	mutex_lock(&mtd->master.chrdev_lock);
+	mtd->master.partition_updates_allowed = true;
+	mutex_unlock(&mtd->master.chrdev_lock);
+
 out:
 	if (ret) {
 		nvmem_unregister(mtd->otp_user_nvmem);
@@ -1206,6 +1210,11 @@ int mtd_device_unregister(struct mtd_info *master)
 {
 	int err;
 
+	/* BLKPG runs under chrdev_lock: let it finish and refuse new updates */
+	mutex_lock(&master->master.chrdev_lock);
+	master->master.partition_updates_allowed = false;
+	mutex_unlock(&master->master.chrdev_lock);
+
 	if (master->_reboot) {
 		unregister_reboot_notifier(&master->reboot_notifier);
 		memset(&master->reboot_notifier, 0, sizeof(master->reboot_notifier));
diff --git a/include/linux/mtd/mtd.h b/include/linux/mtd/mtd.h
index 8d10d9d2e830..f08cc9d5497e 100644
--- a/include/linux/mtd/mtd.h
+++ b/include/linux/mtd/mtd.h
@@ -224,6 +224,9 @@ struct mtd_part {
  *		     not only the master partition list, but also all
  *		     sub-partitions.
  * @suspended: set to 1 when the device is suspended, 0 otherwise
+ * @partition_updates_allowed: set while BLKPG may add or delete partitions,
+ *			       from successful registration until removal
+ *			       starts. Protected by chrdev_lock.
  *
  * This struct is embedded in mtd_info and contains master-specific
  * properties/fields. The master is the root MTD device from the MTD partition
@@ -233,6 +236,7 @@ struct mtd_master {
 	struct mutex partitions_lock;
 	struct mutex chrdev_lock;
 	unsigned int suspended : 1;
+	bool partition_updates_allowed;
 };
 
 struct mtd_info {

-- 
2.53.0


______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
