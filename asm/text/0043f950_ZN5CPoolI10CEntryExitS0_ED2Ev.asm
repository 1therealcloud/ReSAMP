.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdaPv:near
extern _ZdlPv:near
public _ZN5CPoolI10CEntryExitS0_ED2Ev
public loc_43f975
public loc_43f990
public loc_43f9a0
.text segment byte public use32 'CODE'
_ZN5CPoolI10CEntryExitS0_ED2Ev:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 8]
test eax, eax
jle short loc_43f990
mov al, byte ptr [esi + 010h]
test al, al
je short loc_43f975
mov eax, dword ptr [esi]
push eax
call near ptr _ZdaPv
mov ecx, dword ptr [esi + 4]
push ecx
call near ptr _ZdaPv
add esp, 8
loc_43f975:
mov dword ptr [esi], 0
mov dword ptr [esi + 4], 0
mov dword ptr [esi + 8], 0
mov dword ptr [esi + 0Ch], 0
loc_43f990:
test byte ptr [esp + 8], 1
je short loc_43f9a0
push esi
call near ptr _ZdlPv
add esp, 4
loc_43f9a0:
mov eax, esi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
