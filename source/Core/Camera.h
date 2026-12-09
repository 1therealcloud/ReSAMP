// Partial: declarations are added as decompiled units need them.
#pragma once

#include "../Renderer/Draw.h"
#include "Placeable.h"
#include "Timer.h" // as Android's Camera.h
#include "dma.h"

struct rw::Camera;
class CEntity;
class CPed;
class CVector;

enum CarZoomLevel
{
    ZOOM_ZERO,
    ZOOM_ONE,
    ZOOM_TWO,
    ZOOM_THREE,
    ZOOM_FOUR,
    ZOOM_FIVE,
};

// SetZoomValueCamStringScript's ZoomVal: the DWARF's anonymous enum (camera.h:48)
enum
{
    SCRIPT_ZOOM_ONE,
    SCRIPT_ZOOM_TWO,
    SCRIPT_ZOOM_THREE,
};

// CCamera::WhoIsInControlOfTheCamera and TakeControl's WhoIsTakingControl: the DWARF's anonymous enum (camera.h:54)
enum
{
    NO_ONE,
    SCRIPT_CAM_CONTROL,
    OBBE_CAM_CONTROL,
};

// CCamera::GetFadingDirection's results: the DWARF's anonymous enum (camera.h:52)
enum
{
    FADING_OUT,
    FADING_IN,
    NOT_FADING,
};

// CCamera::GetScreenFadeStatus's results: the DWARF's anonymous enum (camera.h:53)
enum
{
    CLEAR_SCREEN,
    IN_MIDDLE_OF_FADING,
    DARK_SCREEN,
};

// CCamera::m_iModeObbeCamIsInForCar, the cinema camera's shots: the DWARF's anonymous enum (camera.h:66)
enum
{
    MOVIECAM0,
    MOVIECAM1,
    MOVIECAM2,
    MOVIECAM3,
    MOVIECAM4,
    MOVIECAM5,
    MOVIECAM6,
    MOVIECAM7,
    MOVIECAM8,
    MOVIECAM9,
    MOVIECAM10,
    MOVIECAM11,
    MOVIECAM12,
    MOVIECAM13,
    MOVIECAM14,
    MOVIECAM15,
    MOVIECAM16,
    MOVIECAM17,
    MOVIECAM18,
    MOVIECAM19,
    MOVIECAM20,
    MOVIECAM21,
    MOVIECAM22,
    MOVIECAM23,
    MOVIECAM24,
    MOVIECAM25,
    MOVIECAMPLANE1,
    MOVIECAMPLANE2,
    MOVIECAMPLANE3,
    CAM_ON_A_STRING_LAST_RESORT,
    NOT_IN_OBBE_MODE_YET,
};

// CCamera::GetLookDirection()'s directions
enum
{
    LOOKING_BEHIND,
    LOOKING_LEFT,
    LOOKING_RIGHT,
    LOOKING_FORWARD,
};

// 0x238 bytes: Render2dStuff and RenderScene index Cams with that stride
class CPed;

