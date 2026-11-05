.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7b3d6d:near
public sub_7b4137
.text segment byte public use32 'CODE'
sub_7b4137:
mov edx, dword ptr [ecx + 098h]
mov eax, dword ptr [edx]
push ebx
push esi
mov esi, dword ptr [edx + 0Ch]
push edi
mov edi, dword ptr [edx + 010h]
mov edx, dword ptr [edx + 8]
xor ebx, ebx
push ebx
push ebx
push ebx
and eax, 0FFFFFFh
push eax
lea ebx, [edx + eax*8]
push ebx
lea eax, [edx + eax*4]
push eax
push edx
push esi
push edi
push 05Ah
call near ptr sub_7b3d6d
pop edi
pop esi
pop ebx
ret
.text ends
end
