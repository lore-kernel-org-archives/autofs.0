Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316196;
	b=XbAPRhq9pg7xfzD5czstJ6sP1hogAixnmOnN6Nw7c7twMTtRIShsqxEe16b0N0vt881v
	 D5TCm47s1V9gcRQBjLQMn53Vmdt9rLjdLUEtd/Cl1IJFHlcBINHA8muXWvzdq8FLV0WCl
	 AtXnD8E2GGP8dXWGyd7Ox84DPsym7SbpxNewlxKLn8b3vbjscZkFllzZHDnwUZa0NiYk+
	 0KJq8X/7f3HrwWDensfdOLZtOSexcCeC3PHlWrDhthnQ3pWxCzyy7DJ+szhpOsvEUqNY5
	 LPkxttc3jbMoAaq/I55ccSgBVFF4Welt1mIr3SJEZ8e6o7bPTR9GF4piqtpwmvHVERg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316196;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bQ1K5rt/I1Lp4e+Ejxz4uoGS9VUs7FxcukP0FjQdIgQ=;
	b=Pi/yS/Qa0u1GXWnfYzyMYaxLfC/tccfMrbWxH27JPvR89BUTUbV3FJBetMHbQwafbSqT
	 BYFiBXbEBfGJcSor7+Oy+snVS8XgtoQLdrsYWeFsNT58zzbq/XqOpSpEeivsvhaPulrAU
	 4qCDh0iSLe1afXBrC/iwzcLQWMYvqDrKRb2M5hEBKjCDBWPYJHkWfTcAl/uCXqmBoM5HH
	 3czrHPjQcO1BZenw3eBn+b1C+9zTL5rOTZZJUTy258afT08X2jrnD6/TEKW4K6p6BUZqn
	 2YVMyC6BfELmrSyq1+uKOyPjdEoyPNgISSf19DsvzGpWGEFIAXuVcqKAJWcemVwb62g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=WOFzrkqa;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=odQL6baL;
	arc=none smtp.remote-ip=125.209.209.39
Received: from cvsmtppost101.wmail.worksmobile.com (cvsmtppost101.wmail.worksmobile.com [125.209.209.39])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1223E606A684
	for <autofs@vger.kernel.org>; Thu,  3 Dec 2026 16:43:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1223E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=WOFzrkqa;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=odQL6baL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796316193;
	bh=wOkr9RE33Hpf+/dnv0Y0s2kr9oRIy1PLaIHwEIsbZgk=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=WOFzrkqaKBWFYRVIKqmOecd48rUK0iodLZrxhQzWCs6fMpq6TR/eX65Gled1ga2n2
	 lR1oVb28Z96dAET0b7kVLo3GXaiHC/0ZcqO/QlCxU0z8s6TdADFLGQs+8GtL8EBbKk
	 T3uxXhLFpuTbDXyRxxtmhiH0m8srGMxYLNIQPg8OLHrmmypkWobAU0XGihnnlqPBDw
	 3xz+yRi87ab/1+siKo5KeKeX6NCgNWEQoDaEiL9KTvOeEP7hcYWBkctdWX4V8g/db3
	 ft4It8jaNXb69ccwvqdZp0hzssfWEgpqLSvL6ybD5vECk2JH4KG0zcUNwFISsdpD8W
	 9HKesBmIwGB2w==
Received: from kr1-hmac-real-4 ([10.174.201.129])
  by cvsmtppost101.wmail.worksmobile.com with ESMTP id +UGK7TBQSl+S7bo0SLcbdw
  for <autofs@vger.kernel.org>;
  Thu, 03 Dec 2026 16:43:13 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796316193; bh=wOkr9RE33Hpf+/dnv0Y0s2kr9oRIy1PLaIHwEIsbZgk=;
	h=From:To:Subject:Date:Message-ID:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=odQL6baLCnzeVAoIcTJhA4kMe2786EUT0KR5+sr27jWq6czT726kHPxnyFhVUG8zX
	 LOvQeq8+atZ4PUUZfaIT9Sgfg+Tq/nckZc7X0SilXQb2qwhAdNXPofVjexkJDTnggQ
	 GCYTG5DV2bPSgDR2XmA02HcH9V9oEvW5sfAILIoQaGtVgWOjLVu17CpeCB8G3FhrIf
	 akZCjp4oAppGUhmdWVZglzVkj0AMb4Lqz+SjGlNazlkm4lv0fxEn36DutjgTh+9XgY
	 gmEgGwDglm9uGbuyNq220oRmCr6KRMe34HtgHoed2ySNWzUULAoJZHUj7ZgFu0ByYt
	 LxpXS4KJaC8yQ==
X-Session-ID: DISQjrGwR9GC0EA1-mTIQw
X-Works-Send-Opt: w/KXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAFYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: Idb/KoMlFqJZ+HmZaxbq+6E=
Received: from d4082dd914b5.tail196be.ts.net ([115.145.173.180])
  by cvnsmtp104.wmail.worksmobile.com with ESMTP id DISQjrGwR9GC0EA1-mTIQw
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Thu, 03 Dec 2026 16:43:12 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
To: Ian Kent <raven@themaw.net>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: autofs@vger.kernel.org
Subject: [PATCH] autofs: use a generation counter for expiry waiters
Date: Fri,  4 Dec 2026 01:43:12 +0900
Message-ID: <179614474316.1073622.11322846050700317549@skku.edu>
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

Every expiry calls init_completion() on the per-dentry completion.  A
waiter woken by the previous expiry can still be linked to its waitqueue
when the next expiry resets the waitqueue head.  A waiter can also return
from autofs_wait() after complete_all() but reach wait_for_completion()
after the next init_completion(), losing the completion and blocking
indefinitely:

  INFO: task test:117 blocked for more than 2 seconds.
  Call Trace:
   __schedule (kernel/sched/core.c:7437)
   schedule (kernel/sched/core.c:7529)
   schedule_timeout (kernel/time/sleep_timeout.c:75)
   wait_for_completion (kernel/sched/completion.c:153)
   autofs_expire_wait (fs/autofs/expire.c:521)
   do_expire_wait (fs/autofs/root.c:275)
   autofs_d_manage (fs/autofs/root.c:445)

The detached waiter-list manifestation was also observed as:

  BUG: spinlock already unlocked on CPU#1, test/135
  Call Trace:
   do_raw_spin_unlock.cold (kernel/locking/spinlock_debug.c:141)
   _raw_spin_unlock_irq (kernel/locking/spinlock.c:229)
   wait_for_completion (kernel/sched/completion.c:153)
   autofs_expire_wait (fs/autofs/expire.c:521)

Initialize a waitqueue once with the autofs inode info and track completed
expiries with a sequence number.  Waiters snapshot the sequence while the
expiry flag is protected by fs_lock and wait for it to change.  Starting
another expiry no longer resets shared waiter state.

Fixes: 6e60a9ab5f5d ("autofs4: fix direct mount pending expire race")
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
---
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

