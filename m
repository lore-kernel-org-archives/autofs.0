Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=125.209.209.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725209;
	b=vcxssy5Vrx4p5q7Umn4J4PZ2NPysX8qCO5jTeTK/zZ9bwrLhz3L1JvgFW29kBcCj1XQg
	 8TGQ1+rhoPhch7WQXwtK3BEN5Xe5yu6ffn5yCcwj6rELxpdTZXcnUeGJcw865x3QTJLIz
	 sE/KkxXn8jzHonkQEuSsJfF/uoaTlzjYuDSggv2druTkUxgproMN7AB0CPEeKCN7MgM3t
	 V0IBc2O8MxFiM2oc0JM7UG1jxl0xXLl3gVld4+jzxw3/PMUU2ARr269JTIkn2Fa18XYG6
	 6FxF9kbahatAKYgiyrlRr7AXIPClADXDbZee4e3EMwF95ZUtxHLxgngKBI5v5sCKl0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725209;
	h=DMARC-Filter:DKIM-Signature:X-Originating-IP:Received:DKIM-Signature:
	 X-Session-ID:X-Originating-IP:X-Works-Send-Opt:X-Works-Smtp-Source:
	 Received:From:Date:Subject:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=BL+jAtkTxojHg5Urh/Mtcf2JJVNyMRHb/XQnhD1Vcps=;
	b=peXOIVYKdzE7k6rHx5kMI1ndktkvoPWQ4b3+J/+htwHX3tx3E0CceoDxV4ZMXTXTgl4o
	 pdLMqN4Lx6ghjCc6RrjOvLIm7cGzgFRUdhKmId4X0Ge03TMl6na9s27nWTHZ8NBzIT8g8
	 51/fm/II5lX3NkSRd2e3uQYX4ao9uP3gmkg6Bt+o/d1Z+ZByxPm6ELV4K6XH+pPMyINmO
	 X2T+DyjqsHVjwS9N/WZ8QzXd5dMbCCz2fvRXbmz2aBaGgPNimB/XH32+2iVs/rHzid/DY
	 gShAYutZYz39VKexpggUUc0WMmIhDrjKWnFxwcorGzR5fRR180dV/3B3L6EF3o5NU2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=skku.edu;
	spf=pass smtp.mailfrom=skku.edu;
	dkim=pass header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=XX0e5+17;
	dkim=pass header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b="H/VXbT5R";
	arc=none smtp.remote-ip=125.209.209.51
