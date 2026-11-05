.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern _Znwj:near
public ?SetName@CProgram@D3DXShader@@QAEJPBD@Z
public loc_785a76
public loc_785a96
public loc_785aa8
public loc_785ab6
.text segment byte public use32 'CODE'
?SetName@CProgram@D3DXShader@@QAEJPBD@Z:
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 010h]
xor ebx, ebx
test esi, esi
push edi
mov ebp, ecx
je short loc_785aa8
mov eax, esi
lea ecx, [eax + 1]
loc_785a76:
mov dl, byte ptr [eax]
inc eax
test dl, dl
jne short loc_785a76
sub eax, ecx
lea edi, [eax + 1]
push edi
call near ptr _Znwj
mov ebx, eax
test ebx, ebx
pop ecx
jne short loc_785a96
mov eax, 08007000Eh
jmp short loc_785ab6
loc_785a96:
mov ecx, edi
mov eax, ecx
shr ecx, 2
mov edi, ebx
rep movsd
mov ecx, eax
and ecx, 3
rep movsb
loc_785aa8:
push dword ptr [ebp + 048h]
call near ptr _ZdlPv
pop ecx
mov dword ptr [ebp + 048h], ebx
xor eax, eax
loc_785ab6:
pop edi
pop esi
pop ebp
pop ebx
ret 4
.text ends
end
