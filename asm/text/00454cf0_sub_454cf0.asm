.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld6RemoveEP7CEntity:near
public sub_454cf0
public loc_454d10
public loc_454d17
.text segment byte public use32 'CODE'
sub_454cf0:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 4]
test eax, eax
je short loc_454d17
push eax
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov ecx, dword ptr [esi + 4]
add esp, 4
test ecx, ecx
je short loc_454d10
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_454d10:
mov dword ptr [esi + 4], 0
loc_454d17:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
