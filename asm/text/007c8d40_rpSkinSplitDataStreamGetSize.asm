.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __rpSkinSplitDataStreamGetSize
public loc_7c8d5b
.text segment byte public use32 'CODE'
__rpSkinSplitDataStreamGetSize:
mov ecx, dword ptr [esp + 4]
mov eax, 0Ch
mov edx, dword ptr [ecx + 028h]
test edx, edx
jbe short loc_7c8d5b
mov eax, dword ptr [ecx + 02Ch]
mov ecx, dword ptr [ecx]
add eax, edx
lea eax, [ecx + eax*2 + 0Ch]
loc_7c8d5b:
ret
db 090h,090h,090h,090h
.text ends
end
