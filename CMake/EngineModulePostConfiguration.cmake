function(pony_apply_flags target engine_target)
	if(${engine_target})
		set(log_level ${PONY_ENGINE_LOG_LEVEL})
		set(stacktrace_level ${PONY_ENGINE_LOG_STACKTRACE_LEVEL})
	else()
		set(log_level ${PONY_GAME_LOG_LEVEL})
		set(stacktrace_level ${PONY_GAME_LOG_STACKTRACE_LEVEL})
	endif()

	if(TARGET ${target})
		pony_set_log_defines(${target} ${log_level} ${stacktrace_level})
	endif()
endfunction()

macro(pony_add_to_module_list target module_list)
	if(TARGET ${target})
		list(APPEND ${module_list} ${target})
	endif()
endmacro()

macro(pony_manage_module_group module_list group_target engine_target intall_targets)
	if(${module_list})
		pony_make_module_group(${group_target} MODULES ${${module_list}})
		pony_apply_flags(${group_target} ${engine_target})
		pony_add_application_modules(${group_target})
		list(APPEND ${intall_targets} ${group_target})
	endif()
endmacro()

if(NOT TARGET PonyEngine.Application.Impl)
	message(FATAL_ERROR "PonyEngine.Application.Impl wasn't added to the engine build")
endif()

set(PONY_LOG_MODULES "")
set(PONY_TIME_MODULES "")
set(PONY_JOB_MODULES "")
set(PONY_FILE_MODULES "")
set(PONY_RESOURCE_MODULES "")
set(PONY_DISPLAY_MODULES "")
set(PONY_RENDER_MODULES "")
set(PONY_INPUT_MODULES "")
set(PONY_WORLD_MODULES "")

pony_apply_flags(PonyEngine.Core TRUE)

pony_apply_flags(PonyEngine.Log TRUE)
pony_apply_flags(PonyEngine.Log.Ext TRUE)
pony_apply_flags(PonyEngine.Log.Impl TRUE)
pony_add_to_module_list(PonyEngine.Log.Impl PONY_LOG_MODULES)
pony_apply_flags(PonyEngine.Log.Console.Impl TRUE)
pony_add_to_module_list(PonyEngine.Log.Console.Impl PONY_LOG_MODULES)
pony_apply_flags(PonyEngine.Log.File.Impl TRUE)
pony_add_to_module_list(PonyEngine.Log.File.Impl PONY_LOG_MODULES)
pony_apply_flags(PonyEngine.Log.WinDebug.Impl TRUE)
pony_add_to_module_list(PonyEngine.Log.WinDebug.Impl PONY_LOG_MODULES)

pony_apply_flags(PonyEngine.Time TRUE)
pony_apply_flags(PonyEngine.Time.Impl TRUE)
pony_add_to_module_list(PonyEngine.Time.Impl PONY_TIME_MODULES)

pony_apply_flags(PonyEngine.Job TRUE)
pony_apply_flags(PonyEngine.Job.Impl TRUE)
pony_add_to_module_list(PonyEngine.Job.Impl PONY_JOB_MODULES)

pony_apply_flags(PonyEngine.File TRUE)
pony_apply_flags(PonyEngine.File.Impl TRUE)
pony_add_to_module_list(PonyEngine.File.Impl PONY_FILE_MODULES)

pony_apply_flags(PonyEngine.Resource TRUE)
pony_apply_flags(PonyEngine.Resource.Ext TRUE)
pony_apply_flags(PonyEngine.Resource.Impl TRUE)
pony_add_to_module_list(PonyEngine.Resource.Impl PONY_RESOURCE_MODULES)
pony_apply_flags(PonyEngine.Resource.Pack TRUE)
pony_apply_flags(PonyEngine.Resource.Pack.Impl TRUE)
pony_add_to_module_list(PonyEngine.Resource.Pack.Impl PONY_RESOURCE_MODULES)
pony_apply_flags(PonyEngine.Resource.Text.Impl TRUE)
pony_add_to_module_list(PonyEngine.Resource.Text.Impl PONY_RESOURCE_MODULES)
pony_apply_flags(PonyEngine.Resource.World.Ext TRUE)
pony_apply_flags(PonyEngine.Resource.World.Impl TRUE)
pony_add_to_module_list(PonyEngine.Resource.World.Impl PONY_RESOURCE_MODULES)
pony_apply_flags(PonyEngine.Resource.World.Meta.Impl TRUE)
pony_add_to_module_list(PonyEngine.Resource.World.Meta.Impl PONY_RESOURCE_MODULES)
pony_apply_flags(PonyEngine.Resource.World.Hierarchy.Impl TRUE)
pony_add_to_module_list(PonyEngine.Resource.World.Hierarchy.Impl PONY_RESOURCE_MODULES)

