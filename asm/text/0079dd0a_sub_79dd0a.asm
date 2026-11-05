.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z:near
extern _Znwj:near
extern sub_784bd1:near
extern sub_784e17:near
extern sub_7851ab:near
extern sub_785202:near
public sub_79dd0a
public loc_79dd34
public loc_79dd36
public loc_79dd44
public loc_79dd59
public loc_79dd95
public loc_79ddab
public loc_79ddb1
public loc_79ddbd
public loc_79ddbf
public loc_79ddcf
public loc_79ddd6
public loc_79dde0
public loc_79de13
public loc_79de16
public loc_79de1a
public loc_79de1d
public loc_79de38
public loc_79de4b
public loc_79de57
public loc_79de59
.text segment byte public use32 'CODE'
sub_79dd0a:
push ebp
mov ebp, esp
sub esp, 014h
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0Ch]
push edi
push 038h
mov dword ptr [ebp - 010h], eax
call near ptr _Znwj
xor ebx, ebx
cmp eax, ebx
pop ecx
je short loc_79dd34
mov ecx, eax
call near ptr sub_7851ab
mov edi, eax
jmp short loc_79dd36
loc_79dd34:
xor edi, edi
loc_79dd36:
cmp edi, ebx
jne short loc_79dd44
mov eax, 08007000Eh
jmp near ptr loc_79de59
loc_79dd44:
push ebx
push 4
push 4
push 010000004h
mov ecx, edi
call near ptr sub_785202
cmp eax, ebx
jl short loc_79ddbd
loc_79dd59:
push ecx
fldz
push ecx
fstp qword ptr [esp]
push ebx
push 0
push dword ptr [esi + 060h]
mov ecx, esi
call near ptr ?AddArgument@CBaseProgram@D3DXShader@@QAEIIIIN@Z
mov ecx, dword ptr [edi + 8]
mov dword ptr [ecx + ebx*4], eax
mov eax, dword ptr [edi + 8]
mov eax, dword ptr [eax + ebx*4]
cmp eax, -1
je short loc_79ddcf
mov ecx, dword ptr [esi + 014h]
mov eax, dword ptr [ecx + eax*4]
and dword ptr [eax + 020h], 0
inc ebx
cmp ebx, 4
jb short loc_79dd59
xor eax, eax
cmp dword ptr [esi + 8], eax
jbe short loc_79ddb1
loc_79dd95:
mov ecx, dword ptr [esi + 014h]
mov ecx, dword ptr [ecx + eax*4]
mov edx, dword ptr [ecx]
cmp edx, dword ptr [esi + 05Ch]
jne short loc_79ddab
mov ecx, dword ptr [ecx + 0Ch]
mov edx, dword ptr [edi + 010h]
mov dword ptr [edx + ecx*4], eax
loc_79ddab:
inc eax
cmp eax, dword ptr [esi + 8]
jb short loc_79dd95
loc_79ddb1:
push edi
mov ecx, esi
call near ptr sub_784e17
test eax, eax
jge short loc_79ddd6
loc_79ddbd:
mov esi, eax
loc_79ddbf:
push 1
mov ecx, edi
call near ptr sub_784bd1
mov eax, esi
jmp near ptr loc_79de59
loc_79ddcf:
mov esi, 08007000Eh
jmp short loc_79ddbf
loc_79ddd6:
xor eax, eax
cmp dword ptr [ebp - 010h], eax
mov dword ptr [ebp - 0Ch], eax
jbe short loc_79de57
loc_79dde0:
mov ecx, dword ptr [esi + 018h]
mov eax, dword ptr [ecx + eax*4]
test eax, eax
mov dword ptr [ebp - 8], eax
je short loc_79de4b
mov ecx, dword ptr [eax + 0Ch]
test ecx, ecx
mov dword ptr [ebp - 014h], ecx
je short loc_79de4b
mov edx, dword ptr [eax + 010h]
mov edx, dword ptr [edx]
mov ebx, dword ptr [esi + 014h]
mov edx, dword ptr [ebx + edx*4]
mov edx, dword ptr [edx]
cmp edx, dword ptr [esi + 05Ch]
jne short loc_79de4b
and dword ptr [ebp - 4], 0
test ecx, ecx
jbe short loc_79de4b
jmp short loc_79de16
loc_79de13:
mov eax, dword ptr [ebp - 8]
loc_79de16:
xor ecx, ecx
jmp short loc_79de1d
loc_79de1a:
mov eax, dword ptr [ebp - 8]
loc_79de1d:
mov edx, dword ptr [ebp - 4]
mov eax, dword ptr [eax + 010h]
lea eax, [eax + edx*4]
mov edx, dword ptr [edi + 010h]
mov ebx, dword ptr [eax]
cmp ebx, dword ptr [ecx + edx*1]
jne short loc_79de38
mov edx, dword ptr [edi + 8]
mov edx, dword ptr [ecx + edx*1]
mov dword ptr [eax], edx
loc_79de38:
add ecx, 4
cmp ecx, 010h
jb short loc_79de1a
inc dword ptr [ebp - 4]
mov eax, dword ptr [ebp - 4]
cmp eax, dword ptr [ebp - 014h]
jb short loc_79de13
loc_79de4b:
mov eax, dword ptr [ebp - 0Ch]
inc eax
cmp eax, dword ptr [ebp - 010h]
mov dword ptr [ebp - 0Ch], eax
jb short loc_79dde0
loc_79de57:
xor eax, eax
loc_79de59:
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
