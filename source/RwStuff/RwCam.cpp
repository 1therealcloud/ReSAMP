#include "../FrontEnd/Frontend.h"
#include "../Renderer/Draw.h"
#include "../skeleton/skeleton.h"


void CameraSize(rw::Camera* camera, rw::Rect* rect, float viewWindow, float aspectRatio)
{
    if (camera)
    {
        rw::Rect origSize;
        rw::V2d vw;
        rw::VideoMode videoMode;
        rw::Rect r;

        rw::Engine::getVideoModeInfo(&videoMode, rw::Engine::getCurrentVideoMode());

        origSize.w = camera->frameBuffer->width;
        origSize.h = camera->frameBuffer->height;

        if (!rect)
        {
            // deviation: off windows fullscreen has no mode change (x11, wayland), the camera keeps the window's size
#if defined(_WIN32)
            if (videoMode.flags & rw::VIDEOMODEEXCLUSIVE)
            {
                r.w = videoMode.width;
                r.h = videoMode.height;
            }
            else
#endif
            {
                r.w = origSize.w;
                r.h = origSize.h;
            }

            r.x = r.y = 0;
            rect = &r;
        }

        if (origSize.w != rect->w || origSize.h != rect->h)
        {
            rw::Raster* raster;
            rw::Raster* zRaster;

            raster = camera->frameBuffer;
            zRaster = camera->zBuffer;

            raster->width = zRaster->width = rect->w;
            raster->height = zRaster->height = rect->h;
        }

        // deviation: a fixed widescreen setting applies in a window too, where the original took the window's shape
        if ((videoMode.flags & rw::VIDEOMODEEXCLUSIVE) || FrontEndMenuManager.m_PrefsUseWideScreen != ASPECT_RATIO_DEFAULT)
        {
            vw.x = viewWindow;
            vw.y = viewWindow / aspectRatio;
        }
        else if (rect->w > rect->h)
        {
            vw.x = viewWindow;
            vw.y = viewWindow * rect->h / rect->w;
        }
        else
        {
            vw.x = viewWindow * rect->w / rect->h;
            vw.y = viewWindow;
        }

        camera->setViewWindow(&vw);

        RsGlobal.screenWidth = rect->w;
        RsGlobal.screenHeight = rect->h;
    }
}

void CameraDestroy(rw::Camera* camera)
{
    rw::Raster *raster, *tmpRaster;
    rw::Frame* frame;

    if (camera)
    {
        frame = camera->getFrame();
        if (frame)
        {
            camera->setFrame(NULL);
            frame->destroy();
        }

        raster = camera->frameBuffer;
        if (raster)
        {
            tmpRaster = raster->parent;

            raster->destroy();

            if (tmpRaster && tmpRaster != raster)
            {
                tmpRaster->destroy();
            }
        }

        raster = camera->zBuffer;
        if (raster)
        {
            tmpRaster = raster->parent;

            raster->destroy();

            if (tmpRaster && tmpRaster != raster)
            {
                tmpRaster->destroy();
            }
        }

        camera->destroy();
    }
}
