.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern PC_Scratch:byte
extern _ZN11CMemoryHeap4InitEPvjb:near
extern unk_c87bd0:byte
public _ZN10CMemoryMgr14InitScratchPadEv
.text segment byte public use32 'CODE'
_ZN10CMemoryMgr14InitScratchPadEv:
push 0
push 04000h
push offset PC_Scratch
mov ecx, offset unk_c87bd0
call near ptr _ZN11CMemoryHeap4InitEPvjb
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
