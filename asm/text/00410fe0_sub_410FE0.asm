.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdaPv:near
public _sub_410FE0
public loc_411005
public loc_411020
.text segment byte public use32 'CODE'
_sub_410FE0:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 8]
test eax, eax
jle short loc_411020
mov al, byte ptr [esi + 010h]
test al, al
je short loc_411005
mov eax, dword ptr [esi]
push eax
call near ptr _ZdaPv
mov ecx, dword ptr [esi + 4]
push ecx
call near ptr _ZdaPv
add esp, 8
loc_411005:
mov dword ptr [esi], 0
mov dword ptr [esi + 4], 0
mov dword ptr [esi + 8], 0
mov dword ptr [esi + 0Ch], 0
loc_411020:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
