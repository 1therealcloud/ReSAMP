// the launcher's 7z unpacker, a library of its own: the game's would bring the whole game into the launcher's process
#include <7z.h>
#include <7zAlloc.h>
#include <7zCrc.h>
#include <7zFile.h>
#include <jni.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define MAX_NAME 256

static const ISzAlloc s_alloc = {SzAlloc, SzFree};
static const ISzAlloc s_allocTemp = {SzAllocTemp, SzFreeTemp};

// the archive's file of an ascii name, -1 if it isn't there
static int FindFile(const CSzArEx* db, const char* name)
{
    for (UInt32 i = 0; i < db->NumFiles; i++)
    {
        UInt16 wide[MAX_NAME];
        if (SzArEx_IsDir(db, i) || SzArEx_GetFileNameUtf16(db, i, NULL) > MAX_NAME)
            continue;
        SzArEx_GetFileNameUtf16(db, i, wide);
        size_t at = 0;
        while (wide[at] && wide[at] == (unsigned char)name[at])
            at++;
        if (!wide[at] && !name[at])
            return (int)i;
    }
    return -1;
}

static int WriteAll(const char* path, const Byte* data, size_t size)
{
    FILE* file = fopen(path, "wb");
    if (!file)
        return 0;
    size_t written = fwrite(data, 1, size, file);
    return fclose(file) == 0 && written == size;
}

// Unpacker.unpack: the named files of the archive into the paths, whose folders are there. false if any didn't get there
JNIEXPORT jboolean JNICALL Java_com_resamp_game_Unpacker_unpack(JNIEnv* env, jclass class, jstring archive, jobjectArray names, jobjectArray paths)
{
    (void)class;
    CFileInStream file;
    CLookToRead2 look;
    CSzArEx db;
    enum { BUFFER_SIZE = 1 << 18 };

    const char* path = (*env)->GetStringUTFChars(env, archive, NULL);
    WRes opened = InFile_Open(&file.file, path);
    (*env)->ReleaseStringUTFChars(env, archive, path);
    if (opened != 0)
        return JNI_FALSE;
    FileInStream_CreateVTable(&file);
    LookToRead2_CreateVTable(&look, False);
    look.realStream = &file.vt;
    look.buf = malloc(BUFFER_SIZE);
    look.bufSize = BUFFER_SIZE;
    LookToRead2_INIT(&look)

    CrcGenerateTable();
    SzArEx_Init(&db);
    SRes result = look.buf ? SzArEx_Open(&db, &look.vt, &s_alloc, &s_allocTemp) : SZ_ERROR_MEM;

    // the block the last file was in, unpacked whole: the next one is mostly in it too
    UInt32 block = 0xFFFFFFFF;
    Byte* data = NULL;
    size_t dataSize = 0;
    jsize count = (*env)->GetArrayLength(env, names);
    for (jsize i = 0; i < count && result == SZ_OK; i++)
    {
        jstring nameString = (*env)->GetObjectArrayElement(env, names, i);
        jstring pathString = (*env)->GetObjectArrayElement(env, paths, i);
        const char* name = (*env)->GetStringUTFChars(env, nameString, NULL);
        const char* target = (*env)->GetStringUTFChars(env, pathString, NULL);
        size_t offset = 0, size = 0;
        int index = FindFile(&db, name);
        // it checks the crc
        result = index < 0 ? SZ_ERROR_NO_ARCHIVE
                           : SzArEx_Extract(&db, &look.vt, (UInt32)index, &block, &data, &dataSize, &offset, &size, &s_alloc, &s_allocTemp);
        if (result == SZ_OK && !WriteAll(target, data + offset, size))
            result = SZ_ERROR_WRITE;
        (*env)->ReleaseStringUTFChars(env, nameString, name);
        (*env)->ReleaseStringUTFChars(env, pathString, target);
        (*env)->DeleteLocalRef(env, nameString);
        (*env)->DeleteLocalRef(env, pathString);
    }

    ISzAlloc_Free(&s_alloc, data);
    SzArEx_Free(&db, &s_alloc);
    free(look.buf);
    File_Close(&file.file);
    return result == SZ_OK;
}
