.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_822e2f:near
extern sub_822e8e:near
extern sub_822ea7:near
extern unk_887eac:byte
extern unk_887eb8:byte
public sub_822ebf
.text segment byte public use32 'CODE'
sub_822ebf:
mov dword ptr [ecx], offset unk_887eac
jmp near ptr sub_822e2f
push esi
push dword ptr [esp + 8]
mov esi, ecx
call near ptr sub_822e8e
mov dword ptr [esi], offset unk_887eb8
mov eax, esi
pop esi
ret 4
push esi
push dword ptr [esp + 8]
mov esi, ecx
call near ptr sub_822ea7
mov dword ptr [esi], offset unk_887eb8
mov eax, esi
pop esi
ret 4
.text ends
end
