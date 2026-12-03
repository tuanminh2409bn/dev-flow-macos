# Coding and UI/UX skills

## What to install

| Capability | Source |
| --- | --- |
| Code implementation, debugging, review, and verification | [dev-flow](../skills/dev-flow/SKILL.md), installed by `install.sh` |
| New UI or redesign for the current project | [product-ui-ux](../skills/product-ui-ux/SKILL.md), installed by `install.sh` |
| Visual hierarchy, typography, and art direction | [frontend-design](../skills/frontend-design/SKILL.md), installed by `install.sh`. Adapted from [Anthropic's frontend-design](https://github.com/anthropics/skills/tree/main/skills/frontend-design), with its [Apache-2.0 license](../skills/frontend-design/LICENSE.txt). |
| Stack and development specialists | [Pinned Agent Skills bundle](../config/specialists.lock.json), installed with `--with-specialists` |
| UI critique, polish, and accessibility review | [Impeccable](https://github.com/pbakaus/impeccable/releases/tag/skill-v4.10.0), available separately from the publisher |
| Design-system lookup, palette, type and UX patterns | [UI UX Pro Max](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill), available separately from the publisher |
| Art direction for brand and marketing sites | [Design Taste Frontend v2.5.1](https://github.com/Leonxlnx/taste-skill/releases/tag/v2.5.1), available separately from the publisher |

Use the publisher's installation instructions and select the intended host for optional third-party skills. The repository tracks the core skill files and the specialist lock. Each host manages its own plugins, including Expo tooling, and its own authenticated connections.

## Use in a project

Open the project root. Start with `$dev-flow` in Codex or `/dev-flow` in Antigravity and describe the work in your own words. For a new screen or redesign, this entry point brings in `product-ui-ux`. You can also select that skill directly. Keep project-specific branding, product rules, workflows and regression cases in the project's own `DESIGN.md`, `AGENTS.md`, or related documentation.

> Build or redesign [screens] for [users] who need to [primary task] on [devices]. Read the workspace guidance and the existing design system or approved mockup. Use one representative screen to establish the visual direction and reusable patterns. Integrate against the current data and permissions. Verify the main task and its loading, empty, error and retry states on the target devices. Report the screens verified and include before-and-after captures for an existing UI.

## Optional MCP tools

- Use Antigravity's [browser](https://antigravity.google/docs/browser) or [Chrome DevTools MCP](https://github.com/ChromeDevTools/chrome-devtools-mcp) for live rendering, screenshots, console and network inspection.
- Connect [Figma MCP](https://developers.figma.com/docs/figma-mcp-server/) when an approved Figma file is the design reference and the host is supported.
- Connect [shadcn MCP](https://ui.shadcn.com/docs/mcp) for compatible component registries when the project uses shadcn/ui.

Use the host's settings for MCP. The installer handles portable skill files and global guidance.
