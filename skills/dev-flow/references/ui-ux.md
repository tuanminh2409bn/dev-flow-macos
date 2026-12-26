# Web and mobile UI

For new screens and redesigns use `product-ui-ux` for the user journey and screen states. If already active, continue here without restarting discovery. Reuse the closest screen, design system, localization, assets and project guidance such as `DESIGN.md`.

## Build the actual experience

- Use the audience's language from the first render. Name actions by outcome. Omit labels about implementation, framework, API, environment or development progress. Show a technical term only where the intended user needs it for the task.
- Write useful empty states and errors. For an empty address book, “Chưa có địa chỉ” and “Thêm địa chỉ” are enough. For a failed read, offer “Không tải được danh sách” and a working “Thử lại”. Keep raw errors, status codes and traces in safe diagnostics. Never present a failed load as an empty list.
- Connect controls to real navigation, permissions and data. Preserve user input on failure where safe. For uncertain writes show how to check the result before retrying. Keep fixtures in isolated tests or previews. If integration is blocked, use an honest unavailable state and report the gap. Never simulate success in production.
- Match approved designs, variants and assets. Use established patterns for unseen states. Flag material conflicts or substitutions. For redesigns capture a baseline when runnable and compare with the same content, viewport, state and theme.
- If visual direction remains open, use at most one available design skill. Choose `frontend-design` for original web layouts, `ui-ux-pro-max` for new design systems or `design-taste-frontend` for brand-led pages. Use `impeccable` for a requested critique or a specific unresolved polish issue.

## Verify once per affected outcome

Reuse existing rendered tests or inspect the running screen with available browser tools, simulator or device. A single interaction can verify layout, wording and behavior together. Check the final result against the design, including focus, readable labels, contrast, wrapping and clipping. Inspect differences before changing visual baselines.

- For copy or local styling, inspect the changed state at the relevant size. For interaction changes, exercise the main action and affected states, including meaningful recovery. Review visible and accessible text for leftover placeholders, internal jargon and raw errors.
- On web, use semantic controls and check keyboard navigation and focus for changed controls. For responsive changes cover narrow and wide layouts plus affected breakpoints. Use developer tools for specific diagnostics.
- On mobile, check relevant safe areas, text scaling, touch targets, accessibility labels, keyboard and navigation. Respect reduced motion. Exercise affected platform-specific behavior on each available target. Identify missing coverage.

Report actual screen, viewport or device, states checked, material deviations and remaining limits. Include screenshot paths if captured.
