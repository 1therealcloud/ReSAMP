.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN24CControllerConfigManager34SetMouseButtonAssociatedWithActionE18e_ControllerActioni
public loc_52f5b3
public loc_52f5c0
public loc_52f5ce
public loc_52f5d9
.text segment byte public use32 'CODE'
_ZN24CControllerConfigManager34SetMouseButtonAssociatedWithActionE18e_ControllerActioni:
push ebx
push esi
mov esi, dword ptr [esp + 0Ch]
mov eax, esi
shl eax, 5
mov ebx, dword ptr [ecx + eax*1 + 0B70h]
add eax, ecx
xor edx, edx
cmp ebx, 0420h
je short loc_52f5b3
mov edx, 1
loc_52f5b3:
cmp dword ptr [eax + 0B78h], 0420h
je short loc_52f5c0
inc edx
loc_52f5c0:
add esi, 05Ch
shl esi, 5
add ecx, esi
cmp dword ptr [ecx], 0
je short loc_52f5ce
inc edx
loc_52f5ce:
mov esi, dword ptr [eax + 0B88h]
test esi, esi
je short loc_52f5d9
inc edx
loc_52f5d9:
mov esi, dword ptr [esp + 010h]
mov dword ptr [ecx], esi
inc edx
pop esi
mov dword ptr [eax + 0B84h], edx
pop ebx
ret 8
db 090h,090h,090h,090h,090h
.text ends
end
