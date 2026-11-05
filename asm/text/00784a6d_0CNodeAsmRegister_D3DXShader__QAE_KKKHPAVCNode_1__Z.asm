.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_781eb6:near
extern unk_87b0e0:byte
public ??0CNodeAsmRegister@D3DXShader@@QAE@KKKHPAVCNode@1@@Z
.text segment byte public use32 'CODE'
??0CNodeAsmRegister@D3DXShader@@QAE@KKKHPAVCNode@1@@Z:
push ebp
mov ebp, esp
push esi
push 012h
mov esi, ecx
call near ptr sub_781eb6
mov eax, dword ptr [ebp + 8]
mov dword ptr [esi + 010h], eax
mov eax, dword ptr [ebp + 0Ch]
mov dword ptr [esi + 014h], eax
mov eax, dword ptr [ebp + 010h]
mov dword ptr [esi + 018h], eax
mov eax, dword ptr [ebp + 014h]
mov dword ptr [esi + 01Ch], eax
mov eax, dword ptr [ebp + 018h]
mov dword ptr [esi + 028h], eax
mov dword ptr [esi], offset unk_87b0e0
mov dword ptr [esi + 020h], 0F0000h
mov dword ptr [esi + 024h], 0E40000h
mov eax, esi
pop esi
pop ebp
ret 014h
.text ends
end