Received: from cvsmtppost102.wmail.worksmobile.com (cvsmtppost102.wmail.worksmobile.com [125.209.209.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1F12606A31D
	for <autofs@vger.kernel.org>; Tue,  8 Dec 2026 10:20:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1F12606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=skku.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=skku.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=worksmobile.com header.i=@worksmobile.com header.a=rsa-sha256 header.s=s20171120 header.b=XX0e5+17;
	dkim=pass (2048-bit key) header.d=skku.edu header.i=@skku.edu header.a=rsa-sha256 header.s=naverworks header.b=H/VXbT5R
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=worksmobile.com;
	s=s20171120; t=1796725200;
	bh=OVMgDDWUf8IyocBade88oUxgo0eEdMXPco8OgVG9aFc=;
	h=From:Date:Subject:Message-ID:To:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=XX0e5+17u8yb9kyzC71rR7zUmRO1qEMkfFG/jbxvNLhuwXFLozaRz+4fp1zrKiXIQ
	 IGwmEigsODrTtggIrc+ssvQd+RsEQO30jIXkTuVSYLFR9HNmqrMkCsr4ZiB03jNBHY
	 0CbFVMC9m4oHhams6RYd2AZHruHozhpTUeNScDZoLre6j76ctr3D9OzZrIwHMhb7QX
	 QO2AYBIURWOX8Pszo1Wl5pdvtej14ulsxit4bW8853DjGXgWKRJ8ciLcxCHQSY825W
	 It+Y6dwfX3tZyd2uPtK+GAupxdHUddp8HjvQ634l+w4ru1s6XLVNyQX0MhkMHoORtA
	 /mht439GM4nKQ==
Received: from kr1-hmac-real-4 ([10.174.201.129])
  by cvsmtppost102.wmail.worksmobile.com with ESMTP id IzJmvgJjTgyi5gVsbWYDEg
  for <autofs@vger.kernel.org>;
  Tue, 08 Dec 2026 10:20:00 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=skku.edu; s=naverworks;
	t=1796725200; bh=OVMgDDWUf8IyocBade88oUxgo0eEdMXPco8OgVG9aFc=;
	h=From:Date:Subject:Message-ID:To:From:Subject:Feedback-ID:
	 X-Works-Security;
	b=H/VXbT5R56/Ezf7tNPnKbGE7o+HrmQaIlr0j9R07gyIvsbb8RImM6FV8azsoc9+w7
	 yISFoZQiu4sNaOJrh6PdD6/YhbOHV+9beWRnKcGQl9OXbrf2DXjP0x0BMV69Pk7GOv
	 o+Qp7XedQnUioWP8nzSRdV8IPKI5T25FvMEJB3lijPCQvFk/SRGw3DgyZgplZ9PRWO
	 eXQ5oCGhuyFttVWo0OrjAYI6yPHA104DRFD12G3MzgM7U26u4Ux3+QHD9oYADlfeH7
	 WN6QzvYNGHaJYlMOmoD39WCBxrE3qEpC8Uc5pLdk9ZEjdi7LJg4k0GSpJY0iNmPGe6
	 YU8SbXm/n+RBQ==
X-Session-ID: iFetsAj-T4m5WIGAQYPrrg
X-Works-Send-Opt: w/KXFqgmKAKmKAFYKqMqKA2mFAurjAumKAgmKxEmKqK/aAtwaBmmjAFYKxM/axKmKo2rFBwYjAg=
X-Works-Smtp-Source: zwnlFoMlFqJZ+HmmKA2Z+6E=
Received: from [172.21.0.2] ([115.145.173.180])
  by cvnsmtp101.wmail.worksmobile.com with ESMTP id iFetsAj-T4m5WIGAQYPrrg
  for <multiple recipients>
  (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
  Tue, 08 Dec 2026 10:20:00 -0000
From: Kyuwon Cho <kyuwon.cho@skku.edu>
Date: Tue, 08 Dec 2026 18:17:40 +0900
Subject: Re: [PATCH] autofs: use a generation counter for expiry waiters
Message-ID: <179672146095.665346.14858370948429504702@skku.edu>
In-Reply-To: <5579fd16bb285fcc0a038c92614215e99c1e6a9a.camel@themaw.net>
References: <179614474316.1073622.11322846050700317549@skku.edu>
 <32310399d247d46ba7e431989af5517135a602ef.camel@themaw.net>
 <5579fd16bb285fcc0a038c92614215e99c1e6a9a.camel@themaw.net>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: autofs@vger.kernel.org
List-Id: <autofs.vger.kernel.org>
List-Post: <mailto:autofs@vger.kernel.org>
List-Help: <mailto:autofs+help@vger.kernel.org>
List-Subscribe: <mailto:autofs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:autofs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:autofs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
To: Ian Kent <raven@themaw.net>
Cc: Andrew Morton <akpm@linux-foundation.org>, autofs@vger.kernel.org

On Tue, 2026-12-08 at 16:16 +0800, Ian Kent wrote:
> I still don't understand the case that's being described but, after
> re-reading the above paragraph, I will say that expires for a given
> mount are synchronous as are mounts (because it makes it simpler and
> it fits in well with expected operation behaviours). I really don't
> know where these next and last expires are coming from as all waiters
> for a given expire wait or progress together and should be synchronised
> under a mutex.

The two expires are not concurrent.  They are two consecutive
AUTOFS_IOC_EXPIRE_MULTI calls on the same dentry; the second starts
after the first has returned.  What overlaps is the second expire and
a path walker that is still finishing its wait for the first one.

> If you can describe the scenario clearly there maybe
> races with path walkers (->d_manage()) prior to talking the lock or
> after the lock is released which may be what I'm missing.

Yes, it is a path walker after fs_lock is released.  On an indirect
mount with a key "key" that has a filesystem mounted on it:

1. The daemon calls AUTOFS_IOC_EXPIRE_MULTI with AUTOFS_EXP_FORCED.
   autofs_expire_indirect() picks "key", sets AUTOFS_INF_EXPIRING and
   calls init_completion(&ino->expire_complete).
   autofs_do_expire_multi() sends the expire packet and sleeps in
   autofs_wait().

2. A process stats a path below "key".  autofs_d_manage() calls
   autofs_expire_wait(), which sees AUTOFS_INF_EXPIRING under fs_lock,
   drops fs_lock and sleeps in autofs_wait(sbi, path, NFY_NONE) on the
   same wait queue entry.

3. The daemon answers with AUTOFS_IOC_READY and leaves the mount in
   place.  (The reproducer does not unmount; an expire whose umount
   fails ends the same way on the kernel side.)  Both sleepers are
   woken.

4. The expirer runs first.  It clears the flags, calls
   complete_all(&ino->expire_complete) and returns to the daemon.  The
   path walker has been woken but has not run yet.

5. The daemon calls AUTOFS_IOC_EXPIRE_MULTI again, as the comment above
   autofs_expire_multi() asks ("Call repeatedly until it returns
   -EAGAIN").  The expire is forced, so last_used does not hold it
   back, and the walker holds no reference inside the mounted
   filesystem, so the mount is not busy and "key" is picked again.
   After synchronize_rcu(), autofs_expire_indirect() sets
   AUTOFS_INF_EXPIRING and calls init_completion() again, which sets
   done back to 0.  The second expire packet goes out.

6. The path walker now runs.  autofs_wait() returns the status of the
   first expire, and wait_for_completion() finds done == 0.  The walker
   sleeps in TASK_UNINTERRUPTIBLE until the second expire completes,
   although it never called autofs_wait() for that expire.

That is the hung task in the report: the reproducer holds the second
token for seven seconds, and the walker stays in D state in
wait_for_completion() for that time.

If the walker instead reaches wait_for_completion() before step 4, the
reset in step 5 hits it inside the completion.  complete_all() wakes
it, it retakes x->wait.lock in do_wait_for_common(), and the second
init_completion() runs init_swait_queue_head(), which re-initializes
that raw spinlock while the walker holds it.  init_completion() runs
under fs_lock only, which the walker does not hold there.  That is the
"spinlock already unlocked" report from wait_for_completion().

The commit message described this second case wrongly: complete_all()
unlinks the waiters, so the problem is the lock being re-initialized
while it is held, not a waiter left on the list.  I will fix the
description in v2.

> You haven't provided a reproducer that I can look at to understand
> the cause of the case your describing.

It is below.  It needs root and at least two CPUs.  It mounts an
indirect autofs on /tmp/autofs-race, mounts a tmpfs on "key" and plays
the daemon itself.  A SCHED_FIFO thread on CPU 1 issues the two forced
expires.  The path walker is a nice-19 child pinned to CPU 0, and a
SCHED_FIFO busy loop on CPU 0 keeps it off the CPU from the first
AUTOFS_IOC_READY until the second expire packet arrives (steps 3 to 5).
The program then holds the second token for seven seconds with
hung_task_timeout_secs set to 2.

On mainline fe6ff8d5d675 the walker is in state D after the reset and
the hung-task warning fires.  With the patch the walker returns as soon
as the first expire completes, because it sees expire_seq change.

Thanks,
Kyuwon

#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <linux/auto_fs.h>
#include <poll.h>
#include <pthread.h>
#include <sched.h>
#include <signal.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/ioctl.h>
#include <sys/mount.h>
#include <sys/resource.h>
#include <sys/stat.h>
#include <sys/types.h>
#include <sys/wait.h>
#include <unistd.h>

static int rootfd;
static int packet_fd;
static volatile int stop_blocker;

static void die(const char *s)
{
	perror(s);
	exit(1);
}

static void pin_cpu(int cpu)
{
	cpu_set_t set;
	CPU_ZERO(&set);
	CPU_SET(cpu, &set);
	if (sched_setaffinity(0, sizeof(set), &set))
		perror("sched_setaffinity");
}

static void set_sysctl(const char *path, const char *value)
{
	int fd = open(path, O_WRONLY);
	if (fd < 0)
		return;
	(void)write(fd, value, strlen(value));
	close(fd);
}

static void *expirer(void *unused)
{
	struct sched_param sp = { .sched_priority = 80 };
	int how = AUTOFS_EXP_FORCED;
	int i;

	pin_cpu(1);
	if (pthread_setschedparam(pthread_self(), SCHED_FIFO, &sp))
		perror("pthread_setschedparam");

	/* The second call must reset expire_complete before the low priority
	 * path walker gets to consume the first call's complete_all(). */
	for (i = 0; i < 2; i++) {
		int ret = ioctl(rootfd, AUTOFS_IOC_EXPIRE_MULTI, &how);
		fprintf(stderr, "expire[%d] returned %d errno=%d\n", i, ret, errno);
	}
	return NULL;
}

static void *cpu_blocker(void *unused)
{
	struct sched_param sp = { .sched_priority = 70 };
	pin_cpu(0);
	if (pthread_setschedparam(pthread_self(), SCHED_FIFO, &sp))
		perror("blocker pthread_setschedparam");
	while (!__atomic_load_n(&stop_blocker, __ATOMIC_RELAXED))
		asm volatile("pause" ::: "memory");
	return NULL;
}

static int read_packet(struct autofs_v5_packet *pkt, int timeout_ms)
{
	struct pollfd pfd = { .fd = packet_fd, .events = POLLIN };
	char *p = (char *)pkt;
	size_t left = sizeof(*pkt);

	if (poll(&pfd, 1, timeout_ms) <= 0)
		return -1;
	while (left) {
		ssize_t n = read(packet_fd, p, left);
		if (n <= 0)
			return -1;
		p += n;
		left -= n;
	}
	fprintf(stderr, "packet type=%d token=%u name='%.*s'\n",
		pkt->hdr.type, pkt->wait_queue_token, pkt->len, pkt->name);
	return 0;
}

static char proc_state(pid_t pid)
{
	char path[64], buf[512], *r;
	int fd;
	ssize_t n;
	snprintf(path, sizeof(path), "/proc/%d/stat", pid);
	fd = open(path, O_RDONLY);
	if (fd < 0)
		return '?';
	n = read(fd, buf, sizeof(buf) - 1);
	close(fd);
	if (n <= 0)
		return '?';
	buf[n] = 0;
	r = strrchr(buf, ')');
	return r && r[1] == ' ' ? r[2] : '?';
}

int main(void)
{
	int p[2], mfd, status;
	char opts[160];
	pthread_t th, blocker;
	struct autofs_v5_packet first, second;
	pid_t lookup;
	struct stat st;

	setvbuf(stderr, NULL, _IONBF, 0);
	(void)setpgid(0, 0);
	if (mkdir("/tmp/autofs-race", 0700) && errno != EEXIST)
		die("mkdir mountpoint");
	if (pipe2(p, O_CLOEXEC))
		die("pipe2");
	snprintf(opts, sizeof(opts),
		"fd=%d,pgrp=%d,minproto=5,maxproto=5,indirect", p[1], getpgrp());
	if (mount("autofs", "/tmp/autofs-race", "autofs", 0, opts))
		die("mount autofs");
	close(p[1]);
	packet_fd = p[0];
	rootfd = open("/tmp/autofs-race", O_RDONLY | O_DIRECTORY);
	if (rootfd < 0)
		die("open autofs root");
	if (mkdirat(rootfd, "key", 0700) && errno != EEXIST)
		die("mkdir key");
	if (mount("tmpfs", "/tmp/autofs-race/key", "tmpfs", 0, "size=4m"))
		die("mount tmpfs");
	mfd = open("/tmp/autofs-race/key/present", O_CREAT | O_RDWR, 0600);
	if (mfd >= 0)
		close(mfd);

	if (pthread_create(&th, NULL, expirer, NULL))
		die("pthread_create");
	if (read_packet(&first, 10000))
		die("first expiry packet");
	if (first.hdr.type != autofs_ptype_expire_indirect)
		die("unexpected first packet");

	lookup = fork();
	if (lookup < 0)
		die("fork lookup");
	if (lookup == 0) {
		(void)setpgid(0, 0); /* not the autofs daemon's process group */
		pin_cpu(0);
		(void)setpriority(PRIO_PROCESS, 0, 19);
		fprintf(stderr, "lookup entering stat\n");
		_exit(stat("/tmp/autofs-race/key/present", &st) ? 2 : 0);
	}

	/* Allow the lookup to join the first expiry wait queue.  It sleeps
	 * interruptibly there; after READY it will become uninterruptible only
	 * if it misses expire_complete's first generation. */
	usleep(700000);
	fprintf(stderr, "lookup state before READY: %c\n", proc_state(lookup));
	/* The path walker has joined generation 1.  Keep it off CPU 0 across
	 * expiry 2's synchronize_rcu(); userspace execution itself is an RCU
	 * quiescent state, so this does not prevent the grace period. */
	if (pthread_create(&blocker, NULL, cpu_blocker, NULL))
		die("pthread_create blocker");
	usleep(100000);
	pin_cpu(1);
	if (ioctl(rootfd, AUTOFS_IOC_READY, first.wait_queue_token))
		die("ready first");

	if (read_packet(&second, 10000))
		die("second expiry packet");
	__atomic_store_n(&stop_blocker, 1, __ATOMIC_RELAXED);
	(void)pthread_join(blocker, NULL);
	fprintf(stderr, "lookup state after generation reset: %c\n", proc_state(lookup));

	set_sysctl("/proc/sys/kernel/hung_task_timeout_secs", "2\n");
	set_sysctl("/proc/sys/kernel/hung_task_check_interval_secs", "1\n");
	/* A genuine miss leaves the lookup in D state in
	 * wait_for_completion() until this second token is released. */
	sleep(7);
	fprintf(stderr, "lookup state after 7s: %c\n", proc_state(lookup));

	if (ioctl(rootfd, AUTOFS_IOC_READY, second.wait_queue_token))
		perror("ready second");
	(void)pthread_join(th, NULL);
	if (waitpid(lookup, &status, 0) < 0)
		die("waitpid");
	fprintf(stderr, "lookup exit status=%d\n", status);

	(void)umount2("/tmp/autofs-race/key", MNT_DETACH);
	(void)ioctl(rootfd, AUTOFS_IOC_CATATONIC, 0);
	close(rootfd);
	(void)umount2("/tmp/autofs-race", MNT_DETACH);
	return 0;
}
