.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK4CPed7IsAliveEv:near
public _sub_4B1680
public loc_4b16a4
public loc_4b16ad
.text segment byte public use32 'CODE'
_sub_4B1680:
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 8]
test ecx, ecx
jne short loc_4b16ad
mov al, byte ptr [esi + 8]
test al, al
jne short loc_4b16a4
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 0Ch]
cmp dword ptr [esi + 4], eax
jle short loc_4b16a4
xor eax, eax
pop esi
ret 4
loc_4b16a4:
mov eax, 1
pop esi
ret 4
loc_4b16ad:
call near ptr _ZNK4CPed7IsAliveEv
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
