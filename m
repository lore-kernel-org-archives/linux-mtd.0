Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA884606A691
	for <linux-mtd@archiver.kernel.org>; Wed, 30 Dec 2026 10:48:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ob7ou1wf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mkwWDymw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=nJQjhoFi7VFLrojX6+0H3iTap2yIInp1jpMc0LSRNbE=; b=Ob7ou1wfP8lE+lCKrJONyJHuZV
	W/b0551ATRTimBHS7EuB1RyEZXV6C94Pl9jzGIBHodggSduCbQZhCccrm89ym8nGNG/pZUc3hl62W
	fAZrmpExvxkaKUdRn440EIDRn+QZor+4wyLtkDTtgW8wl7/XaVu5P0m6xXz7EjzO/e/ou4Utwx863
	X3Ua9s9VENnyOIxdP9knB5ccCA51ZjNtsjZqjAN1vlsbeeci+vqwvQWsMiUPjB5D2Xn5nwiLyPuBu
	/ONkaHEqPW6vWSkZ7Z4zPDEUoPqVQalPzH/UkKDVu9rcjfz0XBbZIxPK7IiyAUIK5s0Di5usC7njn
	LlGpV9bQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirDu-00000005Tdi-3xaP;
	Wed, 30 Dec 2026 10:48:02 +0000
Received: from mail-pg1-x535.google.com ([2607:f8b0:4864:20::535])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirDh-00000005TWs-0fH2
	for linux-mtd@lists.infradead.org;
	Wed, 30 Dec 2026 10:47:50 +0000
Received: by mail-pg1-x535.google.com with SMTP id 41be03b00d2f7-cd69954c755so5433880a12.3
        for <linux-mtd@lists.infradead.org>; Wed, 30 Dec 2026 02:47:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798627668; x=1799232468; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bs/yQbF6XP9x1S8kxNPTY7QEhsht7rxzPdnvQ2XivKY=;
        b=mkwWDymwUGXwnd/U/fwJ1dYSMJXhI4jUugEAMW5yZ2U1RQBnUieX7OAqLPEvHYGKrI
         AOy3cXqKd27rfU7OYJNOt0vwvWaR1h5xKCKsLVxjgFbluvJvaKOW2jf/mNqNaNlWD8wk
         PfDR9GBWCcOlILicDbcD8g8KhsGfnX+/0D0hjTYhk6g6fc1eG4Auf+l1020lnDpdsdRs
         Z0KYbqCW1NFo1PXDC/xV0TZGRwMaMFM/DO8KzNFY1xjOVJ6RKX905QZSmJQdD+a218YK
         /UprO6pZ+8GgeZInvusuCX5ETqcaaYIhVp8X02JctP84x50KO5oO1FluCOqJBw4e5mk/
         RVLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627668; x=1799232468;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bs/yQbF6XP9x1S8kxNPTY7QEhsht7rxzPdnvQ2XivKY=;
        b=a8dmxGCGEeGIb2h8ejJIvoPBsWh45I7RUyzDZm2uQv/8Unn+MFg/clj+VHDTwiMW5j
         H0xZetLmufwhnhLrEH00U3N2wMS1H6ge0g0vO+sDq+27I4rbR8sZ9hFYddIlBxe9Qoi5
         dzhP+gdkdBr2o7mPeuHVX2TC4Vxv1D1GPKrfuTLVPx8CGGg7tcMidzCh86oQFLkAxw8X
         B8JkzAXvQ+IjKPAvwQkU0XEUakHPyUDoEKXZfdRR9oNmsKpTGGTlSEEGZTlOr9ewssJw
         /UtBnFgjnD5sr5cCewUt5mdkMKcR0owXqnvNXtWCDAhb8jzTwhMSS2hAbOHe7G5JE8Y+
         74ww==
X-Forwarded-Encrypted: i=1; AL+hErGflNqRQKIAfOUTaFLu4/MxnGPX0F4yZgsTVtfyPGc6QTHGIgxhjlxwGlxl5xPoRfDcfZ9k2tTHqIM=@lists.infradead.org
X-Gm-Message-State: AB4q+uHzYC615+cxLsUqkLbfUPCrk9Z32sS8z3WdyZWBanR5PP+CgJ5C
	Uv/WuyQeONYk6rojgIF/rj+Vqal6lOk2lv9D1mmIRAFgpz9HsbG+5qJg
