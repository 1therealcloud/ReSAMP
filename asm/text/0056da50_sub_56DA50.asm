.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_56DA50
.text segment byte public use32 'CODE'
_sub_56DA50:
mov edx, dword ptr [esp + 4]
push esi
mov esi, dword ptr [edx]
lea eax, [ecx + 014h]
mov dword ptr [eax], esi
mov esi, dword ptr [edx + 4]
mov dword ptr [eax + 4], esi
mov edx, dword ptr [edx + 8]
mov dword ptr [eax + 8], edx
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [ecx + 058h], eax
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
