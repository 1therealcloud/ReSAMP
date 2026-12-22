#include "inifile.h"

#include "Debug.h"
#include "FileMgr.h"

#include <stdio.h>

float CIniFile::PedNumberMultiplier = 1.0f;

void CIniFile::LoadIniFile()
{
    s_native fid;

    CFileMgr::SetDir("");
    fid = CFileMgr::OpenFile("gta3.ini", "r", true);

    if (fid)
    {
        CFileMgr::ReadLine(fid, gString, 200);
        sscanf(gString, "%f", &PedNumberMultiplier);

        if (0.5f > PedNumberMultiplier)
            PedNumberMultiplier = 0.5f;
        if (3.0f < PedNumberMultiplier)
            PedNumberMultiplier = 3.0f;

        CFileMgr::CloseFile(fid);
    }
}
