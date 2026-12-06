#pragma once

#include "../Core/dma.h"
#include "Vehicle.h"
#include "door.h"

class CPed;
class CPtrList;
class CTrain;
class CTrainNode;
class CVector;

class CTrainNode
{
    int16 CoorX;
    int16 CoorY;
    int16 CoorZ;
    uint16 LengthFromStart;          // 0x6
    uint8 lighting;                  // 0x8
    bool bLightingHasBeenCalculated; // 0x9

public:
    CTrainNode()
    {
        bLightingHasBeenCalculated = false;
    }
    // No casts in the setters: libGTASA's train.h:44-46 (:57/:63/:65/:70) and :51 (:103/:105/:112) put the member, `=`,
    // the operand and the `*` where `CoorX = Coor * 8.0f;` has them, at one offset per line
    void SetCoorsX(float Coor)
    {
        CoorX = Coor * 8.0f;
    }
    void SetCoorsY(float Coor)
    {
        CoorY = Coor * 8.0f;
    }
    void SetCoorsZ(float Coor)
    {
        CoorZ = Coor * 8.0f;
    }
    float GetCoorsX()
    {
        return (CoorX / 8.0f);
    }
    float GetCoorsY()
    {
        return (CoorY / 8.0f);
    }
    float GetCoorsZ()
    {
        return (CoorZ / 8.0f);
    }
    CVector GetCoors()
    {
        return CVector(GetCoorsX(), GetCoorsY(), GetCoorsZ());
    }
    void SetLengthFromStart(float Length)
    {
        LengthFromStart = Length * 3.0f;
    }
    float GetLengthFromStart()
    {
        return (LengthFromStart / 3.0f);
    }
    uint8 GetLightingFromCollision();
};

// The track files InitTrains reads, one per track
enum
{
    TTYPE_MAIN,
    TTYPE_SF,
    TTYPE_DOCKS,
    TTYPE_PARRALLEL_STRETCH,
    TTYPE_NUMBEROFTHEM,
};

// the main track's stations (aStationCoors), the train configurations (TrainConfigs) and the carriages one can have, and the buffer a track file is read into. Real names unknown: Android has the literals
#define NUM_TRAIN_STATIONS 6
#define NUM_TRAIN_CONFIGS 16
#define MAX_TRAIN_CARRIAGES 16
#define TRAIN_TRACK_FILE_BUFFER_SIZE 46384
// a stop at a station (in ms): the doors stay open TRAIN_STATION_STOP_TIME (TRAIN_PASSENGER_STATION_STOP_TIME with
// passenger carriages), then close until TRAIN_DOORS_CLOSED_TIME after that, and the train moves off at
// TRAIN_STATION_LEAVE_TIME. It slows down within TRAIN_STATION_SLOW_DOWN_DIST of the next station's stopping place
// (TRAIN_STATION_STOP_OFFSET past its node) and stops within TRAIN_AT_STATION_DIST of it. Real names unknown: Android
// has the literals
#define TRAIN_PASSENGER_STATION_STOP_TIME 20000
#define TRAIN_STATION_STOP_TIME 10000
#define TRAIN_DOORS_CLOSED_TIME 8000
#define TRAIN_STATION_LEAVE_TIME 12000
#define TRAIN_STATION_STOP_OFFSET 40.0f
#define TRAIN_STATION_SLOW_DOWN_DIST 500.0f
#define TRAIN_AT_STATION_DIST 5.0f

