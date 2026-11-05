.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
public sub_780bbb
public loc_780bd8
public loc_780bdd
.text segment byte public use32 'CODE'
sub_780bbb:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
push edi
mov esi, ecx
call near ptr _Znwj
test eax, eax
pop ecx
mov dword ptr [esi + 0Ch], eax
jne short loc_780bd8
mov eax, 08007000Eh
jmp short loc_780bdd
loc_780bd8:
mov dword ptr [esi + 8], edi
xor eax, eax
loc_780bdd:
pop edi
pop esi
ret 4
.text ends
end