class CCam
{
public:
    bool Using3rdPersonMouseCam();
    bool GetWeaponFirstPersonOn();
    // the camera modes (an anonymous enum in the DWARF, Camera.h:101)
    enum
    {
        MODE_NONE,
        MODE_TOPDOWN,
        MODE_GTACLASSIC,
        MODE_BEHINDCAR,
        MODE_FOLLOWPED,
        MODE_AIMING,
        MODE_DEBUG,
        MODE_SNIPER,
        MODE_ROCKETLAUNCHER,
        MODE_MODELVIEW,
        MODE_BILL,
        MODE_SYPHON,
        MODE_CIRCLE,
        MODE_CHEESYZOOM,
        MODE_WHEELCAM,
        MODE_FIXED,
        MODE_1STPERSON,
        MODE_FLYBY,
        MODE_CAM_ON_A_STRING,
        MODE_REACTION,
        MODE_FOLLOW_PED_WITH_BIND,
        MODE_CHRIS,
        MODE_BEHINDBOAT,
        MODE_PLAYER_FALLEN_WATER,
        MODE_CAM_ON_TRAIN_ROOF,
        MODE_CAM_RUNNING_SIDE_TRAIN,
        MODE_BLOOD_ON_THE_TRACKS,
        MODE_IM_THE_PASSENGER_WOOWOO,
        MODE_SYPHON_CRIM_IN_FRONT,
        MODE_PED_DEAD_BABY,
        MODE_PILLOWS_PAPS,
        MODE_LOOK_AT_CARS,
        MODE_ARRESTCAM_ONE,
        MODE_ARRESTCAM_TWO,
        MODE_M16_1STPERSON,
        MODE_SPECIAL_FIXED_FOR_SYPHON,
        MODE_FIGHT_CAM,
        MODE_TOP_DOWN_PED,
        MODE_LIGHTHOUSE,
        MODE_SNIPER_RUNABOUT,
        MODE_ROCKETLAUNCHER_RUNABOUT,
        MODE_1STPERSON_RUNABOUT,
        MODE_M16_1STPERSON_RUNABOUT,
        MODE_FIGHT_CAM_RUNABOUT,
        MODE_EDITOR,
        MODE_HELICANNON_1STPERSON,
        MODE_CAMERA,
        MODE_ATTACHCAM,
        MODE_TWOPLAYER,
        MODE_TWOPLAYER_IN_CAR_AND_SHOOTING,
        MODE_TWOPLAYER_SEPARATE_CARS,
        MODE_ROCKETLAUNCHER_HS,
        MODE_ROCKETLAUNCHER_RUNABOUT_HS,
        MODE_AIMWEAPON,
        MODE_TWOPLAYER_SEPARATE_CARS_TOPDOWN,
        MODE_AIMWEAPON_FROMCAR,
        MODE_DW_HELI_CHASE,
        MODE_DW_CAM_MAN,
        MODE_DW_BIRDY,
        MODE_DW_PLANE_SPOTTER,
        MODE_DW_DOG_FIGHT,
        MODE_DW_FISH,
        MODE_DW_PLANECAM1,
        MODE_DW_PLANECAM2,
        MODE_DW_PLANECAM3,
        MODE_AIMWEAPON_ATTACHED,
    };
    // CQueuedMode's zoom limits (CCamera::ClearPlayerWeaponMode's MinZoom and MaxZoom): two anonymous enums in the
    // DWARF (Camera.h:170 and 171)
    enum
    {
        PED_MAX_ZOOM_IN = -1,
    };
    enum
    {
        PED_MAX_ZOOM_OUT = 1,
    };
    bool m_bCamLookingAtVector;            // 0x00
    bool m_bCollisionChecksOn;             // 0x01
    bool LookBehindCamWasInFront;          // 0x02
    bool LookingBehind;                    // 0x3
    bool LookingLeft;                      // 0x4
    bool LookingRight;                     // 0x5
    // PC has no ResetKeyboardStatics: Init sets ResetStatics and Rotating
    bool ResetStatics;                       // 0x06
    bool Rotating;                           // 0x07
    int16 Mode;                              // 0x08
    int m_iDoCollisionChecksOnFrameNum;      // 0x0c
    int m_iDoCollisionCheckEveryNumOfFrames; // 0x10
    int m_iFrameNumWereAt;                   // 0x14
    uint8 _pad20[0x28 - 0x20];               // 0x18: not declared yet (two more than Android's)
    int32 DirectionWasLooking;               // 0x20
    // PC's floats from here aren't Android's
    float m_fSyphonModeTargetZOffSet;        // 0x24
    uint8 _pad3c[0x40 - 0x3c];               // 0x28: not declared yet
    float m_fAlphaSpeedOverOneFrame;         // 0x2c: KeepTrackOfTheSpeed
    float m_fBetaSpeedOverOneFrame;          // 0x30
    float m_fCloseInPedHeightOffset;         // 0x34
    float m_fCloseInPedHeightOffsetSpeed;    // 0x38
    float m_fCloseInCarHeightOffset;         // 0x3c
    float m_fCloseInCarHeightOffsetSpeed;    // 0x40
    float m_fFovSpeedOverOneFrame;           // 0x44: KeepTrackOfTheSpeed
    uint8 _pad78[0x7c - 0x78];               // 0x48: not declared yet
    // from here on, Android's members at Android's places
    float m_fTransitionBeta;              // 0x4c
    float m_fTrueBeta;                    // 0x50
    float m_fTrueAlpha;                   // 0x54
    float Alpha;                          // 0x58
    float AlphaSpeed;                     // 0x5c
    float FOV;                            // 0x60
    float FOVSpeed;                       // 0x64
    float Beta;                           // 0x68
    float BetaSpeed;                      // 0x6c
    float Distance;                       // 0x70
    float DistanceSpeed;                  // 0x74
    float CA_MIN_DISTANCE;                // 0x78
    float CA_MAX_DISTANCE;                // 0x7c
    float SpeedVar;                       // 0x80
    float m_fTargetZoomGroundOne;         // 0x84
    float m_fTargetZoomGroundTwo;         // 0x88
    float m_fTargetZoomGroundThree;       // 0x8c
    float m_fTargetZoomOneZExtra;         // 0x90
    float m_fTargetZoomTwoZExtra;         // 0x94
    float m_fTargetZoomTwoInteriorZExtra; // 0x98
    float m_fTargetZoomThreeZExtra;       // 0x9c
    float Beta_Targeting;                 // 0x0a0
    float X_Targetting;                   // 0x0a4
    float Y_Targetting;                   // 0x0a8
    int32 CarWeAreFocussingOn;            // 0x0ac
    float CarWeAreFocussingOnI;           // 0x0b0
    float m_fCamBumpedHorz;               // 0x0b4
    float m_fCamBumpedVert;               // 0x0b8
    int32 m_nCamBumpedTime;               // 0x0bc
    static int32 CAM_BUMPED_SWING_PERIOD;
    static int32 CAM_BUMPED_END_TIME;
    static float CAM_BUMPED_DAMP_RATE;
    static float CAM_BUMPED_MOVE_MULT;
    CVector m_cvecSourceSpeedOverOneFrame;  // 0x0c0
    CVector m_cvecTargetSpeedOverOneFrame;  // 0x0cc
    CVector m_cvecUpOverOneFrame;           // 0x0d8
    CVector m_cvecTargetCoorsForFudgeInter; // 0x0e4
    CVector m_cvecCamFixedModeVector;       // 0x0f0
    CVector m_cvecCamFixedModeSource;       // 0x0fc
    CVector m_cvecCamFixedModeUpOffSet;     // 0x108
    CVector m_vecLastAboveWaterCamPosition; // 0x114
    CVector m_vecBufferedPlayerBodyOffset;  // 0x120
    CVector Front;                          // 0x12c
    CVector Source;                         // 0x138
    CVector SourceBeforeLookBehind;         // 0x144
    CVector Up;                             // 0x150
    CVector m_aTargetHistoryPos[4];         // 0x15c
    uint32 m_nTargetHistoryTime[4];         // 0x18c
    CEntity* CamTargetEntity;               // 0x19c
public:
    CCam()
    {
        Init();
    }
    ~CCam() {}
    // Android's, unused here, where Android's CCam declares it. It isn't dropped: without it PedGroup.cpp's
    // AllocateDefaultTask (5f8180) and ControllerConfig.cpp's 52fe10 move (stl, 2026-11-19; EventHandler.cpp's 4c27d4,
    // which it was first kept for, no longer does)
    void AvoidWallsTopDownPed(const CVector&, const CVector&, float*, float*, float);
    void Init();
    void Process();
    void ClipBeta();
    bool GetBoatLook_L_R_HeightOffset(float& HeightOffset);
    void GetVectorsReadyForRW();
    bool LookBehind();
    bool LookRight(bool bIsRight);
    // From the DWARF (Camera.h:297-306): declared in the original, with no PC function known to be them
    bool CollisionPointsVerticalLineCheck(const CVector&, const float&, const CVector&, const float, const float, float&, bool, const CVector&);
    float GetPlayerVelocityFor1stPerson();
    void LoadRoutine(uint8*, uint32);
    void PrintMode();
    void KeepTrackOfTheSpeed(const CVector& TheSource, const CVector& TheTargetToLookAt, const CVector& TheUpVector, const float& TrueAlpha, const float& TrueBeta,
                             const float& TheFOV);
    void Process_Fixed(const CVector& ThisCamsTarget, float TargetOrientation, float SpeedVar, float SpeedVarDesired);
    void Process_SpecialFixedForSyphon(const CVector& ThisCamsTarget, float TargetOrientation, float SpeedVar, float SpeedVarDesired);
    void Process_1stPerson(const CVector& ThisCamsTarget, float TargetOrientation, float SpeedVar, float SpeedVarDesired);
    bool Process_WheelCam(const CVector& ThisCamsTarget, float TargetOrientation, float SpeedVar, float SpeedVarDesired);
    void Process_1rstPersonPedOnPC(const CVector& ThisCamsTarget, float TargetOrientation, float SpeedVar, float SpeedVarDesired);
    // From the DWARF (Camera.h:318-335), like the ones below
    void Process_BehindCar(const CVector& ThisCamsTarget, float TargetOrientation, float SpeedVar, float SpeedVarDesired);
    void Process_Circle(const CVector&, float, float, float);
    void Process_Debug(const CVector&, float, float, float);
    void Process_ModelView(const CVector&, float, float, float);
    bool Process_CushyPillows_Arse();
    void Process_TopDown(const CVector&, float, float, float);
    void Process_TopDownPed(const CVector&, float, float, float);
    void SaveRoutine(uint8**, uint32*);
    void WorkOutCamHeightWeeCar(const CVector&, float);
    CVector WorkOutHeadDisplacement1rstPerson(float);
    bool CheckCollisionAboveVehicle(class CVehicle*, CVector*);
    void ResetFirstPersonUpCastFixer();
    void ClipAlpha();
    void Process_Rocket(const CVector& ThisCamsTarget, float TargetOrientation, float SpeedVar, float SpeedVarDesired, bool bHeatSeeking);
    void Process_AimWeapon(const CVector& ThisCamsTarget, float TargetOrientation, float SpeedVar, float SpeedVarDesired);
    void Process_FollowPedWithMouse(const CVector& ThisCamsTarget, float TargetOrientation, float SpeedVar, float SpeedVarDesired);
    void Process_M16_1stPerson(const CVector& ThisCamsTarget, float TargetOrientation, float SpeedVar, float SpeedVarDesired);
    void ProcessPedsDeadBaby();
    void Finalise_DW_CineyCams(CVector* pSrc, CVector* pDst, float roll, float fov, float nearClip, float degreeShake);
    bool Process_DW_HeliChaseCam(bool bCheckValid);
    bool Process_DW_BirdyCam(bool bCheckValid);
    bool Process_DW_CamManCam(bool bCheckValid);
    bool Process_DW_PlaneSpotterCam(bool bCheckValid);
    bool Process_DW_PlaneCam1(bool bCheckValid);
    bool Process_DW_PlaneCam2(bool bCheckValid);
    bool Process_DW_PlaneCam3(bool bCheckValid);
    void GetCoreDataForDWCineyCamMode(CEntity** pEntity, class CVehicle** pVehicle, CVector* dst, CVector* src, CVector* targetUp, CVector* targetRight, CVector* targetForward,
                                      CVector* targetMotion, float* targetVel, CVector* targetAngMotion, float* targetAngVel, class CColSphere* sph);
    bool IsTimeToExitThisDWCineyCamMode(int32 camId, CVector* pSrc, CVector* pDst, float t, bool bLineOfSightCheck);
    void CacheLastSettingsDWCineyCam();
    void Process_FollowPed_SA(const CVector& ThisCamsTarget, float TargetOrientation, float SpeedVar, float SpeedVarDesired, bool bScriptSetAngles);
    void Process_FollowCar_SA(const CVector& ThisCamsTarget, float TargetOrientation, float SpeedVar, float SpeedVarDesired, bool bScriptSetAngles);
    bool Process_DW_DogFightCam(bool bCheckValid);
    bool Process_DW_FishCam(bool bCheckValid);
};

