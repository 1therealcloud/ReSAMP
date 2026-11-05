.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z:near
extern _Znwj:near
extern aValue:byte
extern sub_78283c:near
extern sub_783021:near
extern sub_7832fe:near
extern sub_7931f4:near
public sub_794c10
public loc_794c7e
public loc_794c82
public loc_794c86
public loc_794c88
public loc_794caa
public loc_794cac
public loc_794cd1
public loc_794cd3
public loc_794cf8
public loc_794cfa
public loc_794d1f
public loc_794d21
public loc_794d25
public loc_794d2d
public loc_794d2f
public loc_794d37
.text segment byte public use32 'CODE'
sub_794c10:
push ecx
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 018h]
xor ebp, ebp
cmp edi, ebp
mov dword ptr [esp + 010h], ecx
je near ptr loc_794d2d
cmp dword ptr [edi + 4], 0Eh
jne near ptr loc_794d2d
mov eax, dword ptr [edi + 030h]
cmp eax, ebp
je near ptr loc_794d2d
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 010h]
cmp eax, 4
jb near ptr loc_794d2d
mov eax, dword ptr [edi + 030h]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 0Ch]
mov eax, dword ptr [eax]
mov ecx, 0FFFF0000h
and eax, ecx
cmp eax, 07FFE0000h
je short loc_794c86
cmp eax, 07FFF0000h
je short loc_794c82
cmp eax, 0FFFE0000h
je short loc_794c7e
cmp eax, ecx
jne near ptr loc_794d2d
push 019h
jmp short loc_794c88
loc_794c7e:
push 01Ah
jmp short loc_794c88
loc_794c82:
push 01Bh
jmp short loc_794c88
loc_794c86:
push 01Ch
loc_794c88:
pop ebx
push 050h
call near ptr _Znwj
cmp eax, ebp
pop ecx
je short loc_794caa
lea ecx, [edi + 010h]
push ecx
push 1
push ebp
push ebp
push ebp
push ebp
mov ecx, eax
call near ptr sub_783021
mov esi, eax
jmp short loc_794cac
loc_794caa:
xor esi, esi
loc_794cac:
cmp esi, ebp
je short loc_794d2d
push 024h
call near ptr _Znwj
cmp eax, ebp
pop ecx
je short loc_794cd1
push 0200h
push 1
push 1
push ebx
push 3
mov ecx, eax
call near ptr sub_78283c
jmp short loc_794cd3
loc_794cd1:
xor eax, eax
loc_794cd3:
cmp eax, ebp
mov dword ptr [esi + 010h], eax
je short loc_794d25
push 040h
call near ptr _Znwj
cmp eax, ebp
pop ecx
je short loc_794cf8
lea ecx, [edi + 010h]
push ecx
push dword ptr [edi + 030h]
mov ecx, eax
push 5
call near ptr sub_7832fe
jmp short loc_794cfa
loc_794cf8:
xor eax, eax
loc_794cfa:
cmp eax, ebp
mov dword ptr [esi + 020h], eax
je short loc_794d25
push 014h
call near ptr _Znwj
cmp eax, ebp
pop ecx
je short loc_794d1f
push offset aValue
push ebp
push dword ptr [esi + 020h]
mov ecx, eax
call near ptr ??0CNodeList@D3DXShader@@QAE@PAVCNode@1@0PBD@Z
jmp short loc_794d21
loc_794d1f:
xor eax, eax
loc_794d21:
cmp eax, ebp
jne short loc_794d37
loc_794d25:
mov eax, dword ptr [esi]
push 1
mov ecx, esi
call dword ptr [eax]
loc_794d2d:
xor eax, eax
loc_794d2f:
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret 4
loc_794d37:
mov ecx, dword ptr [esp + 010h]
push esi
mov dword ptr [esi + 020h], eax
call near ptr sub_7931f4
mov eax, esi
jmp short loc_794d2f
.text ends
end
