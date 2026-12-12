# Demo video

Decide whether the pull request deserves a demo video, and say in its body what the video shows.

- It deserves one when it changes a flow in the UI that a reviewer grasps faster by watching than by reading the diff.
  - Steps a user clicks through, an animation, a state that changes over time.
- It needs none when nothing visible changes, or when a screenshot shows the whole change.
- Reuse the recording from step 4 when it shows the flow.
- Otherwise record the flow on the running app with a tool from `chrisfls-stack:browser-and-desktop` that records video. Keep it short, and start from a screen the reviewer recognizes. When no tool records video, skip the video and say so in your final reply.
- Give the user the file's path to attach, because GitHub takes a video only through its web page.
