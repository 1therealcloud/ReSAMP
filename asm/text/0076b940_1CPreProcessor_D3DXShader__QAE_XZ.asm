.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??1CTAlloc@D3DXShader@@QAE@XZ:near
extern ??1CTErrors@D3DXShader@@QAE@XZ:near
extern ??_GCPPBlock@D3DXShader@@QAEPAXI@Z:near
extern ??_GCPPDefine@D3DXShader@@QAEPAXI@Z:near
extern ??_GCPPInclude@D3DXShader@@QAEPAXI@Z:near
extern __controlfp:near
extern _free:near
extern _setlocale:near
extern aC:byte
public ??1CPreProcessor@D3DXShader@@QAE@XZ
public loc_76b953
public loc_76b95f
public loc_76b96c
public loc_76b979
public loc_76b986
public loc_76b9ac
public loc_76b9bd
.text segment byte public use32 'CODE'
??1CPreProcessor@D3DXShader@@QAE@XZ:
push ebx
push esi
mov ebx, ecx
mov ecx, dword ptr [ebx + 040h]
xor esi, esi
inc esi
test ecx, ecx
je short loc_76b953
mov eax, dword ptr [ecx]
push esi
call dword ptr [eax]
loc_76b953:
mov ecx, dword ptr [ebx + 044h]
test ecx, ecx
je short loc_76b95f
mov eax, dword ptr [ecx]
push esi
call dword ptr [eax]
loc_76b95f:
mov ecx, dword ptr [ebx + 048h]
test ecx, ecx
je short loc_76b96c
push esi
call near ptr ??_GCPPBlock@D3DXShader@@QAEPAXI@Z
loc_76b96c:
mov ecx, dword ptr [ebx + 050h]
test ecx, ecx
je short loc_76b979
push esi
call near ptr ??_GCPPInclude@D3DXShader@@QAEPAXI@Z
loc_76b979:
mov ecx, dword ptr [ebx + 04Ch]
test ecx, ecx
je short loc_76b986
push esi
call near ptr ??_GCPPDefine@D3DXShader@@QAEPAXI@Z
loc_76b986:
mov eax, dword ptr [ebx + 084h]
test eax, eax
je short loc_76b9ac
push edi
push 2
pop ecx
mov edi, offset aC
mov esi, eax
xor edx, edx
repe cmpsb
pop edi
je short loc_76b9ac
push eax
push 4
call near ptr _setlocale
pop ecx
pop ecx
loc_76b9ac:
mov eax, dword ptr [ebx + 084h]
test eax, eax
je short loc_76b9bd
push eax
call near ptr _free
pop ecx
loc_76b9bd:
push 030000h
push dword ptr [ebx + 088h]
call near ptr __controlfp
pop ecx
pop ecx
lea ecx, [ebx + 4]
call near ptr ??1CTErrors@D3DXShader@@QAE@XZ
pop esi
mov ecx, ebx
pop ebx
jmp near ptr ??1CTAlloc@D3DXShader@@QAE@XZ
.text ends
end
