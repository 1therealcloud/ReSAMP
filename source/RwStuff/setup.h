#pragma once

struct GlobalSceneTag
{
    rw::World* world;
    rw::Camera* camera;
};

typedef struct GlobalSceneTag GlobalScene;

// defined in app/skeleton.cpp
extern GlobalScene Scene;
