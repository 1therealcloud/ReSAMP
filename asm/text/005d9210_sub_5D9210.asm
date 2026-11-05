.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
public _sub_5D9210
public loc_5d9235
public loc_5d9250
.text segment byte public use32 'CODE'
_sub_5D9210:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 8]
test eax, eax
jle short loc_5d9250
mov al, byte ptr [esi + 010h]
test al, al
je short loc_5d9235
mov eax, dword ptr [esi]
push eax
call near ptr _ZdlPv
mov ecx, dword ptr [esi + 4]
push ecx
call near ptr _ZdlPv
add esp, 8
loc_5d9235:
mov dword ptr [esi], 0
mov dword ptr [esi + 4], 0
mov dword ptr [esi + 8], 0
mov dword ptr [esi + 0Ch], 0
loc_5d9250:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
