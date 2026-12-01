// Judges a recorded play of a page against the last 5 like it in its file of runs (play_page.mjs's --record): the
// ways it plays worse, each a line "regression: ..." prints. play_page.mjs judges its run as it records it, and
// tools/play_job.mjs judges it again once the GPU queue has said what ran beside it (play_page.mjs's header says
// which runs are like it and what is flagged).
//
// A run that shared the GPU, a host reading of a build or another job on it, is never one of the runs compared with,
// and its own presents a second and gaps between presents are left out of its judging too: the others' load moves
// them as much as a change could (Mario Party 2's page in Firefox beside a frame check, a build and another play
// presented 239.7 a second where its runs alone read 299.6-356.2, and 344.2 played again with only a frame dump
// beside it). Its failures, WebGPU errors and shader waits are judged as any run's.

export const sharedGpu = (run) => Boolean(run.hostReading?.building || run.hostReading?.gpuOthers);

export function compare(run, lines) {
  const like = (a, b) => a === null || a === undefined || b === null || b === undefined || a === b;
  const before = lines.split('\n').filter((l) => l.trim()).map((l) => { try { return JSON.parse(l); } catch { return null; } })
    .filter((p) => p && !p.note && !sharedGpu(p) && !p.failed && p.presents?.median > 0 && p.game === run.game && p.browser === run.browser && p.size === run.size && (p.platform ?? 'win32') === (run.platform ?? 'win32') &&
      like(p.play, run.play) && like(p.freshProfile, run.freshProfile) && (p.uncapped ?? false) === (run.uncapped ?? false) && !p.onScreen === !run.onScreen &&
      (p.cpuThrottle ?? 1) === (run.cpuThrottle ?? 1) && (p.affinity ?? 0) === (run.affinity ?? 0) && !p.fallbackAdapter === !run.fallbackAdapter && (run.onScreen || (p.devicePixelRatio ?? 1) === (run.devicePixelRatio ?? 1)) && JSON.stringify(p.firefoxPrefs ?? {}) === JSON.stringify(run.firefoxPrefs ?? {}) && JSON.stringify(p.chromeFlags ?? []) === JSON.stringify(run.chromeFlags ?? []))
    .slice(-5);
  if (!before.length) {
    console.log(`compared: no earlier run of ${run.game} in ${run.browser} at ${run.size} like this one`);
    return [];
  }
  const waited = (p) => (p.shaderWaits ?? []).reduce((t, w) => t + w.seconds, 0);
  const medians = before.map((p) => p.presents?.median).filter((m) => typeof m === 'number');
  const waits = before.filter((p) => p.shaderWaits).map(waited);
  console.log(`compared with ${before.length} earlier: presents/s ${medians.join(' ')}, shader waits ${waits.map((w) => w.toFixed(1)).join(' ')} s`);
  const found = [];
  if (run.failed) found.push(`failed (${run.failed}), where the last ${before.length} like it didn't`);
  if (run.webgpuErrors && before.at(-1).webgpuErrors === 0) found.push(`${run.webgpuErrors} WebGPU errors, where the last run like it had none`);
  // At the display's rate, a browser drawing fewer than 57 animation frames a second had no display to pace its
  // presents (play_page.mjs's noDisplay).
  const noDisplay = !run.uncapped && typeof run.animationFrames === 'number' && run.animationFrames < 57;
  // Uncapped, presents run to the hundreds and wander with them: 10% below the lowest, not 3.
  const allowed = run.uncapped ? Math.min(...medians) * 0.1 : 3;
  const shared = sharedGpu(run);
  if (shared) {
    const { gpuOthers, building } = run.hostReading;
    const beside = [gpuOthers ? `${gpuOthers} other job${gpuOthers > 1 ? 's' : ''}` : '', building ? 'a build' : ''].filter(Boolean).join(' and ');
    console.log(`compared: presents a second and gaps between presents left out, not comparable: the play shared the GPU with ${beside}`);
  } else if (noDisplay) console.log(`compared: presents a second left out, the browser's animation frames at ${run.animationFrames} a second`);
  else if (run.presents && medians.length && run.presents.median < Math.min(...medians) - allowed) {
    found.push(`${run.presents.median} presents a second, against ${Math.min(...medians)}-${Math.max(...medians)} before`);
  }
  const p99s = before.map((p) => p.frames?.p99Ms).filter((m) => typeof m === 'number');
  if (!shared && run.frames && p99s.length && run.frames.p99Ms > 50 && run.frames.p99Ms > 1.5 * Math.max(...p99s)) {
    found.push(`frame gaps of ${run.frames.p99Ms} ms at the 99th percentile, against at most ${Math.max(...p99s)} ms before`);
  }
  if (waits.length && waited(run) > 2 && waited(run) > 1.5 * Math.max(...waits)) {
    found.push(`${waited(run).toFixed(1)} s of shader waits, against at most ${Math.max(...waits).toFixed(1)} s before`);
  }
  return found;
}
