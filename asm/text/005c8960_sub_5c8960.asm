.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5c8870:near
extern sub_5c88a0:near
extern sub_5c88f0:near
public sub_5c8960
public loc_5c897c
.text segment byte public use32 'CODE'
sub_5c8960:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 018h]
test eax, eax
jne short loc_5c897c
mov eax, dword ptr [esi + 4]
push 01Ch
push 0
push esi
call dword ptr [eax]
add esp, 0Ch
mov dword ptr [esi + 018h], eax
loc_5c897c:
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [eax + 8], offset sub_5c8870
mov dword ptr [eax + 0Ch], offset sub_5c88a0
mov dword ptr [eax + 010h], offset sub_5c88f0
mov dword ptr [eax + 014h], ecx
pop esi
ret
db 090h,090h,090h
.text ends
end
