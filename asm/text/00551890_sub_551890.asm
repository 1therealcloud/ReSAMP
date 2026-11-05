.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdaPv:near
extern _ZdlPv:near
public _sub_551890
public loc_5518b5
public loc_5518d0
public loc_5518e0
.text segment byte public use32 'CODE'
_sub_551890:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 8]
test eax, eax
jle short loc_5518d0
mov al, byte ptr [esi + 010h]
test al, al
je short loc_5518b5
mov eax, dword ptr [esi]
push eax
call near ptr _ZdaPv
mov ecx, dword ptr [esi + 4]
push ecx
call near ptr _ZdaPv
add esp, 8
loc_5518b5:
mov dword ptr [esi], 0
mov dword ptr [esi + 4], 0
mov dword ptr [esi + 8], 0
mov dword ptr [esi + 0Ch], 0
loc_5518d0:
test byte ptr [esp + 8], 1
je short loc_5518e0
push esi
call near ptr _ZdlPv
add esp, 4
loc_5518e0:
mov eax, esi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
