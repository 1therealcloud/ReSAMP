.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CDirectoryD2Ev:near
extern _ZN10CMemoryMgr9FreeAlignEPv:near
extern _ZN10CStreaming19ms_pExtraObjectsDirE:byte
extern _ZN10CStreaming19ms_pStreamingBufferE:byte
extern _ZN10CStreaming22ms_streamingBufferSizeE:byte
extern _ZdlPv:near
public _ZN10CStreaming8ShutdownEv
public loc_4084e3
.text segment byte public use32 'CODE'
_ZN10CStreaming8ShutdownEv:
mov eax, dword ptr ds:[_ZN10CStreaming19ms_pStreamingBufferE]
push esi
push eax
call near ptr _ZN10CMemoryMgr9FreeAlignEPv
mov ecx, dword ptr ds:[_ZN10CStreaming19ms_pExtraObjectsDirE]
add esp, 4
test ecx, ecx
mov dword ptr ds:[_ZN10CStreaming22ms_streamingBufferSizeE], 0
mov esi, ecx
je short loc_4084e3
call near ptr _ZN10CDirectoryD2Ev
push esi
call near ptr _ZdlPv
add esp, 4
loc_4084e3:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
