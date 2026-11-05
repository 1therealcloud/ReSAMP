.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN24CControllerConfigManager17ResetSettingOrderE18e_ControllerAction:near
public _ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType
public loc_5304bd
public loc_5304c6
public loc_5304d3
public loc_5304de
.text segment byte public use32 'CODE'
_ZN24CControllerConfigManager36SetControllerKeyAssociatedWithActionE18e_ControllerActioni15eControllerType:
push ebx
push esi
push edi
mov edi, dword ptr [esp + 010h]
push edi
mov esi, ecx
call near ptr _ZN24CControllerConfigManager17ResetSettingOrderE18e_ControllerAction
mov eax, edi
shl eax, 5
mov ebx, dword ptr [eax + esi*1 + 0B70h]
add eax, esi
mov edx, 0420h
xor ecx, ecx
cmp ebx, edx
je short loc_5304bd
mov ecx, 1
loc_5304bd:
cmp dword ptr [eax + 0B78h], edx
je short loc_5304c6
inc ecx
loc_5304c6:
lea edx, [edi + 05Ch]
shl edx, 5
cmp dword ptr [edx + esi*1], 0
je short loc_5304d3
inc ecx
loc_5304d3:
mov edx, dword ptr [eax + 0B88h]
test edx, edx
je short loc_5304de
inc ecx
loc_5304de:
mov eax, dword ptr [esp + 018h]
mov edx, dword ptr [esp + 014h]
lea eax, [eax + edi*4]
inc ecx
pop edi
mov dword ptr [esi + eax*8 + 0B70h], edx
mov dword ptr [esi + eax*8 + 0B74h], ecx
pop esi
pop ebx
ret 0Ch
db 090h,090h
.text ends
end
