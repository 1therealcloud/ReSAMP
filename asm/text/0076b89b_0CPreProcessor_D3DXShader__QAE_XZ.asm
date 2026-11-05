.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTAlloc@D3DXShader@@QAE@XZ:near
extern ??0CTErrors@D3DXShader@@QAE@XZ:near
extern __controlfp:near
extern __strdup:near
extern _setlocale:near
extern aC:byte
public ??0CPreProcessor@D3DXShader@@QAE@XZ
public loc_76b911
public loc_76b91b
.text segment byte public use32 'CODE'
??0CPreProcessor@D3DXShader@@QAE@XZ:
push ebx
push ebp
push edi
mov ebx, ecx
call near ptr ??0CTAlloc@D3DXShader@@QAE@XZ
lea ecx, [ebx + 4]
call near ptr ??0CTErrors@D3DXShader@@QAE@XZ
xor ebp, ebp
xor ecx, ecx
inc ecx
xor eax, eax
mov dword ptr [ebx + 024h], ebp
mov dword ptr [ebx + 028h], ecx
mov dword ptr [ebx + 02Ch], ebp
mov dword ptr [ebx + 030h], ebp
mov dword ptr [ebx + 034h], ecx
mov dword ptr [ebx + 038h], ecx
mov dword ptr [ebx + 03Ch], ecx
mov dword ptr [ebx + 040h], ebp
mov dword ptr [ebx + 044h], ebp
mov dword ptr [ebx + 048h], ebp
mov dword ptr [ebx + 050h], ebp
mov dword ptr [ebx + 054h], ebp
lea edi, [ebx + 04Ch]
push ebp
stosd
push 4
mov dword ptr [ebx + 080h], ecx
call near ptr _setlocale
push eax
call near ptr __strdup
add esp, 0Ch
cmp eax, ebp
mov dword ptr [ebx + 084h], eax
mov edx, offset aC
je short loc_76b911
push esi
push 2
mov esi, eax
pop ecx
mov edi, edx
xor eax, eax
repe cmpsb
pop esi
je short loc_76b91b
loc_76b911:
push edx
push 4
call near ptr _setlocale
pop ecx
pop ecx
loc_76b91b:
push ebp
push ebp
call near ptr __controlfp
push 030000h
push 010000h
mov dword ptr [ebx + 088h], eax
call near ptr __controlfp
add esp, 010h
pop edi
pop ebp
mov eax, ebx
pop ebx
ret
.text ends
end