class CQueuedMode
{
public:
    int16 Mode;
    float Duration;
    int16 MinZoom;
    int16 MaxZoom;
};

// the mouse's horizontal speed's range, from Android's (camera.h:57 and 59 in its DWARF): PC's code loads them from memory.
// MIN_HORIZONTAL_ACCEL is defined from MAX_HORIZ_MOUSE_ACCEL, which cl doesn't fold, so every file that includes this works
// it out when the game starts into its own .bss (the first of each file's "Static initializers", 285 of them, #383)
const float MAX_HORIZ_MOUSE_ACCEL = 0.005f;
const float MIN_HORIZONTAL_ACCEL = MAX_HORIZ_MOUSE_ACCEL / 16.0f;

class CCamera : public CPlaceable
{
    // m_vecFrustumWorldNormals is protected in libGTASA's DWARF, which has no friend records:
    // CEntity::GetIsBoundingBoxOnScreen reads it directly, and Android's Camera.h makes CEntity a friend
    friend class CEntity;

public:
    void CamShake(float Power, float xCoor, float yCoor, float zCoor);
    void ResetCamShakeForce()
    {
        m_fCamShakeForce = 0.0f;
    }
    static float m_fMouseAccelHorzntl;
    static float m_fMouseAccelVertical;
    static float m_f3rdPersonCHairMultX;
    static float m_f3rdPersonCHairMultY; // a static here, where Android's is a member
    static bool m_bUseMouse3rdPerson;
    bool m_bCamDirectlyBehind;           // 0x18
    bool m_bCamDirectlyInFront;          // 0x19
    bool m_bCullZoneChecksOn;            // 0x1a: Init
    uint8 _pad1f[0x21 - 0x1f]; // 0x1b: not declared yet
    bool m_bIdleOn;                    // 0x1d
    bool m_bInATunnelAndABigVehicle;   // 0x1e
    bool m_bIgnoreFadingStuffForMusic; // 0x1f
    bool m_bPlayerIsInGarage;          // 0x20: Init
    bool m_bPlayerWasOnBike;           // 0x21: UpdateTargetEntity
    bool m_bJustCameOutOfGarage;       // 0x22: Init
    bool m_bJustInitalised;            // 0x23
    bool m_bJust_Switched;             // 0x24: Get_Just_Switched_Status (50ae10) reads it
    bool m_bLookingAtPlayer;           // 0x25
    bool m_bLookingAtVector;           // 0x26
    bool m_bMoveCamToAvoidGeom;        // 0x27
    bool m_bObbeCinematicPedCamOn;     // 0x28: CamControl
    bool m_bObbeCinematicCarCamOn;     // 0x29
    bool m_bRestoreByJumpCut;          // 0x2a
    // two bytes on from Android's here: its bools from m_bUseNearClipScript on are two places later
    bool m_bUseNearClipScript;                          // 0x2b
    bool m_bStartInterScript;                           // 0x2c
    bool m_bTargetJustBeenOnTrain;                      // 0x2d: UpdateTargetEntity
    bool m_bTargetJustCameOffTrain;                     // 0x2e: StartTransition
    bool m_bUseSpecialFovTrain;                         // 0x2f
    bool m_bUseTransitionBeta;                          // 0x30
    bool m_bUseScriptZoomValuePed;                      // 0x31
    bool m_bUseScriptZoomValueCar;                      // 0x32
    bool m_bWaitForInterpolToFinish;                    // 0x33: Init
    bool m_bWantsToSwitchWidescreenOff;                 // 0x34
    bool m_WideScreenOn;                                // 0x35
    bool m_bHeadBob;                                    // 0x36
    bool m_bEnable1rstPersonCamCntrlsScript;            // 0x37
    bool m_bAllow1rstPersonWeaponsCamera;               // 0x38
    bool m_bDisableFirstPersonInCar;                    // 0x39
    bool m_bGarageFixedCamPositionSet;                  // 0x3a
    bool m_vecDoingSpecialInterPolation;                // 0x3b: Init
    bool m_bScriptParametersSetForInterPol;             // 0x3c
    bool m_bFading;                                     // 0x3d
    bool m_bMusicFading;                                // 0x3e
    bool m_bFailedCullZoneTestPreviously;               // 0x3f: Init
    bool m_FadeTargetIsSplashScreen;                    // 0x40
    bool WorldViewerBeingUsed;                          // 0x41
    uint8 m_uiTransitionState;                          // 0x42
    uint8 ActiveCam;                                    // 0x43
    uint32 m_uiCamShakeStart;                           // 0x44
    uint32 m_uiFirstPersonCamLastInputTime;             // 0x48: CamControl
    uint32 m_uiTimeLastChange;                          // 0x4c
    uint32 m_uiTimeTransitionStart;                     // 0x50
    uint32 m_uiTransitionDuration;                      // 0x54: StartTransition
    uint32 m_uiTransitionDurationTargetCoors;           // 0x58
    int m_BlurBlue;                                     // 0x5c
    int m_BlurGreen;                                    // 0x60
    int m_BlurRed;                                      // 0x64
    int32 m_BlurType;                                   // 0x68
    int m_iWorkOutSpeedThisNumFrames;                   // 0x6c: Init
    int m_iNumFramesSoFar;                              // 0x70
    int m_motionBlur;                                   // 0x74
    int m_imotionBlurAddAlpha;                          // 0x78
    int m_iCheckCullZoneThisNumFrames;                  // 0x7c: Init
    int m_iZoneCullFrameNumWereAt;                      // 0x80
    int WhoIsInControlOfTheCamera;                      // 0x84
    int32 m_nCarZoom;                                   // 0x88
    float m_fCarZoomBase;                               // 0x8c: Init
    float m_fCarZoomTotal;                              // 0x90
    float m_fCarZoomSmoothed;                           // 0x94
    float m_fCarZoomValueScript;                        // 0x98
    int32 m_nPedZoom;                                   // 0x9c: ImproveNearClip
    float m_fPedZoomBase;                               // 0xa0: Init
    float m_fPedZoomTotal;                              // 0xa4
    float m_fPedZoomSmoothed;                           // 0xa8
    float m_fPedZoomValueScript;                        // 0xac
    float CamFrontXNorm;                                // 0xb0
    float CamFrontYNorm;                                // 0xb4
    float DistanceToWater;                              // 0xb8
    float HeightOfNearestWater;                         // 0xbc
    float FOVDuringInter;                               // 0xc0
    float LODDistMultiplier;                            // 0xc4
    // From the DWARF: an anonymous enum in the original's CCamera (Camera.h line 453), m_vecFrustumNormals' planes
    enum
    {
        FRUSTUM_LEFT,
        FRUSTUM_RIGHT,
        FRUSTUM_BOTTOM,
        FRUSTUM_TOP,
    };
    // From the DWARF: an anonymous enum in the original's CCamera (Camera.h line 455), TakeControl's CamSwitchStyle
    enum
    {
        TRANS_NONE,
        TRANS_INTERPOLATION,
        TRANS_JUMP_CUT,
    };
    float GenerationDistMultiplier;                         // 0xc8
    float m_fAlphaDuringInterPol;                           // 0xcc
    float m_fBetaDuringInterPol;                            // 0xd0
    float m_fBetaWhenInterPol;                              // 0x0d4
    float m_fFOVWhenInterPol;                               // 0x0d8: Process
    float m_fFOVSpeedAtStartInter;                          // 0x0dc: StartTransition
    float m_PedOrientForBehindOrInFront;                    // 0x0e0
    float m_CameraAverageSpeed;                             // 0x0e4: CAERadioTrackManager::CheckForStationRetune, Init
    float m_CameraSpeedSoFar;                               // 0x0e8
    float m_fCamShakeForce;                                 // 0x0ec
    float m_fFovForTrain;                                   // 0x0f0
    float m_fNearClipScript;                                // 0x0f4
    float m_ScreenReductionPercentage;                      // 0x0f8
    float Orientation;                                      // 0x0fc
    float PlayerExhaustion;                                 // 0x100: Init
    float SoundDistUp;                                      // 0x104
    float SoundDistUpAsRead;                                // 0x108: UpdateSoundDistances
    float SoundDistUpAsReadOld;                             // 0x10c
    float m_fAvoidTheGeometryProbsTimer;                    // 0x110: Process_1stPerson
    int16 m_nAvoidTheGeometryProbsDirn;                     // 0x114: AvoidTheGeometry
    float m_fStartingFOVForInterPol;                        // 0x118: StartTransition
    CCam Cams[3];                                           // 0x11c
    class CGarage* pToGarageWeAreIn;                        // 0x7c4
    class CGarage* pToGarageWeAreInForHackAvoidFirstPerson; // 0x7c8
    CQueuedMode m_PlayerMode;                               // 0x7cc: CamControl
    CQueuedMode PlayerWeaponMode;                           // 0x7d8
    CVector m_PreviousCameraPosition;                       // 0x7e4: Init
    CVector m_cvecAimingTargetCoors;                        // 0x7f0
    CVector m_vecFixedModeVector;                           // 0x7fc
    CVector m_vecFixedModeSource;                           // 0x808
    CVector m_vecFixedModeUpOffSet;                         // 0x814
    CVector m_cvecStartingSourceForInterPol;                // 0x820: StartTransition
    CVector m_cvecStartingTargetForInterPol;                // 0x82c
    CVector m_cvecStartingUpForInterPol;                    // 0x838
    CVector m_cvecSourceSpeedAtStartInter;                  // 0x844
    CVector m_cvecTargetSpeedAtStartInter;                  // 0x850
    CVector m_cvecUpSpeedAtStartInter;                      // 0x85c
    CVector m_vecSourceWhenInterPol;                        // 0x868: Process
    CVector m_vecTargetWhenInterPol;                        // 0x874
    CVector m_vecUpWhenInterPol;                            // 0x880
    CVector m_vecClearGeometryVec;                          // 0x88c: AvoidTheGeometry
    CVector m_vecGameCamPos;                                // 0x898
    CVector SourceDuringInter;                              // 0x8a4
    CVector TargetDuringInter;                              // 0x8b0
    CVector UpDuringInter;                                  // 0x8bc
    rw::Camera* m_pRwCamera;                                  // 0x8e4
    CEntity* pTargetEntity;                                 // 0x8e8
    bool m_bMirrorActive;                                   // 0x8f0
    bool m_bResetOldMatrix;                                 // 0x8f1
    CMatrix m_cameraMatrix;                                 // 0x8f4
protected:
    CMatrix m_cameraMatrixOld;                  // 0x93c
    CMatrix m_viewMatrix;                       // 0x984
    CMatrix m_matInverse;                       // 0x9cc
    CMatrix m_matMirrorInverse;                 // 0xa14
    CMatrix m_matMirror;                        // 0xa5c: SetCameraUpForMirror
    CVector m_vecFrustumNormals[4];             // 0xaa4
    CVector m_vecFrustumWorldNormals[4];        // 0xad4
    CVector m_vecFrustumWorldNormals_Mirror[4]; // 0xb04
    float m_fFrustumPlaneOffsets[4];            // 0xb34
    float m_fFrustumPlaneOffsets_Mirror[4];     // 0xb44
    float m_fFloatingFade;                      // 0xb54
    float m_fFloatingFadeMusic;                 // 0xb58
    float m_fTimeToFadeOut;                     // 0xb5c
    float m_fTimeToFadeMusic;                   // 0xb60
    float m_fTimeToWaitToFadeMusic;             // 0xb64
    float m_fFractionInterToStopMoving;         // 0xb68: Init
    float m_fFractionInterToStopCatchUp;        // 0xb6c
    float m_fFractionInterToStopMovingTarget;   // 0xb70: StartTransition
    float m_fFractionInterToStopCatchUpTarget;  // 0xb74
    float m_fGaitSwayBuffer;                    // 0xb78: Process_1rstPersonPedOnPC
    float m_fScriptPercentageInterToStopMoving; // 0xb7c
    float m_fScriptPercentageInterToCatchUp;    // 0xb80
    uint32 m_fScriptTimeForInterPolation;       // 0xb84
    int16 m_iFadingDirection;                   // 0xb88
    int m_iModeObbeCamIsInForCar;               // 0xb8c
    int16 m_iModeToGoTo;                        // 0xb90
    int16 m_iMusicFadingDirection;              // 0xb92
    int16 m_iTypeOfSwitch;                      // 0xb94
public:
    int32 m_numExtrasEntitysToIgnore;     // 0xb98
    CEntity* m_pExtrasEntitysToIgnore[2]; // 0xb9c
    float m_duckZMod;                     // 0xba4
    float m_duckZMod_Aim;                 // 0xba8
    float m_vectorTrackStartTime;         // 0xbac
    float m_vectorTrackEndTime;           // 0xbb0
    CVector m_vectorTrackFrom;            // 0xbb4
    CVector m_vectorTrackTo;              // 0xbc0
    bool m_bVectorTrackSmoothEnds;        // 0xbcc
    CVector m_VectorTrackScript;          // 0xbd0
    bool m_bVectorTrackScript;            // 0xbdc
    float m_DegreeHandShake;              // 0xbe0
    float m_shakeStartTime;               // 0xbe4
    float m_shakeEndTime;                 // 0xbe8
    int32 m_CurShakeCam;                  // 0xbec
    float m_FOVLerpStartTime;             // 0xbf0
    float m_FOVLerpEndTime;               // 0xbf4
    float m_FOVLerpStart;                 // 0xbf8
    float m_FOVLerpEnd;                   // 0xbfc
    bool m_bFOVLerpSmoothEnds;            // 0xc00
    bool m_bFOVScript;                    // 0xc01
    float m_MyFOV;                        // 0xc04
    float m_vectorMoveStartTime;          // 0xc08
    float m_vectorMoveEndTime;            // 0xc0c
    CVector m_vectorMoveFrom;             // 0xc10
    CVector m_vectorMoveTo;               // 0xc1c
    bool m_bVectorMoveSmoothEnds;         // 0xc28
    CVector m_VectorMoveScript;           // 0xc2c
    bool m_bVectorMoveScript;             // 0xc38
    bool m_bPersistFOV;                   // 0xc39
    bool m_bPersistCamPos;                // 0xc3a
    bool m_bPersistCamLookAt;             // 0xc3b
    bool m_bForceCinemaCam;               // 0xc3c
    bool GetLookingLRBFirstPerson();
    bool GetLookingForwardFirstPerson();
    operator rw::Camera*()
    {
        return m_pRwCamera;
    }
    // Android declares it with no body; its inline body is below the class (#3962)
    const CMatrix& GetViewMatrix() const;
    void UpdateViewMatrix()
    {
        m_viewMatrix.Update();
    }
    CVector* GetGameCamPosition();
    void CalculateDerivedValues(bool bMirror, bool bUpdateOrientation);
    void Init();
    void Process();
    void CamControl();
    void ProcessFade();
    void SetRwCamera(rw::Camera* pRwCamera);
    bool Get_Just_Switched_Status();
    int GetLookDirection();
    void SetFadeColour(uint8 RedFade, uint8 GreenFade, uint8 BlueFade);
    void Fade(float FadeOutTime, int16 OutOrIn);
    void Restore();
    void RestoreWithJumpCut();
    bool GetFading();
    void SetCamPositionForFixedMode(const CVector& CamPosToGoTo, const CVector& UpOffsets);
    void DrawBordersForWideScreen();
    void ProcessMusicFade();
    void RenderMotionBlur();
    void SetMotionBlurAlpha(int blur);
    void InitialiseScriptableComponents();
    void ResetDuckingSystem(CPed* pPed);
    void PersistLookAt(bool bSet)
    {
        m_bPersistCamLookAt = bSet;
    }
    void PersistPosition(bool bSet)
    {
        m_bPersistCamPos = bSet;
    }
    float GetAverageCameraSpeed()
    {
        return m_CameraAverageSpeed;
    }
    void ProcessWideScreenOn();
    void ProcessVectorTrackLinear();
    void ProcessVectorTrackLinear(float t);
    void ProcessVectorMoveLinear();
    void ProcessVectorMoveLinear(float t);
    void ProcessFOVLerp();
    void ProcessFOVLerp(float t);
    void ProcessScriptedCommands();
    float Find3rdPersonQuickAimPitch();
    bool ConsiderPedAsDucking(CPed* pPed);
    void SetMotionBlur(int Red, int Green, int Blue, int blur, int Type);
    bool Using1stPersonWeaponMode();
    void SetCameraDirectlyBehindForFollowPed_CamOnAString();
    int GetFadingDirection();
    void StartTransition(int16 Mode);
    void StartTransitionWhenNotFinishedInter(int16 Mode);
    void UpdateAimingCoors(const CVector& NewAimingCoors);
    void TakeControl(CEntity* NewTarget, int16 CamMode, int16 CamSwitchStyle, int WhoIsTakingControl);
    void TakeControlNoEntity(const CVector& TargetCoors, int16 CamSwitchStyle, int WhoIsTakingControl);
    // Android's accessors, declared there with no body: PC's are inline, as the copies carctrl.cpp emits for
    // IsSphereVisible show (420be0-420c30; Entity.cpp's 532860-532890 are the frustum getters below)
    const CMatrix& GetInverseMatrix() const
    {
        return m_matInverse;
    }
    const CMatrix& GetMirrorInverseMatrix() const
    {
        return m_matMirrorInverse;
    }
    const CVector& GetLeftFrustumNormal() const
    {
        return m_vecFrustumNormals[FRUSTUM_LEFT];
    }
    const CVector& GetRightFrustumNormal() const
    {
        return m_vecFrustumNormals[FRUSTUM_RIGHT];
    }
    const CVector& GetBottomFrustumNormal() const
    {
        return m_vecFrustumNormals[FRUSTUM_BOTTOM];
    }
    const CVector& GetTopFrustumNormal() const
    {
        return m_vecFrustumNormals[FRUSTUM_TOP];
    }
    // Android declares these with no body, and libGTASA has none; PC's out-of-line copies are Entity.cpp's (532860 to
    // 532890)
    const CVector* GetFrustumWorldNormals() const
    {
        return m_vecFrustumWorldNormals;
    }
    const CVector* GetFrustumWorldNormals_Mirror() const
    {
        return m_vecFrustumWorldNormals_Mirror;
    }
    const float* GetFrustumPlaneOffsets() const
    {
        return m_fFrustumPlaneOffsets;
    }
    const float* GetFrustumPlaneOffsets_Mirror() const
    {
        return m_fFrustumPlaneOffsets_Mirror;
    }
    bool IsSphereVisible(const CVector& posn, float radius, const CMatrix* pMat)
    {
        CVector vecCentre(posn.x, posn.y, posn.z);
        rw::V3d::transformPoints(&vecCentre, &vecCentre, 1, (const rw::Matrix*)pMat);
        if (vecCentre.y + radius < CDraw::GetNearClipZ())
            return false;
        if (vecCentre.y - radius > CDraw::GetFarClipZ())
            return false;
        if (vecCentre.x * GetLeftFrustumNormal().x + vecCentre.y * GetLeftFrustumNormal().y > radius)
            return false;
        if (vecCentre.x * GetRightFrustumNormal().x + vecCentre.y * GetRightFrustumNormal().y > radius)
            return false;
        if (vecCentre.y * GetBottomFrustumNormal().y + vecCentre.z * GetBottomFrustumNormal().z > radius)
            return false;
        if (vecCentre.y * GetTopFrustumNormal().y + vecCentre.z * GetTopFrustumNormal().z > radius)
            return false;
        return true;
    }
    // PC has no sphere map test
    bool IsSphereVisible(const CVector& posn, float radius)
    {
        if (IsSphereVisible(posn, radius, &GetInverseMatrix()))
            return true;
        if (m_bMirrorActive)
            return IsSphereVisible(posn, radius, &GetMirrorInverseMatrix());
        return false;
    }
    // specialfx.cpp's copy (720f00) tests the result again, so it goes through ?:
    bool IsSphereVisible2d(const CVector& posn, float radius)
    {
        return IsSphereVisible(posn, radius, &m_matInverse) ? true : false;
    }
    void SetCameraUpForMirror();
    void DealWithMirrorBeforeConstructRenderList(bool bMirrorActive, CVector MirrorNormal, float MirrorV, CMatrix* pMatrix);
    void RestoreCameraAfterMirror();
    CMatrix& GetMatrix()
    {
        return m_cameraMatrix;
    }
    float GetGaitSway()
    {
        return m_fGaitSwayBuffer;
    }
    int GetScreenFadeStatus();
    int GetBlurType()
    {
        return m_BlurType;
    }
    float CalculateGroundHeight(uint32 nBoundBoxPos);
    void SetNewPlayerWeaponMode(int16 Mode, int16 MinZoom, int16 MaxZoom);
    bool Find3rdPersonCamTargetVector(float fRange, CVector vecGunMuzzle, CVector& vecSource, CVector& vecTarget);
    void ClearPlayerWeaponMode();
    // From the DWARF: an anonymous enum in the original's CCamera (Camera.h line 457), Fade's OutOrIn
    enum
    {
        FADE_OUT,
        FADE_IN,
    };
    void SetNearClipScript(float NearClipValue);
    void SetWideScreenOn();
    void SetWideScreenOff();
    bool ConeCastCollisionResolve(CVector* pPos, CVector* pLookAt, CVector* pDest, float rad, float minDist, float* pDist);
    bool CameraColDetAndReact(CVector* pSource, CVector* pVecTargetCoords);
    void AvoidTheGeometry(const CVector& TheCamPos, const CVector& TheTargetPos, CVector& ResultantCameraPos, float fFOV);
    float GetRoughDistanceToGround();
    bool IsExtraEntityToIgnore(CEntity* pEntity);
    void CopyCameraMatrixToRWCam(bool bMirrorCam);
    void CameraGenericModeSpecialCases(CPed* pPed);
    void CameraVehicleModeSpecialCases(class CVehicle* pVehicle);
    void CameraPedAimModeSpecialCases(CPed* pPed);
    void CameraPedModeSpecialCases(CPed* pPed);
    static void SetCamCollisionVarDataSet(int32 id);
    static void SetColVarsAimWeapon(int32 nAimType);
    static void SetColVarsPed(int32 nType, int32 nPedZoom);
    static void SetColVarsVehicle(int32 nType, int32 nCarZoom);
    void HandleCameraMotionForDucking(CPed* pPed, CVector* pSource, CVector* pTarget, bool bIsLookingBehind);
    void HandleCameraMotionForDuckingDuringAim(CPed* pPed, CVector* pSource, CVector* pTarget, bool bIsLookingBehind);
    void VectorTrackLinear(CVector* pTo, CVector* pFrom, float time, bool bSetSmoothEnds);
    void ProcessShake();
    void ProcessShake(float time);
    void VectorMoveLinear(CVector* pTo, CVector* pFrom, float time, bool bSetSmoothEnds);
    void DontProcessObbeCinemaCamera();
    void GetScreenRect(class CRect& rect);
    bool GetArrPosForVehicleType(int eTypeOfVehicle, int& ArrPosResult);
    // InitCameraVehicleTweaks' and ApplyVehicleCameraTweaks' settings: one per model, 0x10 bytes. The class and its
    // data are here, ahead of InitCameraVehicleTweaks, where libGTASA's DWARF declares them (Camera.h:1034-1052, after
    // GetGaitSway :758 and GetBlurType :764), so Camera.obj's copy of the destructor comes after theirs (509800)
    class CVehicleCamTweak
    {
    public:
        int32 m_ModelId;
        float m_LenMod;
        float m_TargetZMod;
        float m_PitchMod;
        CVehicleCamTweak()
        {
            Reset();
        }
        ~CVehicleCamTweak() {}
        void Reset()
        {
            m_ModelId = -1;
            m_LenMod = 1.0f;
            m_TargetZMod = 1.0f;
            m_PitchMod = 0.0f;
        }
        void Set(int32 mid, float len, float targetZMod, float pitchMod)
        {
            m_ModelId = mid;
            m_LenMod = len;
            m_TargetZMod = targetZMod;
            m_PitchMod = pitchMod;
        }
    };
    CCamera::CVehicleCamTweak m_VehicleTweaks[5]; // 0xc40
    bool m_bInitedVehicleCamTweaks;               // 0xc90
    float m_VehicleTweakLenMod;                   // 0xc94
    float m_VehicleTweakTargetZMod;               // 0xc98
    float m_VehicleTweakPitchMod;                 // 0xc9c
    int32 m_VehicleTweakLastModelId;              // 0xca0
    void InitCameraVehicleTweaks();
    void ApplyVehicleCameraTweaks(class CVehicle* pVehicle);
    void StoreValuesDuringInterPol(CVector& TheSource, CVector& TheTarget, CVector& TheUp, float& TheFOV);
    void CalculateFrustumPlanes(bool bMirrored);
    bool TryToStartNewCamMode(int32 MovieCamMode);
    bool IsItTimeForNewcam(int32 MovieCamMode, int32 TimeWhenStarted);
    void ProcessObbeCinemaCameraCar();
    void ProcessObbeCinemaCameraTrain();
    void ProcessObbeCinemaCameraHeli();
    void ProcessObbeCinemaCameraPlane();
    void ProcessObbeCinemaCameraBoat();
    void UpdateTargetEntity();
    void ImproveNearClip(class CVehicle* pVehicle, CPed* pPed, CVector* pSource, CVector* pTarget);
    void CalculateMirroredMatrix(CVector MirrorNormal, float MirrorV, CMatrix* pMat, CMatrix* pResult);
    CCamera();
    ~CCamera();
    // From the DWARF (Camera.h:744-1071): declared in the original, with no PC function known to be them. Not
    // SetToSphereMap, as PC's CCamera has no m_sphereMapRadius
    const CMatrix& GetMatrix() const;
    bool GetCamDirectlyBehind();
    bool CanWeBeInIdleMode();
    void SetGaitSway(float);
    int GetMotionBlur();
    bool GetIsSurfaceTypeSteepHill(int);
    float FindCamOrientation();
    // in the class, where libGTASA's DWARF declares it (Camera.h:782); fxEmitter.cpp emits PC's copy (4a13a0)
    const CMatrix& GetOldMatrix() const
    {
        return m_cameraMatrixOld;
    }
    const CVector* GetFrustumNormals() const;
    bool GetBetaAngleAmendmentForClearView(const CVector&, float, float, const float, float*, float, bool, bool, bool, bool, bool);
    float GetCutsceneBarHeight();
    bool IsTargetingActive();
    bool IsTargetingActive(class CPlayerPed* pPlayerPed);
    void UpdateSoundDistances();
    void Process_Train_Camera_Control();
    void LoadTrainCamNodes(const char*);
    void NoTrainNodeFoundDefaults();
    CVector FindCamFrontVector();
    bool IsSphereVisible2d(const CVector&, float, const CMatrix*);
    int32 GetFadeTimeLeftMS();
    bool RayCastForNastyCollisionRightAboveCar(CVector*, CVector*);
    bool IsCamShakeScriptRunning();
    bool IsFOVScriptRunning();
    // the FOV lock-on's, here as in libGTASA's DWARF (Camera.h:1061-1067)
    void CameraRunFOVLockOnLerp(CVector*);
    void CameraSetupFOVLockOn(CVector*, CVector*, float, float, bool);
    void ProcessFOVLockOnCam(CVector*, float, float, bool);
};

