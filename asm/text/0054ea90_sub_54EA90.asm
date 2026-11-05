.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_54EA90
.text segment byte public use32 'CODE'
_sub_54EA90:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [eax + 050h]
push esi
mov esi, dword ptr [eax + 04Ch]
mov dword ptr [edx + 04Ch], esi
mov edx, dword ptr [eax + 04Ch]
mov esi, dword ptr [eax + 050h]
mov dword ptr [edx + 050h], esi
mov edx, dword ptr [ecx + 0F8h]
add ecx, 0A8h
mov dword ptr [eax + 050h], edx
mov edx, dword ptr [ecx + 050h]
mov dword ptr [edx + 04Ch], eax
mov dword ptr [eax + 04Ch], ecx
mov dword ptr [ecx + 050h], eax
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
