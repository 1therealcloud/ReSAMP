.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_781eb6:near
extern unk_87b0d0:byte
public ??0CNodeAsmInstruction@D3DXShader@@QAE@PBUD3DXTOKEN@1@KKK@Z
.text segment byte public use32 'CODE'
??0CNodeAsmInstruction@D3DXShader@@QAE@PBUD3DXTOKEN@1@KKK@Z:
push ebx
push esi
push edi
push 011h
mov ebx, ecx
call near ptr sub_781eb6
mov esi, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 014h]
push 8
mov dword ptr [ebx], offset unk_87b0d0
pop ecx
lea edi, [ebx + 010h]
rep movsd
mov dword ptr [ebx + 030h], eax
mov eax, dword ptr [esp + 018h]
mov dword ptr [ebx + 034h], eax
mov eax, dword ptr [esp + 01Ch]
mov dword ptr [ebx + 038h], eax
xor eax, eax
mov dword ptr [ebx + 03Ch], eax
mov dword ptr [ebx + 040h], eax
mov dword ptr [ebx + 054h], eax
mov dword ptr [ebx + 058h], eax
lea edi, [ebx + 044h]
stosd
stosd
stosd
stosd
pop edi
pop esi
mov eax, ebx
pop ebx
ret 010h
.text ends
end
