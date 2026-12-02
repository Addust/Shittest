// ai smart target lock bullshittery
/datum/component/ai_smart_lock
	var/datum/weakref/lock_target
	var/lock_loss = 0
	var/initial_lock_loss = 50 //initial loss for a fresh lock so it takes a moment to lock on

/datum/component/ai_smart_lock/Initialize(initial_lock_loss = 50)
	if(!isbasicmob(parent))
		return COMPONENT_INCOMPATIBLE
	src.initial_lock_loss = initial_lock_loss

/datum/component/ai_smart_lock/RegisterWithParent()
	RegisterSignal(parent, COMSIG_PROJECTILE_BEFORE_FIRE, PROC_REF(on_fire))

/datum/component/ai_smart_lock/UnregisterFromParent()
	UnregisterSignal(parent, COMSIG_PROJECTILE_BEFORE_FIRE)

/datum/component/ai_smart_lock/Destroy(force)
	STOP_PROCESSING(SSfastprocess, src)
	lock_target = null
	return ..()

/datum/component/ai_smart_lock/proc/on_fire(mob/living/basic/source, obj/projectile/shot, atom/original)
	SIGNAL_HANDLER
	if(!ismob(original))
		return // suppressing a turf, nothing to lock on to
	if(lock_target?.resolve() != original)
		lock_target = WEAKREF(original)
		lock_loss = initial_lock_loss
	if(!(datum_flags & DF_ISPROCESSING))
		START_PROCESSING(SSfastprocess, src)
	if(lock_loss && prob(lock_loss))
		return
	if(shot.set_homing_target(original))
		shot.accuracy_mod *= 3 // modifier on top so we get mob's tuning too

/datum/component/ai_smart_lock/process(seconds_per_tick)
	var/mob/living/basic/owner = parent
	var/mob/locked = lock_target?.resolve()
	if(QDELETED(locked) || owner.stat == DEAD)
		lock_target = null
		return PROCESS_KILL
	if(can_see(owner, locked, 8))
		lock_loss = max(lock_loss - 5, 0)
	else
		lock_loss = min(lock_loss + 5, 100)
	if(lock_loss >= 100)
		return PROCESS_KILL
