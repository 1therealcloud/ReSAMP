.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdaPv:near
public _ZN5CPoolI10CEntryExitS0_E5FlushEv
public loc_43f7a5
public loc_43f7c0
.text segment byte public use32 'CODE'
_ZN5CPoolI10CEntryExitS0_E5FlushEv:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 8]
test eax, eax
jle short loc_43f7c0
mov al, byte ptr [esi + 010h]
test al, al
je short loc_43f7a5
mov eax, dword ptr [esi]
push eax
call near ptr _ZdaPv
mov ecx, dword ptr [esi + 4]
push ecx
call near ptr _ZdaPv
add esp, 8
loc_43f7a5:
mov dword ptr [esi], 0
mov dword ptr [esi + 4], 0
mov dword ptr [esi + 8], 0
mov dword ptr [esi + 0Ch], 0
loc_43f7c0:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
