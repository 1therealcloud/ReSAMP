add_executable(gta_sa WIN32
	Network/checkpoints.cpp
	Core/Archive/ArchiveFiles.cpp
	Core/Archive/ArchiveFS.cpp
	Core/Archive/CryptoContext.cpp
	Core/Archive/Hasher.cpp
	Core/Archive/KeyPair.cpp
	Core/Archive/Signer.cpp
	Core/Archive/TinyEncrypt.cpp
	Network/actorpool.cpp
	Network/gangzonepool.cpp
	Network/labelpool.cpp
	Network/localplayer.cpp
	Network/menupool.cpp
	Network/netgame.cpp
	Network/offline.cpp
	Network/netrpc.cpp
	Animation/PedAnims.cpp
	Peds/PedSpecialActions.cpp
	Core/Maths/GameQuaternion.cpp
	Weapons/PedShots.cpp
	World/Objects/ObjectMaterial.cpp
	Peds/PedAttachments.cpp
	Audio/AEAudioMixer.cpp
	Audio/AEUserTrackDecoder.cpp
	Audio/AudioStream.cpp
	Network/objectpool.cpp
	Network/pickuppool.cpp
	Network/playerpool.cpp
	Network/remoteplayer.cpp
	Network/rakhook.cpp
	Network/rpcids.cpp
	Network/scriptrpc.cpp
	Network/textdrawpool.cpp
	Network/vehiclepool.cpp
	Animation/AnimBlendAssocGroup.cpp
	Animation/AnimBlendAssociation.cpp
	Animation/AnimBlendClumpData.cpp
	Animation/AnimBlendHierarchy.cpp
	Animation/AnimBlendNode.cpp
	Animation/AnimBlendSequence.cpp
	Animation/AnimBlendUpdate.cpp
	Animation/AnimManager.cpp
	Animation/AnimManagerData.cpp
	Animation/RpAnimBlend.cpp
	Animation/RpAnimBlendClump.cpp
	Audio/AEAmbienceTrackManager.cpp
	Audio/AEAudioChannel.cpp
	Audio/AEAudioEntity.cpp
	Audio/AEAudioEnvironment.cpp
	Audio/AEAudioHardwarePC.cpp
	Audio/AEAudioUtility.cpp
	Audio/AECollisionAudioEntity.cpp
	Audio/AEDataStream.cpp
	Audio/AEDoorAudioEntity.cpp
	Audio/AEExplosionAudioEntity.cpp
	Audio/AEFireAudioEntity.cpp
	Audio/AEFrontendAudioEntity.cpp
	Audio/AEGlobalWeaponAudioEntity.cpp
	Audio/AEPCBankLoader.cpp
	Audio/AEPCTrackLoader.cpp
	Audio/AEPedAudioEntity.cpp
	Audio/AEPedSpeechAudioEntity.cpp
	Audio/AEPoliceScannerAudioEntity.cpp
	Audio/AEPedWeaponAudioEntity.cpp
	Audio/AERadioTrackManager.cpp
	Audio/AEScriptAudioEntity.cpp
	Audio/AESmoothFadeThread.cpp
	Audio/AESoundManager.cpp
	Audio/AEStaticChannel_PC.cpp
	Audio/AEStreamingChannel.cpp
	Audio/AEStreamingDecoder.cpp
	Audio/AEStreamThread.cpp
	Audio/AEStreamTransformer.cpp
	Audio/AETwinLoopSoundManager.cpp
	Audio/AEUserRadioTrackManager.cpp
	Audio/AEVehicleAudioEntity.cpp
	Audio/AEVorbisDecoder.cpp
	Audio/AEWaterCannonAudioEntity.cpp
	Audio/AEWeaponAudioEntity.cpp
	Audio/AEWeatherAudioEntity.cpp
	Audio/AudioEngine.cpp
	Audio/audiozones.cpp
	World/Buildings/Building.cpp
	World/Buildings/IplStore.cpp
	World/Buildings/RemovedBuildings.cpp
	Peds/Clothes/Clothes.cpp
	Peds/Clothes/ClothesBuilder.cpp
	Collision/ColBox.cpp
	Collision/ColBvh.cpp
	Collision/ColLine.cpp
	Collision/ColLoader.cpp
	Collision/Collision.cpp
	Collision/CollisionGrid.cpp
	Collision/CollisionPlugin.cpp
	Collision/ColModel.cpp
	Collision/ColPoint.cpp
	Collision/ColSphere.cpp
	Collision/ColStore.cpp
	Collision/ColTriangle.cpp
	Collision/TempColModels.cpp
	Vehicles/DriverlessControl.cpp
	World/entryexits.cpp
	Peds/Respawn.cpp
	World/garages.cpp
	World/pathfind.cpp
	World/pickups.cpp
	Scripts/script.cpp
	Scripts/script2.cpp
	Scripts/script3.cpp
	Scripts/script4.cpp
	Scripts/script5.cpp
	Scripts/script6.cpp
	Scripts/script7.cpp
	Scripts/script8.cpp
	Scripts/script9.cpp
	Scripts/script10.cpp
	Scripts/script11.cpp
	Scripts/script12.cpp
	Scripts/script13.cpp
	FrontEnd/OnscreenTimer.cpp
	Peds/Route.cpp
	World/shopping.cpp
	Scripts/Native/World.cpp
	World/trafficlights.cpp
	Renderer/Camera.cpp
	World/Clock.cpp
	app/ControllerConfig.cpp
	Core/Directory.cpp
	Core/Exceptions.cpp
	World/Objects/Dummy.cpp
	World/Entity/Entity.cpp
	World/EntryInfoList.cpp
	GUI/ExtraSettings.cpp
	World/FileLoader.cpp
	Core/FileMgr.cpp
	World/Fire.cpp
	app/Game.cpp
	Core/General.cpp
	Core/KeyGen.cpp
	Core/StbImage.cpp
	Core/Log.cpp
	app/Frame.cpp
	app/Pad.cpp
	World/Entity/Physical.cpp
	World/Entity/Placeable.cpp
	Peds/player.cpp
	World/Pools.cpp
	World/PtrList.cpp
	World/QuadTree.cpp
	World/References.cpp
	Renderer/Renderer.cpp
	World/Ropes.cpp
	Peds/Stats.cpp
	Collision/SurfaceTable.cpp
	Renderer/TimeCycle.cpp
	Core/Timer.cpp
	World/World.cpp
	World/Zones.cpp
	Renderer/ScriptCamera.cpp
	Renderer/Effects/fx.cpp
	Renderer/Effects/fxEmitter.cpp
	Renderer/Effects/fxInfo.cpp
	Renderer/Effects/fxInterp.cpp
	Core/Templates/ItemList.cpp
	Renderer/Effects/fxLoad.cpp
	Renderer/Effects/fxManager.cpp
	Renderer/Effects/fxMem.cpp
	Renderer/Effects/fxPrim.cpp
	Renderer/Effects/fxSystem.cpp
	Renderer/Effects/fxUtils.cpp
	Event/EventHandler.cpp
	Event/EventGroup.cpp
	Event/Events.cpp
	Event/EventSources.cpp
	FrontEnd/Frontend.cpp
	FrontEnd/Frontend_PC.cpp
	FrontEnd/Hud.cpp
	FrontEnd/Menus.cpp
	FrontEnd/MenuSystem.cpp
	FrontEnd/Radar.cpp
	ModLoader/DataMerge.cpp
	ModLoader/DataTraits.cpp
	ModLoader/ModAudio.cpp
	ModLoader/ModFiles.cpp
	ModLoader/ModLoader.cpp
	ModLoader/ModRefresh.cpp
	ModLoader/ModStreaming.cpp
	ModLoader/ModLoaderIni.cpp
	ModLoader/ModLoaderMenu.cpp
	Plugins/PluginApi.cpp
	Plugins/PluginCamera.cpp
	Plugins/PluginGui.cpp
	Plugins/PluginManager.cpp
	Plugins/PluginPeds.cpp
	Plugins/PluginSamp.cpp
	Plugins/PluginScreen.cpp
	Plugins/PluginVehicles.cpp
	Plugins/PluginWorld.cpp
	World/Interiors/FurnitureManager.cpp
	World/Interiors/Interior.cpp
	World/Interiors/InteriorBedroom.cpp
	World/Interiors/InteriorGroup.cpp
	World/Interiors/InteriorKitchen.cpp
	World/Interiors/InteriorLounge.cpp
	World/Interiors/InteriorManager.cpp
	World/Interiors/InteriorOffice.cpp
	World/Interiors/InteriorShop.cpp
	Core/CdStream.cpp
	Core/Maths/EulerAng.cpp
	Core/Maths/Maths.cpp
	Core/Maths/Matrix.cpp
	Core/Maths/Quaternion.cpp
	Core/Maths/Vector.cpp
	ModelInfo/AtomicModelInfo.cpp
	ModelInfo/BaseModelInfo.cpp
	ModelInfo/ClumpModelInfo.cpp
	ModelInfo/LodAtomicModelInfo.cpp
	ModelInfo/ModelInfo.cpp
	ModelInfo/PedModelInfo.cpp
	ModelInfo/VehicleModelInfo.cpp
	ModelInfo/WeaponModelInfo.cpp
	ModelInfo/ModelUtil.cpp
	World/Objects/BreakObject.cpp
	Scripts/Native/CarMod.cpp
	World/Objects/DummyObject.cpp
	World/Objects/Object.cpp
	World/Objects/ObjectData.cpp
	World/Objects/Projectile.cpp
	Peds/CivilianPed.cpp
	Peds/Ped.cpp
	Peds/PedFight.cpp
	Peds/PedGeometryAnalyser.cpp
	Peds/IK/PedIK.cpp
	Peds/PedIntelligence.cpp
	Peds/pedplacement.cpp
	Peds/PedParachute.cpp
	Peds/PedTaskRecord.cpp
	Peds/PlayerPed.cpp
	Peds/PlayerSlots.cpp
	Peds/PedActions.cpp
	Peds/PedActors.cpp
	Renderer/Pipes/CarFXRenderer.cpp
	Renderer/Pipes/CustomBuildingRenderer.cpp
	Renderer/Pipes/CustomBuildingDNPipeline.cpp
	Renderer/Pipes/CustomBuildingPipeline.cpp
	Renderer/Pipes/CustomCarEnvMapPipeline.cpp
	Renderer/Pipes/CustomPipelinesCommon.cpp
	Renderer/Pipes/PC_GrassRenderer.cpp
	World/PC_PlantsMgr.cpp
	World/PC_PlantsMgr_overlay.cpp
	Peds/IK/BoneNode.cpp
	Peds/IK/IKChain.cpp
	Renderer/2dEffect.cpp
	Renderer/birds.cpp
	Renderer/clouds.cpp
	Renderer/Coronas.cpp
	Renderer/CustomCarPlateMgr.cpp
	Renderer/CustomRoadsignMgr.cpp
	Renderer/Draw.cpp
	Renderer/fluff.cpp
	Renderer/font.cpp
	Renderer/glass.cpp
	Renderer/GpuScene.cpp
	Renderer/Im2dCache.cpp
	Renderer/mblur.cpp
	Renderer/MotionVectors.cpp
	Renderer/Upscaler.cpp
	Renderer/occlusion.cpp
	Renderer/PointLights.cpp
	Renderer/PostEffects.cpp
	Renderer/CloudLayer.cpp
	Renderer/RealSkybox.cpp
	Renderer/RealTimeShadow.cpp
	Renderer/RtShadows.cpp
	Renderer/Shadows.cpp
	Renderer/skidmarks.cpp
	Renderer/specialfx.cpp
	Renderer/Sprite.cpp
	Renderer/sprite2d.cpp
	Renderer/StencilShadows.cpp
	Renderer/streaming.cpp
	Renderer/watercannon.cpp
	Renderer/weather.cpp
	Renderer/windmodifiers.cpp
	Renderer/worldscan.cpp
	Renderer/zonecull.cpp
	Renderer/StreamingUtil.cpp
	Renderer/RwStuff/handy.cpp
	Renderer/RwStuff/lights.cpp
	Core/MemoryMgr.cpp
	Renderer/RwStuff/NodeNamePlugin.cpp
	Renderer/RwStuff/PipelinePlugin.cpp
	Renderer/RwStuff/RwCam.cpp
	Renderer/RwStuff/TexDb.cpp
	Renderer/RwStuff/TxdLoad.cpp
	Renderer/RwStuff/TxdStore.cpp
	Renderer/RwStuff/VisibilityPlugins.cpp
	Renderer/RwStuff/WindPlugin.cpp
	Task/Task.cpp
	Task/TaskAnims.cpp
	Task/TaskAttack.cpp
	Task/TaskBasic.cpp
	Task/TaskCar.cpp
	Task/TaskCarAccessories.cpp
	Task/TaskCarUtils.cpp
	Task/TaskCollisionResponse.cpp
	Task/TaskGoTo.cpp
	Task/TaskJumpFall.cpp
	Task/TaskManager.cpp
	Task/TaskPlayer.cpp
	Task/TaskSecondary.cpp
	FrontEnd/Messages.cpp
	FrontEnd/Text.cpp
	Core/Charset.cpp
	Vehicles/Automobile.cpp
	Vehicles/Bike.cpp
	Vehicles/Bmx.cpp
	Vehicles/boat.cpp
	Vehicles/DamageMgr.cpp
	Vehicles/door.cpp
	Vehicles/Floater.cpp
	Vehicles/handlingMgr.cpp
	Vehicles/Heli.cpp
	Vehicles/MonsterTruck.cpp
	Vehicles/Planes.cpp
	Vehicles/QuadBike.cpp
	Vehicles/Trailer.cpp
	Vehicles/train.cpp
	Vehicles/Transmission.cpp
	Vehicles/Vehicle.cpp
	Vehicles/VehicleAnimGroupData.cpp
	Vehicles/WaterCreatures.cpp
	Vehicles/WaterLevel.cpp
	Vehicles/VehicleScript.cpp
	World/PlantSurfPropMgr.cpp
	Weapons/BulletInfo.cpp
	Weapons/Explosion.cpp
	Weapons/ProjectileInfo.cpp
	Weapons/ShotInfo.cpp
	Weapons/Weapon.cpp
	Weapons/WeaponEffects.cpp
	Weapons/WeaponInfo.cpp
	app/main.cpp
	app/startuplog.cpp
	app/window.cpp
	app/input.cpp
	app/events.cpp
	app/keyboard.cpp
	app/padstate.cpp
	app/skeleton.cpp
	Scripts/ScriptConsole.cpp
	Scripts/CustomScript.cpp
	Scripts/ScriptMemory.cpp
	Audio/ScriptAudioStream.cpp
	GUI/chatbubble.cpp
	GUI/chatwindow.cpp
	GUI/cmdprocs.cpp
	GUI/clientconfig.cpp
	GUI/cmdwindow.cpp
	GUI/deathwindow.cpp
	GUI/dialog.cpp
	GUI/DXUT/dxutgui.cpp
	GUI/DXUT/dxutime.cpp
	GUI/downloadwindow.cpp
	GUI/DXUT/fontface.cpp
	GUI/DXUT/fontrender.cpp
	GUI/GraphicsMenu.cpp
	GUI/gui.cpp
	GUI/ImGuiMenu.cpp
	GUI/console.cpp
	GUI/DXUT/guibase.cpp
	GUI/helpdialog.cpp
	GUI/label.cpp
	GUI/netstats.cpp
	World/Objects/ObjectMaterialText.cpp
	World/Objects/ObjectScript.cpp
	GUI/playertags.cpp
	GUI/scoreboard.cpp
	GUI/screenshot.cpp
	GUI/spawnscreen.cpp
	GUI/textdraw.cpp
	GUI/model_preview.cpp
	GUI/textdrawselection.cpp
	GUI/objectedit.cpp
)

