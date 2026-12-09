Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822404;
	b=co+5btKLC4UmLeI1UnDMDU0eHCo98cnvg+caDDYO2CvNWaphaS/15Kz5ahFTbfnBhUQ0
	 mJOwMXIH+KzewdT4xORuKHksyWHrTtfSncqHHIHYoxM+DLtMnVWL27Ad8pmlWMGC5qV6L
	 bKKVfVSmdsEUQ15SEIL5yXe+eK1879jp2Fk0T5NDjZxr58ncHNPJdn8EA2/bhH1DizmLn
	 rk5XddK+Mp8FUKef+KMXthZS9LvwdaF/0tQq+whL/cfDq7qlBDBpeQ6VcMgaB+bt+XYHj
	 Ay2STaDGIkSoVIcPdsjfyq+8tLLbdJoc9sSg0E1WITaUSc+N87ejEy/Pvv27VQPm0mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822404;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hN4qfMdBNM6whAMp6wuRl3T/qjYh49IkD2XZaiePCUU=;
	b=2gbXis06MOOByp6YYYXNfpeFEE9DpMB/oNps80D2WXHQPuOZNH3GCr8+JeE7vBzkSSlV
	 L8P6In7e/Ejm/69ItHas2Y+D044RZhc1ri3AUDz5CNU3ZZL4ZaQPCeSl3vno0/SSUJyIk
	 MUSrZ009B0zV1+blVXyOiCugQuy/9on3piiQXDIPTgAVDBoRvh9Nrf2KKAqJ53hZPcpR7
	 mIhuDbP3rswODvJEgBXtVpW3m0J2tR35oqmrwi4u9FfhWCZFeSnMF+EaNFQ7E5qRTLz88
	 jB3N4YAaGCUE7Nz0EEMWNLFSkZ0EQKYdGwlC1GpcsjY6rxKIEhYZ4ch0D/v/3B4a+Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=tBF4u7Ro;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=V9rGHS6d;
	arc=none smtp.remote-ip=125.209.209.74
Received: from cvsmtppost106.wmail.worksmobile.com (cvsmtppost106.wmail.worksmobile.com [125.209.209.74])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B30F6606A33A
	for <autofs@vger.kernel.org>; Wed,  9 Dec 2026 13:20:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B30F6606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=tBF4u7Ro;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=V9rGHS6d
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796822395;
	bh=dmyI0pYq6mKBficmG/QNZ58Go8PflPaTIn1Ht1VD2MA=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=tBF4u7RoKEt6BWb0d5Hy2JG7gLrC3g9LIeGO95ZVzlrmOLf+MlkUgx/dDLVOygBH1
	 nhfOTFz+D8YUhXmsckYqMu+/K2e3Mie93jpoXqsb8EJ0Pf4NUlXetXmqWKN2XdSwep
	 scJODMbPSzw2fuvxfZ0e3bixkdtEZNHLJOJdvV3qXyCjLgvxJud2QtV7FMoSf0z/JL
	 56CFE7gp9uGRXOb1mzqD28b4GVdhtXEJH0BRclKCRKhV2sS7UwMISFU4QoHpwBEMvs
	 FCmExc14a/SwAx/CWV0xUo8dCuYyndGZQWkZtISywZySO8k9bbNBeTmq7A+6WnUNc2
	 h61Str84VZk1Q==
Received: from kr1-hmac-real-1 ([10.174.201.129])
  by cvsmtppost106.wmail.worksmobile.com with ESMTP id G+7zHRBnRFmZjHbsOm3FQw
  for <autofs@vger.kernel.org>;
  Wed, 09 Dec 2026 13:19:55 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796822395; bh=dmyI0pYq6mKBficmG/QNZ58Go8PflPaTIn1Ht1VD2MA=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=V9rGHS6d0fI6GMrBqlsCqtgH60ApSi2QAFlpNzOiXd7VxCWU/mi/93cx7sqknIiV8
	 BmZ2LUCSH2Ex0wx7KkjmZe78viGER4M9aE5zc7XpO5wCKKxB8BSeuPVpHJc12Zj13M
	 CtnCULFGpads9q4X/451JOld+gdJR364l59VB60RZhkN5Ubi0mX5sGgvMcZcAeqhzI
	 6CAp16XQgGNMDms5FVT0okk17Y0U8BAEzz+swxiXZ3xHS4WAVSOzemAIsb5LG5qc+h
	 7NY2w2uWEyF6ScAgVW2N32KvIwkScuGkgzGi8r72+rSrNS8/0KTAmEkMBDBf//AzQa
	 TB5ldJXuODP6w==
