// Partial: declarations are added as decompiled units need them.
#pragma once

struct rw::World;
struct rw::Camera;

struct GlobalSceneTag
{
    rw::World* world;
    rw::Camera* camera;
};

typedef struct GlobalSceneTag GlobalScene;

// defined in skeleton/skeleton.cpp
extern GlobalScene Scene;