X-Gm-Gg: AZFdTZfVEKuivg+V5+o5pUSa0Z3mtPQPZ5FX13oFH5WNNJ9HDH+Yrf9XmrESIjxjqMk
	H4nCVewC/+piupGGQVWCrdBEqAjaHbirDEMPhM8sDMHl9NJ81am5CEAS+8+oC5lbnnrghRMcT+3
	6dhUo1MJag1L9/AqpLSy1TLh+tiM7aMC94cvSCHGtJgGkCd2fV0C0Nrn2opvy+WdlenLhTkmfEm
	PpkCNRkfgIby9qUpkxQ2qoimc9hsiNAy2XIhYlAdsa1aqUcf7bpPxoVR7gOAdgoWnYAuHpf+naY
	1ROHeaeK4pAK0JAkDihVAumhXrEBVWrBoRsV/bi5KN02V6azS2JX+ZVKe8JOtc6filbJozKSDEF
	1F/gHk2Djr8YdrNRhykGcF36MngR+J2cxn5+GP5mud/rAG7SenXpTowfgiqLZN/gFh2U/zjTXgI
	fkyRjg1LL0MrDbf/ME9SJI7SGtV8wzaizD+EEwdDBJ15vYX8PF73VQ1Og7K3MWDZR8u58baTczw
	OMnrA0IFcY1WtmmbHQucV3X4fonlb105pb+Vu/930jmJNKmMW3bUiH7A8x1lOyn7FLv1qiTZhbk
	wnbD0o1OfCRoy+cHlJLQhlpr8h1xw7SdT4CEMKmqhisOLNmWA5Qe9o7RUsFN
X-Received: by 2002:a05:6a21:8281:b0:42a:558d:fe6d with SMTP id adf61e73a8af0-430ddb173demr23568633637.52.1798627667420;
        Wed, 30 Dec 2026 02:47:47 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4633e8666sm10630440a12.10.2026.12.30.02.47.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:47:47 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Richard Weinberger <richard@nod.at>,
	Zhihao Cheng <chengzhihao1@huawei.com>
Cc: Miquel Raynal <miquel.raynal@bootlin.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>
Subject: [PATCH] ubi: Fix races in volume update and atomic LEB change
Date: Wed, 30 Dec 2026 18:47:40 +0800
Message-Id: <20261230104740.428001-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_024749_219638_01DDC79E 
X-CRM114-Status: GOOD (  24.51  )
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

get_exclusive() prevents other users from opening a volume, but does
not serialize operations on the same volume descriptor.

Starting a zero-length volume update during an atomic LEB change
overwrites vol->upd_buf and frees the new buffer while leaving
changing_leb set, so vol_cdev_release() frees vol->upd_buf a second
time. Concurrent writes can also race on vol->upd_buf and
vol->upd_received.

Serialize volume updates and atomic LEB changes with a per-volume
mutex and reject new operations while either is in progress. Replace
the updating, changing_leb, and direct_writes bitfields with booleans
so flags updated under different locks cannot race.

Free vol->upd_buf and drop exclusive mode if starting an operation
fails, and clear vol->upd_buf after freeing it. Only notify listeners
of a zero-length update on success.

Fixes: 801c135ce73d ("UBI: Unsorted Block Images")
Fixes: e653879c2697 ("UBI: implement atomic LEB change ioctl")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
 drivers/mtd/ubi/cdev.c | 56 +++++++++++++++++++++++++++++++++---------
 drivers/mtd/ubi/ubi.h  |  9 ++++---
 drivers/mtd/ubi/upd.c  | 37 ++++++++++++++++------------
 drivers/mtd/ubi/vmt.c  |  1 +
 drivers/mtd/ubi/vtbl.c |  2 ++
 5 files changed, 74 insertions(+), 31 deletions(-)