if(WIN32)
	target_sources(gta_sa PRIVATE app/gta_sa.rc app/devicedialog.cpp Core/Platform/windows.cpp)
elseif(CMAKE_SYSTEM_NAME STREQUAL "Linux")
	target_sources(gta_sa PRIVATE Core/Platform/posix.cpp Core/Platform/linux.cpp)
elseif(APPLE)
	target_sources(gta_sa PRIVATE Core/Platform/posix.cpp Core/Platform/macos.cpp)
else()
	message(FATAL_ERROR "no platform layer for ${CMAKE_SYSTEM_NAME}")
endif()
# the system's headers have names of the game's
set_source_files_properties(Core/Platform/windows.cpp Core/Platform/posix.cpp Core/Platform/linux.cpp Core/Platform/macos.cpp
	PROPERTIES SKIP_PRECOMPILE_HEADERS ON)

# the commit, branch and day of the build for the console's start, looked at on each build
find_package(Git QUIET)
set(BUILD_INFO_HEADER ${CMAKE_CURRENT_BINARY_DIR}/generated/buildinfo.h)
add_custom_target(gta_sa_buildinfo
	COMMAND ${CMAKE_COMMAND} -DGIT_EXECUTABLE=${GIT_EXECUTABLE} -DSOURCE_DIR=${CMAKE_SOURCE_DIR} -DOUTPUT=${BUILD_INFO_HEADER}
		-P ${CMAKE_CURRENT_SOURCE_DIR}/buildinfo.cmake
	BYPRODUCTS ${BUILD_INFO_HEADER}
	VERBATIM)