// libGTASA inlines every read, and PC's out-of-line copy 70cdd0 lands among Sprite.cpp's functions. Defined here,
// after the class, it costs every unit reading Camera.h 3 symbols (in the class, 2: gangwars' 443de0 and Stats'
// 55a780 then differ; #3962)
inline const CMatrix& CCamera::GetViewMatrix() const
{
    return m_viewMatrix;
}

// gCurCamColVars, the camera collision settings in use: the DWARF's anonymous enum (camera.h:1146); the first ten
// are the player's on foot
enum
{
    CAM_COL_VARS_PLAYER_AIM_WEAP_ONFOOT,
    CAM_COL_VARS_PLAYER_AIM_WEAP_ONBIKE,
    CAM_COL_VARS_PLAYER_AIM_WEAP_INCAR,
    CAM_COL_VARS_PLAYER_AIM_WEAP_MELEE,
    CAM_COL_VARS_PLAYER_OUTSIDE_NEAR_RANGE,
    CAM_COL_VARS_PLAYER_OUTSIDE_MED_RANGE,
    CAM_COL_VARS_PLAYER_OUTSIDE_FAR_RANGE,
    CAM_COL_VARS_PLAYER_INSIDE_NEAR_RANGE,
    CAM_COL_VARS_PLAYER_INSIDE_MED_RANGE,
    CAM_COL_VARS_PLAYER_INSIDE_FAR_RANGE,
    CAM_COL_VARS_FOLLOW_CAR_NEAR_RANGE,
    CAM_COL_VARS_FOLLOW_CAR_MED_RANGE,
    CAM_COL_VARS_FOLLOW_CAR_FAR_RANGE,
    CAM_COL_VARS_FOLLOW_BIKE_NEAR_RANGE,
    CAM_COL_VARS_FOLLOW_BIKE_MED_RANGE,
    CAM_COL_VARS_FOLLOW_BIKE_FAR_RANGE,
    CAM_COL_VARS_FOLLOW_HELI_NEAR_RANGE,
    CAM_COL_VARS_FOLLOW_HELI_MED_RANGE,
    CAM_COL_VARS_FOLLOW_HELI_FAR_RANGE,
    CAM_COL_VARS_FOLLOW_PLANE_NEAR_RANGE,
    CAM_COL_VARS_FOLLOW_PLANE_MED_RANGE,
    CAM_COL_VARS_FOLLOW_PLANE_FAR_RANGE,
    CAM_COL_VARS_FOLLOW_RCCAR_NEAR_RANGE,
    CAM_COL_VARS_FOLLOW_RCCAR_MED_RANGE,
    CAM_COL_VARS_FOLLOW_RCCAR_FAR_RANGE,
    CAM_COL_VARS_FOLLOW_RCHELI_NEAR_RANGE,
    CAM_COL_VARS_FOLLOW_RCHELI_MED_RANGE,
    CAM_COL_VARS_FOLLOW_RCHELI_FAR_RANGE,
    CAM_COL_VARS_MAX,
};

