.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern unk_87ad58:byte
public sub_77f0f9
public loc_77f114
public loc_77f122
.text segment byte public use32 'CODE'
sub_77f0f9:
push esi
mov esi, ecx
push edi
push dword ptr [esi + 0Ch]
mov dword ptr [esi], offset unk_87ad58
call near ptr _ZdlPv
pop ecx
push 0Bh
add esi, 010h
pop edi
jmp short loc_77f122
loc_77f114:
mov eax, dword ptr [esi]
mov ecx, dword ptr [eax + 024h]
push eax
mov dword ptr [esi], ecx
call near ptr _ZdlPv
pop ecx
loc_77f122:
cmp dword ptr [esi], 0
jne short loc_77f114
add esi, 4
dec edi
jne short loc_77f122
pop edi
pop esi
ret
.text ends
end