add_dependencies(gta_sa gta_sa_buildinfo)
target_include_directories(gta_sa PRIVATE ${CMAKE_CURRENT_BINARY_DIR}/generated)

set_target_properties(gta_sa PROPERTIES CXX_STANDARD 17 CXX_STANDARD_REQUIRED ON CXX_EXTENSIONS OFF)
target_precompile_headers(gta_sa PRIVATE $<$<COMPILE_LANGUAGE:CXX>:${GTA_SRC_DIR}/stdafx.h>)

target_include_directories(gta_sa PRIVATE
	${GTA_SRC_DIR}
	${CMAKE_SOURCE_DIR}/include
	${THIRDPARTY_DIR}
	${THIRDPARTY_DIR}/dr_libs)
target_compile_definitions(gta_sa PRIVATE $<$<CONFIG:Debug>:_DEBUG> $<$<NOT:$<CONFIG:Debug>>:NDEBUG>)
target_link_libraries(gta_sa PRIVATE librw librwgta RakNet SDL3::SDL3 CURL::libcurl Freetype::Freetype Vorbis::vorbisfile OpenAL::OpenAL Tracy::TracyClient imgui)

# dlls librw loads at runtime (amd fsr's), next to the exe
get_target_property(librw_runtime_files librw LIBRW_RUNTIME_FILES)
if(librw_runtime_files)
	add_custom_command(TARGET gta_sa POST_BUILD
		COMMAND ${CMAKE_COMMAND} -E copy_if_different ${librw_runtime_files} $<TARGET_FILE_DIR:gta_sa>
		VERBATIM)