diff --git a/drivers/mtd/ubi/cdev.c b/drivers/mtd/ubi/cdev.c
index 8dd005e..64ba4b5 100644
--- a/drivers/mtd/ubi/cdev.c
+++ b/drivers/mtd/ubi/cdev.c
@@ -122,19 +122,23 @@ static int vol_cdev_release(struct inode *inode, struct file *file)
 	dbg_gen("release device %d, volume %d, mode %d",
 		vol->ubi->ubi_num, vol->vol_id, desc->mode);
 
+	mutex_lock(&vol->upd_mutex);
 	if (vol->updating) {
 		ubi_warn(vol->ubi, "update of volume %d not finished, volume is damaged",
 			 vol->vol_id);
 		ubi_assert(!vol->changing_leb);
 		vol->updating = 0;
 		vfree(vol->upd_buf);
+		vol->upd_buf = NULL;
 	} else if (vol->changing_leb) {
 		dbg_gen("only %lld of %lld bytes received for atomic LEB change for volume %d:%d, cancel",
 			vol->upd_received, vol->upd_bytes, vol->ubi->ubi_num,
 			vol->vol_id);
 		vol->changing_leb = 0;
 		vfree(vol->upd_buf);
+		vol->upd_buf = NULL;
 	}
+	mutex_unlock(&vol->upd_mutex);
 
 	ubi_close_volume(desc);
 	return 0;
