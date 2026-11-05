.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z:near
public sub_788a0a
public loc_788a47
public loc_788a59
public loc_788a5c
.text segment byte public use32 'CODE'
sub_788a0a:
push ebp
mov ebp, esp
mov edx, dword ptr [ebp + 010h]
push esi
mov esi, dword ptr [ebp + 8]
push edi
mov edi, dword ptr [ebp + 0Ch]
lea eax, [edx + edi*4]
lea esi, [esi + eax*4]
cmp dword ptr [esi], -1
jne short loc_788a5c
mov eax, dword ptr [ecx + 014h]
push ebx
mov ebx, dword ptr [ebp + 014h]
shl ebx, 2
mov eax, dword ptr [ebx + eax*1]
cmp dword ptr [eax + 8], -1
jne short loc_788a47
mov dword ptr [eax + 8], edi
mov eax, dword ptr [ecx + 014h]
mov eax, dword ptr [ebx + eax*1]
mov dword ptr [eax + 0Ch], edx
mov eax, dword ptr [ebp + 014h]
jmp short loc_788a59
loc_788a47:
fld qword ptr [eax + 010h]
push ecx
push ecx
fstp qword ptr [esp]
push edx
push edi
push dword ptr [ecx + 050h]
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
loc_788a59:
mov dword ptr [esi], eax
pop ebx
loc_788a5c:
mov eax, dword ptr [esi]
pop edi
pop esi
pop ebp
ret 010h
.text ends
end
