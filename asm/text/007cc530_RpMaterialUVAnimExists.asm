.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern UVAnimOffset:byte
public _RpMaterialUVAnimExists
public loc_7cc540
public loc_7cc551
.text segment byte public use32 'CODE'
_RpMaterialUVAnimExists:
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr ds:[UVAnimOffset]
xor eax, eax
lea ecx, [edx + ecx*1 + 8]
loc_7cc540:
cmp dword ptr [ecx], 0
jne short loc_7cc551
inc eax
add ecx, 4
cmp eax, 8
jb short loc_7cc540
xor eax, eax
ret
loc_7cc551:
mov eax, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
