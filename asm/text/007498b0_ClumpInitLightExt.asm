.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c924dc:byte
public _ClumpInitLightExt
.text segment byte public use32 'CODE'
_ClumpInitLightExt:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[unk_c924dc]
add ecx, eax
xor edx, edx
mov dword ptr [ecx + 8], edx
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx], edx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
