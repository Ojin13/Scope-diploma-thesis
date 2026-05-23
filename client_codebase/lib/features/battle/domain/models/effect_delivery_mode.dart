// Controls how a status effect should be visually delivered. This is animation intent only.
// The engine still applies effects immediately in simulation order.
enum EffectDeliveryMode {
  // Spawn a dedicated follow-up projectile before showing the effect.
  projectile,

  // Resolve the effect on the same impact beat as a damage hit.
  onHit,

  // Resolve the effect immediately without any projectile.
  instant,
}
