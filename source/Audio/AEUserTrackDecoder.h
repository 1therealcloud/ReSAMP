// the user tracks' mp3, flac and wav decoder, through dr_libs (third-party/audio_impl.c), in place of the original's
// QuickTime, Windows Media and wave decoders. Ogg Vorbis tracks keep CAEVorbisDecoder
#pragma once

#include "../Core/dma.h"
#include "AEStreamingDecoder.h"

#include <vector>

class CAEDataStream;

// real name unknown: not in the original
class CAEUserTrackDecoder : public CAEStreamingDecoder
{
public:
    enum eFormat
    {
        FORMAT_MP3,
        FORMAT_FLAC,
        FORMAT_WAV,
    };

private:
    eFormat m_Format;
    bool m_bInitialised;
    void* m_pDecoder; // the format's drmp3, drflac or drwav
    UInt32 m_nChannels;
    UInt32 m_nSampleRate;
    UInt64 m_nTotalFrames;
    UInt64 m_nCurrentFrame;
    std::vector<Int16> m_Samples;

    UInt64 ReadFrames(Int16* pFrames, UInt64 numFrames);
    bool SeekToFrame(UInt64 frame);

public:
    CAEUserTrackDecoder(CAEDataStream* dataStream, eFormat format);
    virtual ~CAEUserTrackDecoder();
    virtual bool Initialise();
    // 16-bit stereo, as the streaming channel plays it
    virtual long FillBuffer(void* pBuffer, unsigned long size);
    virtual long GetStreamLengthMs();
    virtual long GetStreamPlayTimeMs();
    virtual void SetCursor(unsigned long ms);
    virtual long GetSampleRate();
    virtual int GetStreamID();
};
