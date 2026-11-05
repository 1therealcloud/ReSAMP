.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z30RpAnimBlendClumpGetAssociationP7RpClumpj:near
public CTaskSimpleTired__m18
public loc_63101d
public loc_63101f
.text segment byte public use32 'CODE'
CTaskSimpleTired__m18:
mov eax, dword ptr [ecx + 018h]
test eax, eax
push esi
je short loc_63101d
mov esi, eax
mov eax, dword ptr [esp + 8]
mov ecx, dword ptr [eax + 018h]
push 0Ah
push ecx
call near ptr _Z30RpAnimBlendClumpGetAssociationP7RpClumpj
add esp, 8
cmp esi, eax
mov al, 1
jne short loc_63101f
mov dword ptr [esi + 01Ch], 0C0800000h
pop esi
ret 0Ch
loc_63101d:
mov al, 1
loc_63101f:
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
