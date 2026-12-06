#pragma once

#include <atomic>

#include <stddef.h>
#include <stdio.h>

// PC's is an IStream, for the DirectShow decoders, with a Win32 file: 0x28 bytes, with what Android has at m_pHeader not here
// deviation: no IStream (nothing reads it as one since the decoders are portable), and a stdio file in the Win32 one's
// place: the layout isn't the original's
class CAEDataStream
{
    FILE* m_File;         // 0x04
    char* m_pFileName;    // 0x08
    bool m_bInitialised;  // 0x0c
    unsigned int m_cur;   // 0x10
    unsigned int m_start; // 0x14
    unsigned int m_size;  // 0x18

public:
    // public, which Android's isn't: the decoders' GetStreamID read it themselves, as the original has no copy of
    // GetID (each call would leave one)
    int m_ID; // 0x1c

private:
    bool m_bEncrypted;          // 0x20
    std::atomic<long> m_cRefs; // 0x24

public:
    CAEDataStream(int ID, char* pFileName, int start, int size, bool bEncrypted);
    ~CAEDataStream();
    size_t FillBuffer(void* dest, size_t destSize);
    long GetCurrentPosition();
    // whence is SEEK_SET, SEEK_CUR or SEEK_END (FILE_BEGIN, FILE_CURRENT and FILE_END's values)
    int Seek(long pos, int whence);
    void Close();
    bool Initialise();
    int GetID()
    {
        return m_ID;
    }
    // libGTASA's DWARF declares this (AEDataStream.h:43); no libGTASA unit defines it
    void SetStartOffset(unsigned long);

    // IUnknown's reference count, kept without the interface
    unsigned long AddRef();
    unsigned long Release();
};
