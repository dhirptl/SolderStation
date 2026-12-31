partdown 3
assembly "Soldering station" {
  use base = part("base.part")
  use lid = part("base_lid.part")
  use ballast = part("ballast.part")
  use posts = part("hose_post.part", copies: 4)
  use tower = part("control_tower.part")
  use knob = part("tilt_knob.part")
  use shroud = part("fan_shroud.part")
  use grille = part("front_grille.part")
  use guard = part("rear_guard.part")
  use fan = part("fan_92.part")
  use pad = part("carbon_pad.part")
  use stand = part("spool_stand.part")
  use axle = part("spool_axle.part")
  use spool = part("solder_spool.part")
  use gauge = part("fit_gauge.part")
  use support = part("hinge_support.part")

  // The weighted base and everything bolted to it
  joint lid_on = fixed(base.origin, lid.origin, same_way: true)
  joint ballast_in = fixed(base.origin, ballast.origin, same_way: true)
  joint posts_in = fixed(base.post_seats, posts.seat, same_way: true)
  joint tower_on = fixed(base.deck, tower.origin, same_way: true)
  joint knob_on = fixed(tower.origin, knob.origin, same_way: true)
  joint stand_on = fixed(base.deck, stand.origin, same_way: true)
  joint axle_in = fixed(stand.origin, axle.origin, same_way: true)
  joint spool_on = fixed(axle.origin, spool.origin, same_way: true)
  joint gauge_by = fixed(base.origin, gauge.origin, same_way: true)
  // The far side of the housing turns on a plain pivot in this second cheek
  joint support_on = fixed(base.deck, support.origin, same_way: true)

  // The fume extractor tilts face-down on one friction hinge in the tower
  // why: tilting face-up would swing its bottom into the solder spool
  joint tilt = revolute(tower.hinge, shroud.pivot, same_way: true, limit: 0..20 deg, at: 12 deg)
  joint grille_on = fixed(shroud.origin, grille.origin, same_way: true)
  joint guard_on = fixed(shroud.origin, guard.origin, same_way: true)
  joint fan_in = fixed(shroud.origin, fan.origin, same_way: true)
  joint pad_in = fixed(shroud.origin, pad.origin, same_way: true)

  // Two coolant-hose arms holding a circuit board about 5 cm in front of the fan; the other two posts are free for more
  use arm_a = part("hose_arm.part", rz: 89.3 mm, nx: 9.48 mm, ny: -4.76 mm, nz: 99.9 mm, mx: 18.42 mm, my: -9.25 mm, mz: 99.9 mm, ex: 24.51 mm, ey: -12.31 mm, ez: 94.18 mm)
  use arm_c = part("hose_arm.part", rz: 88.3 mm, nx: -9.26 mm, ny: 5.18 mm, nz: 98.9 mm, mx: -17.99 mm, my: 10.06 mm, mz: 98.9 mm, ex: -24.08 mm, ey: 13.46 mm, ez: 93.05 mm)
  // The front two arms come over the top to hold a wire or part just in front of the board
  use arm_b = part("hose_arm.part", rz: 111.4 mm, nx: 8.84 mm, ny: 5.87 mm, nz: 122 mm, mx: 25.25 mm, my: 16.76 mm, mz: 122 mm, ex: 25.25 mm, ey: 16.76 mm, ez: 110 mm)
  use arm_d = part("hose_arm.part", rz: 113.5 mm, nx: -2.14 mm, ny: 8.21 mm, nz: 122 mm, mx: -6 mm, my: 23.02 mm, mz: 122 mm, ex: -6 mm, ey: 23.02 mm, ez: 110 mm)
  use tip_a = part("clip_tip.part")
  use tip_b = part("clip_tip.part")
  use tip_d = part("clip_tip.part")
  use clip_b = part("alligator_clip.part")
  use clip_d = part("alligator_clip.part")
  use tip_c = part("clip_tip.part")
  use clip_a = part("alligator_clip.part")
  use clip_c = part("alligator_clip.part")
  joint arm_a_on = fixed(base.arm_a, arm_a.root, same_way: true)
  joint arm_c_on = fixed(base.arm_c, arm_c.root, same_way: true)
  joint arm_b_on = fixed(base.arm_b, arm_b.root, same_way: true)
  joint arm_d_on = fixed(base.arm_d, arm_d.root, same_way: true)
  joint tip_b_on = fixed(arm_b.tip, tip_b.back, same_way: true)
  joint tip_d_on = fixed(arm_d.tip, tip_d.back, same_way: true)
  joint clip_b_on = fixed(tip_b.front, clip_b.tail, same_way: true)
  joint clip_d_on = fixed(tip_d.front, clip_d.tail, same_way: true)
  joint tip_a_on = fixed(arm_a.tip, tip_a.back, same_way: true)
  joint tip_c_on = fixed(arm_c.tip, tip_c.back, same_way: true)
  joint clip_a_on = fixed(tip_a.front, clip_a.tail, same_way: true)
  joint clip_c_on = fixed(tip_c.front, clip_c.tail, same_way: true)

  check no_collisions()
}
