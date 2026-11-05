.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_7ad0af:near
extern unk_8819f0:byte
public sub_7aaf82
.text segment byte public use32 'CODE'
sub_7aaf82:
push esi
push edi
mov esi, ecx
call near ptr sub_7ad0af
push 7
pop ecx
xor eax, eax
mov dword ptr [esi], offset unk_8819f0
lea edi, [esi + 010Ch]
rep stosd
push 7
pop ecx
lea edi, [esi + 012Ch]
rep stosd
mov eax, dword ptr [esp + 0Ch]
and dword ptr [esi + 0148h], 0
and dword ptr [esi + 014Ch], 0
mov dword ptr [esi + 0ECh], eax
pop edi
mov eax, esi
pop esi
ret 4
.text ends
end
