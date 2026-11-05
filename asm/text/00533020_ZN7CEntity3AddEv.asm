.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN7CEntity3AddEv
.text segment byte public use32 'CODE'
_ZN7CEntity3AddEv:
sub esp, 010h
push esi
mov esi, ecx
mov eax, dword ptr [esi]
lea ecx, [esp + 4]
push ecx
mov ecx, esi
call dword ptr [eax + 024h]
mov edx, dword ptr [esi]
lea eax, [esp + 4]
push eax
mov ecx, esi
call dword ptr [edx + 4]
pop esi
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
