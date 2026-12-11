---
name: blender-walk-review
description: Inspect a Blender character’s skinning and locomotion in the actual shot. Use for arm flips, shoulder collapse, planted-foot sliding, mesh gaps, clothing intersections, retargeting or a two-view walking review.
---

# Blender character and gait review

Work in a copy. Record the Blender version, scene, actor, original frame span and frame rate. Keep a version of the source action. Capture evaluated deformation with the correct shot scene active. An object can be hidden by the edit on a frame while its rig still holds an authored pose.

## Inspect the binding

Identify the armature modifier, deform bones, vertex groups and all worn meshes. Check shoulder, axilla, elbow, wrist, hip, knee and ankle weights on both sides. Inspect open borders on the deformed surface. An intentional clothing cuff or mouth opening has a different repair from an exposed seam. Check bone roll, rest space, parent inverse and scale before transferring joint rotations. Evaluate elbow flexion with the shoulder raised and forearm rotated. Check finger axes independently.

Use armature preserve-volume deformation for an A/B test at the same joint angle. Inspect skin bulging as well as pinching. Correct weights and add a pose-driven corrective shape if either deformation still fails. A polygon subdivision can round an existing silhouette but cannot supply anatomy or an absent clothing layer.

## Measure and retarget

Measure both source and target leg lengths in world metres. Align body axes from the hips and head. If the source stores world-space rotations, compute each target bone’s local rotation using the evaluated parent orientation and the bone’s rest orientation. Preserve quaternion continuity. Retarget the pelvis once and carry the root displacement separately. Use an explicit anatomical left/right mapping.

Inspect the native action first. Record heel contact, weight acceptance, toe-off and swing on a real-time playback. Check the pelvis and contralateral arm through each phase. For a reference take, use a known walk on the same performer and compare at the same scale. Record what changed in the reference take.

Inspect the evaluated shoe surface at each footfall. Estimate a planted-foot drift using the same sole vertices in consecutive frames. Intersect the support surface below the sole with the original set, including steps. Record the surface name and units. A flat studio floor only measures displacement relative to that plane. Distinguish the minimum of two feet from separate left/right contacts. For a planted IK foot, hold a world-space ankle target over contact, use an anatomically oriented knee pole, and blend through toe-off. Avoid double-transforming an animated parent and an IK target. Check wrist, ankle and head motion paths across the action boundary.

## Review and handoff

Frame the entire performer with a near-front and side view, a visible support surface and a fixed scale. Track the performer smoothly and preserve the ground motion relative to travel. Show the real garment, skin and hair shaders. Include the shot action and label any neutral reference separately. If a prop stays in set space while capturing the actor alone, state that limitation. Never infer a shot-level collision from a neutral-studio crop.

Render at source fps and inspect selected contact and passing frames. Decode the final video. Keep a still preview, the tested role names and scene/frame ranges. If the movie is on hold, deliver the review as a separate file.

Use the [Blender IK solver manual](https://docs.blender.org/manual/en/4.5/animation/constraints/tracking/ik_solver.html) and [motion path manual](https://docs.blender.org/manual/en/latest/animation/motion_paths.html). Confirm version-specific modifier behavior using Blender's built-in RNA documentation.

