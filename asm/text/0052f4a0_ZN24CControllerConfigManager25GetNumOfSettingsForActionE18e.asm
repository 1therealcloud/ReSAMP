.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN24CControllerConfigManager25GetNumOfSettingsForActionE18e_ControllerAction
public loc_52f4c3
public loc_52f4d0
public loc_52f4e0
public loc_52f4eb
.text segment byte public use32 'CODE'
_ZN24CControllerConfigManager25GetNumOfSettingsForActionE18e_ControllerAction:
push ebx
push esi
mov esi, dword ptr [esp + 0Ch]
mov edx, esi
shl edx, 5
mov ebx, dword ptr [edx + ecx*1 + 0B70h]
add edx, ecx
xor eax, eax
cmp ebx, 0420h
je short loc_52f4c3
mov eax, 1
loc_52f4c3:
cmp dword ptr [edx + 0B78h], 0420h
je short loc_52f4d0
inc eax
loc_52f4d0:
add esi, 05Ch
shl esi, 5
mov ebx, dword ptr [esi + ecx*1]
pop esi
test ebx, ebx
pop ebx
je short loc_52f4e0
inc eax
loc_52f4e0:
mov ecx, dword ptr [edx + 0B88h]
test ecx, ecx
je short loc_52f4eb
inc eax
loc_52f4eb:
ret 4
db 090h,090h
.text ends
end