// 0x6ac bytes
class CTrain : public CVehicle
{
public:
    // DoorState
    enum
    {
        DOORS_CLOSED,
        DOORS_OPENING,
        DOORS_OPEN,
        DOORS_CLOSING,
    };
    // m_PassengersMode, the steps of a stop at a station
    enum
    {
        EReadyToDisembark,
        EDisembarking,
        EReadyToBoard,
        EBoarding,
        EFinishedBoarding,
    };
    uint16 CurrentNode;     // 0x5a0
    float LinearSpeed;      // 0x5a4
    float PositionOnTrack;  // 0x5a8
    float OffsetFromLeader; // 0x5ac
    float Gas;              // 0x5b0
    float Brake;            // 0x5b4
    struct CTrainFlags
    {
        uint8 bDoorsReady : 1;
        uint8 bAtStation : 1;
        uint8 bPassengersCanBoard : 1;
        uint8 bEngine : 1;
        uint8 bCaboose : 1;
        uint8 bMissionTrain : 1;
        uint8 bDirection : 1;
        uint8 bStopForStations : 1;
        uint8 bDerailed : 1;
        uint8 bIsForcedToSlowDown : 1;
        uint8 bHasPassengerCarriages : 1;
    };
    CTrainFlags m_nTrainFlags;        // 0x5b8
    uint32 m_StopAtStationTimer;      // 0x5bc
    uint8 TrainType;                  // 0x5c0
    uint32 m_nDoorTimer;              // 0x5c4
    int16 DoorState;                  // 0x5c8
    uint8 m_PassengersMode;           // 0x5ca
    uint8 m_NumPassengersOnTrain : 4; // 0x5cb
    uint8 m_NumPassengersToBoard : 4;
    CPed* m_pRandomPedForTrain; // 0x5cc
    CTrain* pLinkedToForward;   // 0x5d0
    CTrain* pLinkedToBackward;  // 0x5d4
    CDoor Door[MAX_DOORS];      // 0x5d8
    rw::Frame* m_aTrainNodes[17]; // 0x668

    static CVector aStationCoors[NUM_TRAIN_STATIONS];

    void AddPassenger(CPed* pPed);
    void RemovePassenger(CPed* pPed);
    void RemoveRandomPassenger();
    void AddNearbyPedAsRandomPassenger();
    CTrain(int, uint8);
    // the virtuals are in the order of _ZTV6CTrain: cl puts each overload pair the other way round
    virtual ~CTrain();
    virtual void SetModelIndex(uint32 index);
    virtual void ProcessControl();
    virtual void Teleport(CVector NewCoors, bool bClearOrientation);
    virtual void PreRender();
    virtual void Render();
    virtual void OpenDoor(CPed* pPed, int32 index, eDoors DoorID, float timeRatio, bool bPlaySoundSample);
    virtual float GetDooorAngleOpenRatio(const eDoors DoorId) const;
    virtual float GetDooorAngleOpenRatio(uint32 iDoorIndex) const;
    virtual bool IsRoomForPedToLeaveCar(uint32 nDoor, CVector* pvecCarJackOffset);
    static void ReadAndInterpretTrackFile(char* pFileName, CTrainNode** ppTrackNodes, int32* pNumTrackNodes, float* pTotalLengthOfTrack, int32 TrackType);
    static void InitTrains();
    static void Shutdown();
    static void UpdateTrains();
    static void CreateMissionTrain(CVector StartCoors, bool bDirection, uint32 TrainConfig, CTrain** ppEngine, CTrain** ppLastCarriage, int32 Node, int32 TrackType,
                                   bool bIsMissionTrain);
    static void RemoveOneMissionTrain(CTrain* pEngine);
    static CTrain* FindEngine(CTrain* pEngine);
    static int32 FindClosestTrackNode(CVector Coors, int32* pTrackType);
    static CTrain* FindNearestTrain(CVector Coors, bool bOnlyEngine);
    static void SetNewTrainPosition(CTrain* pEngine, CVector NewCoors);
    static void FindNextStationPositionInDirection(bool bDir, float PosOnTrack, float* pResultPosOnTrack, int32* pStation);
    // not declared: libGTASA's GetNearestDoor (its train.h:171), which PC has nothing of (#2746, mvt)
    bool FindMaximumSpeedToStopAtStations(float* pMaxSpeed);
    int32 FindNumCarriagesPulled();
    void FindPositionOnTrackFromCoors();
    bool FindSideStationIsOn();
};

void MarkSurroundingEntitiesForCollisionWithTrain(CVector CenterPoint, float Size, CEntity* pException, bool bOnlyVehicles);
