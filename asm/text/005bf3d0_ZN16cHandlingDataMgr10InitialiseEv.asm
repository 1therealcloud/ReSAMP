.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16cHandlingDataMgr16LoadHandlingDataEv:near
public _ZN16cHandlingDataMgr10InitialiseEv
.text segment byte public use32 'CODE'
_ZN16cHandlingDataMgr10InitialiseEv:
push esi
mov esi, ecx
call near ptr _ZN16cHandlingDataMgr16LoadHandlingDataEv
mov dword ptr [esi], 03DCCCCCDh
mov dword ptr [esi + 4], 03F666666h
mov dword ptr [esi + 8], 03F800000h
mov dword ptr [esi + 0Ch], 03F4CCCCDh
mov dword ptr [esi + 010h], 03F7AE148h
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
