.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern sub_77f149:near
extern sub_780b21:near
public ?Create@CConstantTable@D3DXShader@@SGJIPAPAV12@@Z
public loc_780b57
public loc_780b70
public loc_780b72
public loc_780b76
public loc_780b7d
public loc_780b9e
public loc_780ba5
public loc_780ba7
.text segment byte public use32 'CODE'
?Create@CConstantTable@D3DXShader@@SGJIPAPAV12@@Z:
push ebx
mov ebx, dword ptr [esp + 0Ch]
test ebx, ebx
jne short loc_780b57
mov eax, 08876086Ch
jmp short loc_780ba7
loc_780b57:
push esi
push edi
push 03Ch
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_780b70
mov ecx, eax
call near ptr sub_780b21
mov esi, eax
jmp short loc_780b72
loc_780b70:
xor esi, esi
loc_780b72:
test esi, esi
jne short loc_780b7d
loc_780b76:
mov eax, 08007000Eh
jmp short loc_780ba5
loc_780b7d:
mov edi, dword ptr [esp + 010h]
test edi, edi
je short loc_780b9e
push edi
call near ptr _Znwj
test eax, eax
pop ecx
mov dword ptr [esi + 0Ch], eax
jne short loc_780b9e
push 1
mov ecx, esi
call near ptr sub_77f149
jmp short loc_780b76
loc_780b9e:
mov dword ptr [esi + 8], edi
mov dword ptr [ebx], esi
xor eax, eax
loc_780ba5:
pop edi
pop esi
loc_780ba7:
pop ebx
ret 8
.text ends
end
