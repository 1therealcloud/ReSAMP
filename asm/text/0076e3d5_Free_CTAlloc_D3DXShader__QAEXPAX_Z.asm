.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
public ?Free@CTAlloc@D3DXShader@@QAEXPAX@Z
public loc_76e3e2
public loc_76e3f3
.text segment byte public use32 'CODE'
?Free@CTAlloc@D3DXShader@@QAEXPAX@Z:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov esi, ecx
sub edi, 4
jmp short loc_76e3f3
loc_76e3e2:
mov eax, dword ptr [esi]
cmp eax, edi
jne short loc_76e3f3
mov eax, dword ptr [eax]
push edi
mov dword ptr [esi], eax
call near ptr _ZdlPv
pop ecx
loc_76e3f3:
cmp dword ptr [esi], 0
jne short loc_76e3e2
pop edi
pop esi
ret 4
.text ends
end
