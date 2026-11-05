.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
public ??1CCommentBlock@D3DXShader@@QAE@XZ
public loc_7839d7
public loc_7839eb
public loc_7839f3
public loc_783a01
.text segment byte public use32 'CODE'
??1CCommentBlock@D3DXShader@@QAE@XZ:
push esi
mov esi, ecx
cmp dword ptr [esi + 8], 0
je short loc_783a01
push edi
loc_7839d7:
mov edi, dword ptr [esi + 8]
mov eax, dword ptr [edi + 010h]
mov dword ptr [esi + 8], eax
mov eax, dword ptr [edi + 8]
test al, 8
jne short loc_7839eb
test al, 1
jne short loc_7839f3
loc_7839eb:
push dword ptr [edi]
call near ptr _ZdlPv
pop ecx
loc_7839f3:
push edi
call near ptr _ZdlPv
cmp dword ptr [esi + 8], 0
pop ecx
jne short loc_7839d7
pop edi
loc_783a01:
pop esi
ret
.text ends
end