// From the DWARF (camera.h:1181): gCamColVars' entries
struct SCamColVars
{
    float camRad;
    float maxCamRad;
    float camMinDist;
    float distToModClipping;
    float clippingDistance;
    float speedZoomOut;
};

// From the DWARF (camera.h:1217): the DW cinema cameras' hand-held shake (gHandShaker); 0x94 bytes
class CHandShaker
{
public:
    CVector ang;            // 0x00
    CVector lim;            // 0x0c
    CVector motion;         // 0x18
    CVector vel;            // 0x24
    CVector slow;           // 0x30
    CMatrix resultMat;      // 0x3c
    float scaleReactionMin; // 0x84
    float scaleReactionMax; // 0x88
    int32 twitchFreq;       // 0x8c
    float twitchVel;        // 0x90
    CHandShaker()
    {
        SetDefaults();
    }
    ~CHandShaker() {}
    void Reset();
    void SetDefaults();
    void Process(float degree);
};

extern CCamera TheCamera;

void CamShakeNoPos(CCamera* pCam, float Power);

// defined in Camera.cpp
extern "C" float gPedCylinderWidth;

// defined in Camera.cpp
float GetNearestDistanceOfPedSphereToCameraNearClip(CPed* pPed);

// defined in Camera.cpp
extern "C" float gLastRadiusUsedInCollisionPreventionOfCamera;

// Camera.cpp's globals that other units read or set
extern bool gbFirstPersonRunThisFrame;
extern uint8 gCurCamColVars;
extern float gCurDistForCam;
