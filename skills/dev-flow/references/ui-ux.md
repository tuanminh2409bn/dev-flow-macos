# Web and Mobile UI

Identify the screen, the primary user action, and the target platform. Read the nearest comparable screen and its components, theme tokens, assets, and interaction patterns. Follow any design guidance maintained in the repo, such as `DESIGN.md`. For an implementation request, treat the approved reference as authoritative for visible design decisions. Raise conflicts that materially affect usability, accessibility, or fidelity.

## Work from the available design

- **Design export, mockup or screenshot.** Match supplied variants and assets to existing components. Ask for an export only if the reference is inaccessible and the missing visual detail blocks the task. Record the visible hierarchy, type scale, spacing, color, and assets. Infer flexible layout and interaction using the project's patterns. State material assumptions about fonts, dimensions, undisplayed breakpoints, or states. Use authorized source assets when available and flag meaningful substitutions.
- **Design direction is open.** Establish a direction that fits the product and existing visual language. Honor an explicit choice. Otherwise select at most one visual design skill by the main decision still open. Skip this step when the reference or existing system already resolves it.
  - **Anthropic `frontend-design`** is the default for original web screens that need visual direction, hierarchy, typography, and layout.
  - **`ui-ux-pro-max`** fits work that needs a new palette, type scale, design tokens, or UX patterns for a web or mobile product. Keep established project tokens unless a redesign calls for changing them.
  - **`design-taste-frontend`** fits brand-led landing pages and marketing websites where art direction, imagery, and page rhythm are central.

For a redesign, capture the original screen before editing when runnable. For comparisons, keep the viewport, content, state and theme consistent. Use the project’s visual regression tests when available and inspect differences before updating any baselines.

## Implement the interaction

Use `frontend-ui-engineering` for complex web component or state work where available, or a specialist for the relevant native platform when it adds stack-specific guidance.

- Reuse the existing component library, tokens, fonts, and icons. Build the screen with the framework's layout primitives so it can reflow as content or the viewport changes.
- Make hierarchy and the primary action clear. Preserve recognizable controls and readable text. Cover the states that affect the user journey, such as loading, empty results, errors and recovery, or disabled actions. Use the project's navigation and data contracts.
- Check contrast and meaningful labels. For web, use semantic controls and verify keyboard navigation and visible focus. For mobile, use platform accessibility labels, respect safe areas and text scaling, and account for touch targets and the on-screen keyboard where relevant. Respect reduced-motion settings for meaningful animation.

## Verify the rendered result

Run the project's available checks. Render the affected screen with tools already available and compare it to the source design. Compare at the reference size with comparable content where possible. Check hierarchy, type, spacing, alignment, assets, and unexpected clipping. Correct significant differences and recheck the changed screen.

- **Web.** Start with the Codex browser when available. Use Chrome DevTools for precise emulation, CSS, console or network diagnostics, or use the project's browser tests and screenshots if interactive tools are unavailable. Check the target viewport first. For responsive changes, cover narrow and wide layouts and any affected breakpoint. Prefer project sizes. Examples in CSS pixels include 375×812 or 390×844 for phones, 768×1024 for tablets, 1366×768 or 1440×900 for desktop and 1920×1080 for wide layouts. Select only relevant sizes. Check overflow, wrapping, and obscured controls. Exercise the primary action and affected states, including keyboard and focus for changed controls.
- **Mobile.** Use the project's simulator, emulator, or test device. Exercise the primary flow and the affected navigation and input states. Check layout on a representative small screen and at larger text sizes where relevant. For a cross-platform change, test each affected platform that is available and name the ones still pending.
- For a web redesign or a requested polish pass, use **`impeccable`** when available to critique or refine a specific rendered screen or component. Recheck applicable design references and project tokens after changes.

Report the screens, viewport or device, and states actually checked. Include screenshot paths when captured and call out material deviations, assumptions, or checks still pending.
