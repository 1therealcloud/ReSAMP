.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aInternalErro_8:byte
extern sub_79227b:near
public sub_7922d1
public loc_7922f1
public loc_7922fa
.text segment byte public use32 'CODE'
sub_7922d1:
xor eax, eax
cmp dword ptr [esp + 4], eax
push esi
mov esi, ecx
jne short loc_7922fa
cmp dword ptr [esi + 040h], eax
jne short loc_7922f1
push offset aInternalErro_8
push eax
push eax
push esi
call near ptr sub_79227b
add esp, 010h
loc_7922f1:
xor eax, eax
inc eax
mov dword ptr [esi + 040h], eax
mov dword ptr [esi + 044h], eax
loc_7922fa:
mov eax, dword ptr [esp + 8]
pop esi
ret 4
.text ends
end