pony_apply_flags(PonyEngine.Display TRUE)
pony_apply_flags(PonyEngine.Display.Impl TRUE)
pony_add_to_module_list(PonyEngine.Display.Impl PONY_DISPLAY_MODULES)

pony_apply_flags(PonyEngine.WinInput TRUE)
pony_apply_flags(PonyEngine.WinInput.Impl TRUE)
pony_add_to_module_list(PonyEngine.WinInput.Impl PONY_INPUT_MODULES)
pony_apply_flags(PonyEngine.RawInput TRUE)
pony_apply_flags(PonyEngine.RawInput.Ext TRUE)
pony_apply_flags(PonyEngine.RawInput.Impl TRUE)
pony_add_to_module_list(PonyEngine.RawInput.Impl PONY_INPUT_MODULES)
pony_apply_flags(PonyEngine.RawInput.Keyboard.Impl TRUE)
pony_add_to_module_list(PonyEngine.RawInput.Keyboard.Impl PONY_INPUT_MODULES)
pony_apply_flags(PonyEngine.RawInput.Mouse.Impl TRUE)
pony_add_to_module_list(PonyEngine.RawInput.Mouse.Impl PONY_INPUT_MODULES)
pony_apply_flags(PonyEngine.RawInput.XInput.Impl TRUE)
pony_add_to_module_list(PonyEngine.RawInput.XInput.Impl PONY_INPUT_MODULES)

pony_apply_flags(PonyEngine.World TRUE)
pony_apply_flags(PonyEngine.World.Impl TRUE)
pony_add_to_module_list(PonyEngine.World.Impl PONY_WORLD_MODULES)
pony_apply_flags(PonyEngine.World.Meta TRUE)
pony_apply_flags(PonyEngine.World.Meta.Impl TRUE)
pony_add_to_module_list(PonyEngine.World.Meta.Impl PONY_WORLD_MODULES)
pony_apply_flags(PonyEngine.World.Hierarchy TRUE)
pony_apply_flags(PonyEngine.World.Hierarchy.Impl TRUE)
pony_add_to_module_list(PonyEngine.World.Hierarchy.Impl PONY_WORLD_MODULES)

pony_apply_flags(PonyEngine.Application TRUE)
pony_apply_flags(PonyEngine.Application.Impl TRUE)

if(PONY_ENGINE_ADD_SAMPLE)
	message(VERBOSE "Adding sample")
	add_subdirectory("Samples/${PONY_ENGINE_SAMPLE_NAME}/Sample")
endif()

pony_apply_flags(Sample FALSE)
pony_add_to_module_list(Sample PONY_GAME_MODULES)

set(PONY_INSTALL_TARGETS PonyEngine.Application.Impl)
if(PONY_MAKE_GROUPS)
	pony_manage_module_group(PONY_LOG_MODULES PonyModule.Log TRUE PONY_INSTALL_TARGETS)
	pony_manage_module_group(PONY_TIME_MODULES PonyModule.Time TRUE PONY_INSTALL_TARGETS)
	pony_manage_module_group(PONY_JOB_MODULES PonyModule.Job TRUE PONY_INSTALL_TARGETS)
	pony_manage_module_group(PONY_INPUT_MODULES PonyModule.Input TRUE PONY_INSTALL_TARGETS)
	pony_manage_module_group(PONY_DISPLAY_MODULES PonyModule.Display TRUE PONY_INSTALL_TARGETS)
	pony_manage_module_group(PONY_RENDER_MODULES PonyModule.Render TRUE PONY_INSTALL_TARGETS)
	pony_manage_module_group(PONY_FILE_MODULES PonyModule.File TRUE PONY_INSTALL_TARGETS)
	pony_manage_module_group(PONY_RESOURCE_MODULES PonyModule.Resource TRUE PONY_INSTALL_TARGETS)
	pony_manage_module_group(PONY_WORLD_MODULES PonyModule.World TRUE PONY_INSTALL_TARGETS)
	pony_manage_module_group(PONY_GAME_MODULES PonyModule.Game FALSE PONY_INSTALL_TARGETS)
else()
	pony_add_application_modules(
		${PONY_LOG_MODULES}
		${PONY_TIME_MODULES}
		${PONY_JOB_MODULES}
		${PONY_INPUT_MODULES}
		${PONY_DISPLAY_MODULES}
		${PONY_RENDER_MODULES}
		${PONY_FILE_MODULES}
		${PONY_RESOURCE_MODULES}
		${PONY_WORLD_MODULES}
		${PONY_GAME_MODULES}
	)
endif()

install(TARGETS ${PONY_INSTALL_TARGETS}
	RUNTIME DESTINATION .
	LIBRARY DESTINATION .
)
