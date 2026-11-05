.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdaPv:near
extern _ZdlPv:near
public _sub_5512F0
public loc_551315
public loc_551330
public loc_551340
.text segment byte public use32 'CODE'
_sub_5512F0:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 8]
test eax, eax
jle short loc_551330
mov al, byte ptr [esi + 010h]
test al, al
je short loc_551315
mov eax, dword ptr [esi]
push eax
call near ptr _ZdaPv
mov ecx, dword ptr [esi + 4]
push ecx
call near ptr _ZdaPv
add esp, 8
loc_551315:
mov dword ptr [esi], 0
mov dword ptr [esi + 4], 0
mov dword ptr [esi + 8], 0
mov dword ptr [esi + 0Ch], 0
loc_551330:
test byte ptr [esp + 8], 1
je short loc_551340
push esi
call near ptr _ZdlPv
add esp, 4
loc_551340:
mov eax, esi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
