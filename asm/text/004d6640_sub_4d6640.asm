.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4d6640
.text segment byte public use32 'CODE'
sub_4d6640:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax + 010h]
add ecx, 040h
push esi
mov byte ptr [eax], 0
mov esi, dword ptr [ecx]
lea edx, [eax + 4]
mov dword ptr [edx], esi
mov esi, dword ptr [ecx + 4]
mov dword ptr [edx + 4], esi
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 8], ecx
mov dword ptr [eax + 014h], 0FFFFFFFFh
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
