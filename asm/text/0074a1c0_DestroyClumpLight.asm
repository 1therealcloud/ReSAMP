.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14RpLightDestroyP7RpLight:near
extern unk_c924dc:byte
public _DestroyClumpLight
.text segment byte public use32 'CODE'
_DestroyClumpLight:
mov eax, dword ptr ds:[unk_c924dc]
push esi
mov esi, dword ptr [esp + 8]
add eax, esi
push esi
mov ecx, dword ptr [eax + 8]
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx], edx
mov ecx, dword ptr [eax + 4]
mov edx, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
xor ecx, ecx
mov dword ptr [eax + 8], ecx
mov dword ptr [eax + 4], ecx
mov dword ptr [eax], ecx
call near ptr _Z14RpLightDestroyP7RpLight
add esp, 4
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
