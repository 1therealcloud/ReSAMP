.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern sub_780e74:near
public ?Create@CBuffer@D3DXCore@@SGJKPAPAV12@@Z
public loc_780e9c
public loc_780eb5
public loc_780eb7
public loc_780ec2
public loc_780ee0
public loc_780ee4
public loc_780ee6
.text segment byte public use32 'CODE'
?Create@CBuffer@D3DXCore@@SGJKPAPAV12@@Z:
push ebx
mov ebx, dword ptr [esp + 0Ch]
test ebx, ebx
jne short loc_780e9c
mov eax, 08876086Ch
jmp short loc_780ee6
loc_780e9c:
push esi
push edi
push 010h
call near ptr _Znwj
test eax, eax
pop ecx
je short loc_780eb5
mov ecx, eax
call near ptr sub_780e74
mov esi, eax
jmp short loc_780eb7
loc_780eb5:
xor esi, esi
loc_780eb7:
test esi, esi
jne short loc_780ec2
mov eax, 08007000Eh
jmp short loc_780ee4
loc_780ec2:
push dword ptr [esp + 010h]
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 018h]
mov edi, eax
test edi, edi
jge short loc_780ee0
mov eax, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [eax + 014h]
mov eax, edi
jmp short loc_780ee4
loc_780ee0:
mov dword ptr [ebx], esi
xor eax, eax
loc_780ee4:
pop edi
pop esi
loc_780ee6:
pop ebx
ret 8
.text ends
end
