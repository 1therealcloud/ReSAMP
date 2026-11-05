.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CBugstarInterface8SendDataEPvj:near
public _ZN17CBugstarInterface7SendMsgEjPvj
public loc_50921f
.text segment byte public use32 'CODE'
_ZN17CBugstarInterface7SendMsgEjPvj:
sub esp, 8
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 4]
mov eax, dword ptr [ecx]
lea edx, [esi + 09Ah]
push edx
mov edx, dword ptr [esi + 8]
push edx
call dword ptr [eax + 4]
test eax, eax
mov dword ptr [esi + 0Ch], eax
je short loc_50921f
mov ecx, dword ptr [esi + 4]
push ebx
push 4
lea ebx, [esp + 0Ch]
push ebx
mov dword ptr [esp + 010h], 4
mov edx, dword ptr [ecx]
push eax
call dword ptr [edx + 0Ch]
mov edx, dword ptr [esp + 8]
mov ecx, dword ptr [esi + 4]
mov eax, dword ptr [ecx]
push edx
lea edx, [esp + 018h]
push edx
mov edx, dword ptr [esi + 0Ch]
push edx
call dword ptr [eax + 0Ch]
mov ecx, dword ptr [esi + 4]
push 4
lea edx, [esp + 010h]
push edx
mov edx, dword ptr [esi + 0Ch]
mov dword ptr [esp + 014h], 0
mov eax, dword ptr [ecx]
push edx
call dword ptr [eax + 0Ch]
mov eax, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 018h]
push eax
push ecx
mov ecx, esi
call near ptr _ZN17CBugstarInterface8SendDataEPvj
mov ecx, dword ptr [esi + 4]
mov eax, dword ptr [esi + 0Ch]
mov edx, dword ptr [ecx]
push eax
call dword ptr [edx + 8]
mov dword ptr [esi + 0Ch], 0
pop ebx
loc_50921f:
xor eax, eax
pop esi
add esp, 8
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
