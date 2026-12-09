// At the end of each turn, run scripts/check-sync.sh on this repository and its submodules,
// and send the agent back to work once when something is uncommitted, unpushed or stale.
import type { PluginAPI } from '@ampcode/plugin'
import { fileURLToPath } from 'node:url'

const repo = fileURLToPath(new URL('../..', import.meta.url))
const script = `${repo}scripts/check-sync.sh`

export default function (amp: PluginAPI) {
	amp.on('agent.end', async (event, ctx) => {
		if (event.status !== 'done') return
		const result = await ctx.$`${script} --fetch ${repo}`
		if (result.exitCode === 0) return
		return {
			action: 'continue',
			userMessage: result.stdout + result.stderr,
			maxContinuations: 1,
		}
	})
}