X-Session-ID: +QCf6oz4RP2bFNldmstLTg
X-Works-Send-Opt: w/bXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjA3YKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: zXK/FqMlFqJZ+Hm9axvl+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp101.wmail.worksmobile.com with ESMTP id +QCf6oz4RP2bFNldmstLTg
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Wed, 09 Dec 2026 13:19:55 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Ian Kent <raven@themaw.net>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Christian Brauner <brauner@kernel.org>,
	autofs@vger.kernel.org
Subject: [PATCH v2] autofs: use a generation counter for expiry waiters
Date: Wed,  9 Dec 2026 22:19:54 +0900
Message-ID: <179682111576.1891884.11098169350984420946@skku.edu>
X-Mailing-List: autofs@vger.kernel.org
List-Id: <autofs.vger.kernel.org>
List-Post: <mailto:autofs@vger.kernel.org>
List-Help: <mailto:autofs+help@vger.kernel.org>
List-Subscribe: <mailto:autofs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:autofs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:autofs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

autofs_expire_direct() and autofs_expire_indirect() call
init_completion() on the per-dentry expire_complete each time they
select the dentry for expiry.  The daemon may issue two consecutive
forced AUTOFS_IOC_EXPIRE_MULTI calls on the same dentry, the second as
soon as the first returns.  A path walker in ->d_manage() that waited
in autofs_wait() for the first expire may have been woken but not run
yet when the second expire calls init_completion() again.

If the walker reaches wait_for_completion() after that reset, done is
0 again and it sleeps until the second expire completes, although it
never waited for that expire:

  INFO: task test:117 blocked for more than 2 seconds.
  Call Trace:
   __schedule (kernel/sched/core.c:7437)
   schedule (kernel/sched/core.c:7529)
   schedule_timeout (kernel/time/sleep_timeout.c:75)
   wait_for_completion (kernel/sched/completion.c:153)
   autofs_expire_wait (fs/autofs/expire.c:521)
   do_expire_wait (fs/autofs/root.c:275)
   autofs_d_manage (fs/autofs/root.c:445)

If the walker is already inside wait_for_completion(), complete_all()
wakes it and it retakes x->wait.lock.  init_completion() runs under
fs_lock only, so the second expire can re-initialize x->wait.lock while
the woken walker holds it:

  BUG: spinlock already unlocked on CPU#1, test/135
  Call Trace:
   do_raw_spin_unlock.cold (kernel/locking/spinlock_debug.c:141)
   _raw_spin_unlock_irq (kernel/locking/spinlock.c:229)
   wait_for_completion (kernel/sched/completion.c:153)
   autofs_expire_wait (fs/autofs/expire.c:521)

Initialize a waitqueue once with the autofs inode info and track
completed expiries with a sequence number.  Waiters snapshot the
sequence while the expiry flag is protected by fs_lock and wait for it
to change.  Starting another expiry no longer resets shared waiter
state.

Fixes: 6e60a9ab5f5d ("autofs4: fix direct mount pending expire race")
Acked-by: Ian Kent <raven@themaw.net>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
Changes in v2:
- Correct the description: complete_all() unlinks the waiters, so the
  "spinlock already unlocked" report comes from init_completion()
  re-initializing x->wait.lock while a woken waiter holds it, not from
  a waiter left on the list.  Describe the two consecutive forced
  AUTOFS_IOC_EXPIRE_MULTI calls and the ->d_manage() walker that has
  been woken but not run yet (Ian Kent).
- Add Acked-by from Ian Kent.
- No code change.

v1: https://lore.kernel.org/all/179614474316.1073622.11322846050700317549@skku.edu/
Review thread (scenario and reproducer): https://lore.kernel.org/all/179614474316.1073622.11322846050700317549@skku.edu/T/

The issue was found by an LLM-guided test generator that we are
developing as a research prototype.  The reproducer mounts an indirect
autofs instance and schedules two expiry generations around a path
walker.  Without the patch the walker can miss the first generation and
remain in wait_for_completion(); with the patch it observes the sequence
change and returns.

Found and tested on mainline fe6ff8d5d675 (v7.4-rc5, with lockdep); the
patch is against mainline 19cc08c1a6a6.

 fs/autofs/autofs_i.h |  4 ++--
 fs/autofs/expire.c   | 13 ++++++++-----
 fs/autofs/inode.c    |  1 +
 3 files changed, 11 insertions(+), 7 deletions(-)

