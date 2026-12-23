#pragma once

struct GlobalSceneTag
{
    rw::World* world;
    rw::Camera* camera;
};

typedef struct GlobalSceneTag GlobalScene;

// defined in app/Skeleton.cpp
extern GlobalScene Scene;
