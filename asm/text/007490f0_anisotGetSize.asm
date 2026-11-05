.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _anisotTextureOffset:byte
public _anisotGetSize
public loc_74910f
.text segment byte public use32 'CODE'
_anisotGetSize:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_74910f
cmp dword ptr [eax], 0
je short loc_74910f
mov ecx, dword ptr ds:[_anisotTextureOffset]
cmp byte ptr [ecx + eax*1], 1
je short loc_74910f
mov eax, 4
ret
loc_74910f:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