diff --git a/fs/autofs/autofs_i.h b/fs/autofs/autofs_i.h
index 4fd555528c5d..7729a876545d 100644
--- a/fs/autofs/autofs_i.h
+++ b/fs/autofs/autofs_i.h
@@ -23,7 +23,6 @@
 #include <linux/mutex.h>
 #include <linux/spinlock.h>
 #include <linux/list.h>
-#include <linux/completion.h>
 #include <linux/file.h>
 #include <linux/magic.h>
 #include <linux/fs_context.h>
@@ -59,7 +58,8 @@ struct autofs_info {
 	struct dentry	*dentry;
 	int		flags;
 
-	struct completion expire_complete;
+	wait_queue_head_t expire_wait;
+	unsigned long expire_seq;
 
 	struct list_head active;
 
diff --git a/fs/autofs/expire.c b/fs/autofs/expire.c
index 5c2d459e1e48..de7d3dc7c137 100644
--- a/fs/autofs/expire.c
+++ b/fs/autofs/expire.c
@@ -296,7 +296,6 @@ static struct dentry *autofs_expire_direct(struct super_block *sb,
 		if (!autofs_direct_busy(mnt, root, timeout, how)) {
 			spin_lock(&sbi->fs_lock);
 			ino->flags |= AUTOFS_INF_EXPIRING;
-			init_completion(&ino->expire_complete);
 			spin_unlock(&sbi->fs_lock);
 			return root;
 		}
@@ -481,7 +480,6 @@ static struct dentry *autofs_expire_indirect(struct super_block *sb,
 found:
 	pr_debug("returning %p %pd\n", expired, expired);
 	ino->flags |= AUTOFS_INF_EXPIRING;
-	init_completion(&ino->expire_complete);
 	spin_unlock(&sbi->fs_lock);
 	return expired;
 }
@@ -491,6 +489,7 @@ int autofs_expire_wait(const struct path *path, int rcu_walk)
 	struct dentry *dentry = path->dentry;
 	struct autofs_sb_info *sbi = autofs_sbi(dentry->d_sb);
 	struct autofs_info *ino = autofs_dentry_ino(dentry);
+	unsigned long expire_seq;
 	int status;
 	int state;
 
@@ -513,12 +512,14 @@ int autofs_expire_wait(const struct path *path, int rcu_walk)
 		goto retry;
 	}
 	if (state & AUTOFS_INF_EXPIRING) {
+		expire_seq = ino->expire_seq;
 		spin_unlock(&sbi->fs_lock);
 
 		pr_debug("waiting for expire %p name=%pd\n", dentry, dentry);
 
 		status = autofs_wait(sbi, path, NFY_NONE);
-		wait_for_completion(&ino->expire_complete);
+		wait_event(ino->expire_wait,
+			   READ_ONCE(ino->expire_seq) != expire_seq);
 
 		pr_debug("expire done status=%d\n", status);
 
@@ -564,7 +565,8 @@ int autofs_expire_run(struct super_block *sb,
 	/* avoid rapid-fire expire attempts if expiry fails */
 	ino->last_used = jiffies;
 	ino->flags &= ~(AUTOFS_INF_EXPIRING|AUTOFS_INF_WANT_EXPIRE);
-	complete_all(&ino->expire_complete);
+	ino->expire_seq++;
+	wake_up_all(&ino->expire_wait);
 	spin_unlock(&sbi->fs_lock);
 
 	dput(dentry);
@@ -596,7 +598,8 @@ int autofs_do_expire_multi(struct super_block *sb, struct vfsmount *mnt,
 		/* avoid rapid-fire expire attempts if expiry fails */
 		ino->last_used = jiffies;
 		ino->flags &= ~(AUTOFS_INF_EXPIRING|AUTOFS_INF_WANT_EXPIRE);
-		complete_all(&ino->expire_complete);
+		ino->expire_seq++;
+		wake_up_all(&ino->expire_wait);
 		spin_unlock(&sbi->fs_lock);
 		dput(dentry);
 	}
diff --git a/fs/autofs/inode.c b/fs/autofs/inode.c
index 066c16f2ea56..c7b574153aaf 100644
--- a/fs/autofs/inode.c
+++ b/fs/autofs/inode.c
@@ -17,6 +17,7 @@ struct autofs_info *autofs_new_ino(struct autofs_sb_info *sbi)
 	if (ino) {
 		INIT_LIST_HEAD(&ino->active);
 		INIT_LIST_HEAD(&ino->expiring);
+		init_waitqueue_head(&ino->expire_wait);
 		ino->last_used = jiffies;
 		ino->sbi = sbi;
 		ino->exp_timeout = -1;
-- 
2.43.0