endif()

if(WIN32)
	target_compile_definitions(gta_sa PRIVATE WIN32 _WINDOWS _WINSOCKAPI_ CURL_STATICLIB)
	target_link_libraries(gta_sa PRIVATE iconv winmm ws2_32 crypt32 secur32 bcrypt iphlpapi imm32 setupapi version cfgmgr32 psapi comctl32 dbghelp)
	if(MSVC)
		target_compile_options(gta_sa PRIVATE /W3)
		# silentpatch's: the device dialog with the system's visual styles, common controls 6
		target_link_options(gta_sa PRIVATE "/MANIFESTDEPENDENCY:type='win32' name='Microsoft.Windows.Common-Controls' version='6.0.0.0' processorArchitecture='*' publicKeyToken='6595b64144ccf1df' language='*'")
	endif()
	set_target_properties(gta_sa PROPERTIES
		VS_DEBUGGER_WORKING_DIRECTORY "${GTA_GAME_DIR}"
		VS_DEBUGGER_COMMAND_ARGUMENTS "${GTA_DEBUG_ARGS}")
elseif(APPLE)
	target_link_libraries(gta_sa PRIVATE Iconv::Iconv "-framework CoreFoundation" "-framework CoreServices")
else()
	find_package(Threads REQUIRED)
	target_compile_definitions(gta_sa PRIVATE HAVE_FONTCONFIG)
	target_link_libraries(gta_sa PRIVATE Fontconfig::Fontconfig Threads::Threads ${CMAKE_DL_LIBS})
endif()