@@ -324,12 +328,16 @@ static ssize_t vol_cdev_write(struct file *file, const char __user *buf,
 			      size_t count, loff_t *offp)
 {
 	int err = 0;
+	ssize_t ret;
 	struct ubi_volume_desc *desc = file->private_data;
 	struct ubi_volume *vol = desc->vol;
 	struct ubi_device *ubi = vol->ubi;
 
-	if (!vol->updating && !vol->changing_leb)
+	mutex_lock(&vol->upd_mutex);
+	if (!vol->updating && !vol->changing_leb) {
+		mutex_unlock(&vol->upd_mutex);
 		return vol_cdev_direct_write(file, buf, count, offp);
+	}
 
 	if (vol->updating)
 		err = ubi_more_update_data(ubi, vol, buf, count);
@@ -339,19 +347,21 @@ static ssize_t vol_cdev_write(struct file *file, const char __user *buf,
 	if (err < 0) {
 		ubi_err(ubi, "cannot accept more %zd bytes of data, error %d",
 			count, err);
-		return err;
+		ret = err;
+		goto out_unlock;
 	}
 
+	ret = count;
 	if (err) {
 		/*
 		 * The operation is finished, @err contains number of actually
 		 * written bytes.
 		 */
-		count = err;
+		ret = err;
 
 		if (vol->changing_leb) {
 			revoke_exclusive(desc, UBI_READWRITE);
-			return count;
+			goto out_unlock;
 		}
 
 		/*
@@ -359,8 +369,10 @@ static ssize_t vol_cdev_write(struct file *file, const char __user *buf,
 		 * as we want to make sure what we wrote was correctly written.
 		 */
 		err = ubi_check_volume(ubi, vol->vol_id);
-		if (err < 0)
-			return err;
+		if (err < 0) {
+			ret = err;
+			goto out_unlock;
+		}
 
 		if (err) {
 			ubi_warn(ubi, "volume %d on UBI device %d is corrupted",
@@ -372,7 +384,9 @@ static ssize_t vol_cdev_write(struct file *file, const char __user *buf,
 		revoke_exclusive(desc, UBI_READWRITE);
 	}
 
-	return count;
+out_unlock:
+	mutex_unlock(&vol->upd_mutex);
+	return ret;
 }
 
 static long vol_cdev_ioctl(struct file *file, unsigned int cmd,
@@ -413,15 +427,22 @@ static long vol_cdev_ioctl(struct file *file, unsigned int cmd,
 			break;
 		}
 
+		mutex_lock(&vol->upd_mutex);
+		if (vol->updating || vol->changing_leb) {
+			err = -EBUSY;
+			goto out_unlock;
+		}
+
 		err = get_exclusive(desc);
 		if (err < 0)
-			break;
+			goto out_unlock;
 
 		err = ubi_start_update(ubi, vol, bytes);
-		if (bytes == 0) {
+		if (!err && bytes == 0)
 			ubi_volume_notify(ubi, vol, UBI_VOLUME_UPDATED);
+		if (err || bytes == 0)
 			revoke_exclusive(desc, UBI_READWRITE);
-		}
+		mutex_unlock(&vol->upd_mutex);
 		break;
 	}
 
@@ -449,13 +470,20 @@ static long vol_cdev_ioctl(struct file *file, unsigned int cmd,
 		    req.bytes < 0 || req.bytes > vol->usable_leb_size)
 			break;
 
+		mutex_lock(&vol->upd_mutex);
+		if (vol->updating || vol->changing_leb) {
+			err = -EBUSY;
+			goto out_unlock;
+		}
+
 		err = get_exclusive(desc);
 		if (err < 0)
-			break;
+			goto out_unlock;
 
 		err = ubi_start_leb_change(ubi, vol, &req);
-		if (req.bytes == 0)
+		if (err || req.bytes == 0)
 			revoke_exclusive(desc, UBI_READWRITE);
+		mutex_unlock(&vol->upd_mutex);
 		break;
 	}
 
@@ -581,6 +609,10 @@ static long vol_cdev_ioctl(struct file *file, unsigned int cmd,
 		break;
 	}
 	return err;
+
+out_unlock:
+	mutex_unlock(&vol->upd_mutex);
+	return err;
 }
 
 /**
diff --git a/drivers/mtd/ubi/ubi.h b/drivers/mtd/ubi/ubi.h
index 8a9ac60..cd76c9d 100644
--- a/drivers/mtd/ubi/ubi.h
+++ b/drivers/mtd/ubi/ubi.h
@@ -304,6 +304,7 @@ struct ubi_eba_leb_desc {
  *                atomic LEB change
  * @upd_buf: update buffer which is used to collect update data or data for
  *           atomic LEB change
+ * @upd_mutex: serializes volume update and atomic LEB change operations
  *
  * @eba_tbl: EBA table of this volume (LEB->PEB mapping)
  * @skip_check: %1 if CRC check of this static volume should be skipped.
@@ -355,15 +356,17 @@ struct ubi_volume {
 	long long upd_bytes;
 	long long upd_received;
 	void *upd_buf;
+	/* Serializes volume update and atomic LEB change state */
+	struct mutex upd_mutex;
 
 	struct ubi_eba_table *eba_tbl;
 	unsigned int skip_check:1;
 	unsigned int checked:1;
 	unsigned int corrupted:1;
 	unsigned int upd_marker:1;
-	unsigned int updating:1;
-	unsigned int changing_leb:1;
-	unsigned int direct_writes:1;
+	bool updating;
+	bool changing_leb;
+	bool direct_writes;
 
 #ifdef CONFIG_MTD_UBI_FASTMAP
 	unsigned long *checkmap;
diff --git a/drivers/mtd/ubi/upd.c b/drivers/mtd/ubi/upd.c
index 962f693..8cc2ebd 100644
--- a/drivers/mtd/ubi/upd.c
+++ b/drivers/mtd/ubi/upd.c
@@ -121,32 +121,29 @@ int ubi_start_update(struct ubi_device *ubi, struct ubi_volume *vol,
 	vol->updating = 1;
 
 	vol->upd_buf = vmalloc(ubi->leb_size);
-	if (!vol->upd_buf)
-		return -ENOMEM;
+	if (!vol->upd_buf) {
+		err = -ENOMEM;
+		goto out_free;
+	}
 
 	err = set_update_marker(ubi, vol);
 	if (err)
-		return err;
+		goto out_free;
 
 	/* Before updating - wipe out the volume */
 	for (i = 0; i < vol->reserved_pebs; i++) {
 		err = ubi_eba_unmap_leb(ubi, vol, i);
 		if (err)
-			return err;
+			goto out_free;
 	}
 
 	err = ubi_wl_flush(ubi, UBI_ALL, UBI_ALL);
 	if (err)
-		return err;
+		goto out_free;
 
 	if (bytes == 0) {
 		err = clear_update_marker(ubi, vol, 0);
-		if (err)
-			return err;
-
-		vfree(vol->upd_buf);
-		vol->updating = 0;
-		return 0;
+		goto out_free;
 	}
 
 	vol->upd_ebs = div_u64(bytes + vol->usable_leb_size - 1,
@@ -154,6 +151,12 @@ int ubi_start_update(struct ubi_device *ubi, struct ubi_volume *vol,
 	vol->upd_bytes = bytes;
 	vol->upd_received = 0;
 	return 0;
+
+out_free:
+	vfree(vol->upd_buf);
+	vol->upd_buf = NULL;
+	vol->updating = 0;
+	return err;
 }
 
 /**
@@ -175,15 +178,15 @@ int ubi_start_leb_change(struct ubi_device *ubi, struct ubi_volume *vol,
 	if (req->bytes == 0)
 		return ubi_eba_atomic_leb_change(ubi, vol, req->lnum, NULL, 0);
 
-	vol->upd_bytes = req->bytes;
-	vol->upd_received = 0;
-	vol->changing_leb = 1;
-	vol->ch_lnum = req->lnum;
-
 	vol->upd_buf = vmalloc(ALIGN((int)req->bytes, ubi->min_io_size));
 	if (!vol->upd_buf)
 		return -ENOMEM;
 
+	vol->upd_bytes = req->bytes;
+	vol->upd_received = 0;
+	vol->ch_lnum = req->lnum;
+	vol->changing_leb = 1;
+
 	return 0;
 }
 
@@ -358,6 +361,7 @@ int ubi_more_update_data(struct ubi_device *ubi, struct ubi_volume *vol,
 		vol->updating = 0;
 		err = to_write;
 		vfree(vol->upd_buf);
+		vol->upd_buf = NULL;
 	}
 
 	return err;
@@ -414,6 +418,7 @@ int ubi_more_leb_change_data(struct ubi_device *ubi, struct ubi_volume *vol,
 		vol->changing_leb = 0;
 		err = count;
 		vfree(vol->upd_buf);
+		vol->upd_buf = NULL;
 	}
 
 	return err;
diff --git a/drivers/mtd/ubi/vmt.c b/drivers/mtd/ubi/vmt.c
index 50192b9..c3df210 100644
--- a/drivers/mtd/ubi/vmt.c
+++ b/drivers/mtd/ubi/vmt.c
@@ -175,6 +175,7 @@ int ubi_create_volume(struct ubi_device *ubi, struct ubi_mkvol_req *req)
 	vol = kzalloc_obj(struct ubi_volume);
 	if (!vol)
 		return -ENOMEM;
+	mutex_init(&vol->upd_mutex);
 
 	device_initialize(&vol->dev);
 	vol->dev.release = vol_release;
diff --git a/drivers/mtd/ubi/vtbl.c b/drivers/mtd/ubi/vtbl.c
index 06d87a3..15f44e3 100644
--- a/drivers/mtd/ubi/vtbl.c
+++ b/drivers/mtd/ubi/vtbl.c
@@ -534,6 +534,7 @@ static int init_volumes(struct ubi_device *ubi,
 		vol = kzalloc_obj(struct ubi_volume);
 		if (!vol)
 			return -ENOMEM;
+		mutex_init(&vol->upd_mutex);
 
 		vol->reserved_pebs = be32_to_cpu(vtbl[i].reserved_pebs);
 		vol->alignment = be32_to_cpu(vtbl[i].alignment);
@@ -626,6 +627,7 @@ static int init_volumes(struct ubi_device *ubi,
 	vol = kzalloc_obj(struct ubi_volume);
 	if (!vol)
 		return -ENOMEM;
+	mutex_init(&vol->upd_mutex);
 
 	vol->reserved_pebs = UBI_LAYOUT_VOLUME_EBS;
 	vol->alignment = UBI_LAYOUT_VOLUME_ALIGN;
-- 
2.34.1



______________________________________________________
Linux MTD discussion mailing list
http://lists.infradead.org/mailman/listinfo/linux-mtd/
