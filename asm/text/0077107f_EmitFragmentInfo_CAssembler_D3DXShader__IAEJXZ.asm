.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CCommentBlock@D3DXShader@@QAE@K@Z:near
extern ??1CCommentBlock@D3DXShader@@QAE@XZ:near
extern ?Add@CCommentBlock@D3DXShader@@QAEJPBXIKPAK@Z:near
extern ?Assure@CAssembler@D3DXShader@@IAEJI@Z:near
extern ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ:near
extern ?GetElements@CFragmentRegisterAllocator@D3DXShader@@QAEXPAPAVCRegisterEntryNode@2@@Z:near
extern ?SizeInDwords@CCommentBlock@D3DXShader@@QAEIXZ:near
extern ?WriteComment@CCommentBlock@D3DXShader@@QAEJPAKI@Z:near
extern ?compare@D3DXShader@@YAHPBX0@Z:near
extern ?s_szVersionString@CAssembler@D3DXShader@@1PBDB:byte
extern _ZdlPv:near
extern _Znwj:near
extern _memmove:near
extern _qsort:near
extern aFragmentInfoEx:byte
extern sub_783eaf:near
public ?EmitFragmentInfo@CAssembler@D3DXShader@@IAEJXZ
public loc_7710cd
public loc_771132
public loc_7711a4
public loc_7711dc
public loc_771261
public loc_77127e
public loc_77127f
.text segment byte public use32 'CODE'
?EmitFragmentInfo@CAssembler@D3DXShader@@IAEJXZ:
push ebp
mov ebp, esp
sub esp, 034h
push esi
push edi
mov esi, ecx
push 0464E4946h
lea ecx, [ebp - 020h]
xor edi, edi
call near ptr ??0CCommentBlock@D3DXShader@@QAE@K@Z
mov ecx, dword ptr [esi + 078h]
mov eax, dword ptr [ecx + 060h]
add eax, dword ptr [ecx + 05Ch]
and dword ptr [ebp - 010h], edi
and dword ptr [ebp - 4], edi
add eax, dword ptr [ecx + 058h]
je near ptr loc_77127f
shl eax, 2
push eax
call near ptr _Znwj
mov edi, eax
test edi, edi
pop ecx
mov dword ptr [ebp - 010h], edi
jne short loc_7710cd
mov edi, 08007000Eh
jmp near ptr loc_77127f
loc_7710cd:
mov ecx, dword ptr [esi + 078h]
push ebx
push edi
call near ptr ?GetElements@CFragmentRegisterAllocator@D3DXShader@@QAEXPAPAVCRegisterEntryNode@2@@Z
mov eax, dword ptr [esi + 078h]
mov ebx, dword ptr [eax + 060h]
lea ecx, [edi + ebx*4]
push ecx
lea ecx, [eax + 01Ch]
call near ptr ?GetElements@CFragmentRegisterAllocator@D3DXShader@@QAEXPAPAVCRegisterEntryNode@2@@Z
mov eax, dword ptr [esi + 078h]
add ebx, dword ptr [eax + 058h]
lea ecx, [edi + ebx*4]
push ecx
lea ecx, [eax + 038h]
call near ptr ?GetElements@CFragmentRegisterAllocator@D3DXShader@@QAEXPAPAVCRegisterEntryNode@2@@Z
mov eax, dword ptr [esi + 078h]
add ebx, dword ptr [eax + 05Ch]
push offset ?compare@D3DXShader@@YAHPBX0@Z
push 4
push ebx
push edi
call near ptr _qsort
lea eax, [ebx + ebx*4]
shl eax, 2
push eax
mov dword ptr [ebp - 0Ch], eax
call near ptr _Znwj
add esp, 014h
test eax, eax
mov dword ptr [ebp - 4], eax
jne short loc_771132
mov edi, 08007000Eh
jmp near ptr loc_77127e
loc_771132:
xor eax, eax
lea edi, [ebp - 034h]
stosd
stosd
stosd
stosd
push 014h
stosd
and dword ptr [ebp - 02Ch], 0
pop eax
push 0
push 1
push eax
mov dword ptr [ebp - 034h], eax
lea eax, [ebp - 034h]
push eax
lea ecx, [ebp - 020h]
mov dword ptr [ebp - 028h], ebx
call near ptr ?Add@CCommentBlock@D3DXShader@@QAEJPBXIKPAK@Z
mov edi, eax
test edi, edi
jl near ptr loc_77127e
mov ecx, dword ptr [ebp - 0Ch]
mov edi, dword ptr [ebp - 4]
mov edx, ecx
shr ecx, 2
xor eax, eax
rep stosd
mov ecx, edx
and ecx, 3
rep stosb
lea eax, [ebp - 024h]
push eax
push 1
push edx
push dword ptr [ebp - 4]
lea ecx, [ebp - 020h]
call near ptr ?Add@CCommentBlock@D3DXShader@@QAEJPBXIKPAK@Z
mov edi, eax
test edi, edi
jl near ptr loc_77127e
and dword ptr [ebp - 8], 0
test ebx, ebx
jbe short loc_7711dc
mov eax, dword ptr [ebp - 4]
mov dword ptr [ebp - 0Ch], eax
loc_7711a4:
mov ecx, dword ptr [ebp - 8]
mov eax, dword ptr [ebp - 010h]
mov eax, dword ptr [eax + ecx*4]
mov ecx, dword ptr [esi + 058h]
push dword ptr [ecx]
mov ecx, dword ptr [esi + 07Ch]
push dword ptr [eax + 4]
push dword ptr [eax]
lea eax, [ebp - 020h]
push dword ptr [ebp - 0Ch]
push eax
call near ptr sub_783eaf
mov edi, eax
test edi, edi
jl near ptr loc_77127e
inc dword ptr [ebp - 8]
add dword ptr [ebp - 0Ch], 014h
cmp dword ptr [ebp - 8], ebx
jb short loc_7711a4
loc_7711dc:
lea eax, [ebp - 030h]
push eax
push 5
push -1
push dword ptr ds:[?s_szVersionString@CAssembler@D3DXShader@@1PBDB]
lea ecx, [ebp - 020h]
call near ptr ?Add@CCommentBlock@D3DXShader@@QAEJPBXIKPAK@Z
mov edi, eax
test edi, edi
jl near ptr loc_77127e
lea ecx, [ebp - 020h]
call near ptr ?SizeInDwords@CCommentBlock@D3DXShader@@QAEIXZ
mov ebx, eax
cmp ebx, 08000h
ja short loc_771261
push ebx
mov ecx, esi
call near ptr ?Assure@CAssembler@D3DXShader@@IAEJI@Z
mov edi, eax
test edi, edi
jl short loc_77127e
mov ecx, dword ptr [esi + 05Ch]
mov eax, dword ptr [esi + 058h]
lea ecx, [ecx*4 - 4]
push ecx
lea ecx, [eax + 4]
push ecx
lea eax, [eax + ebx*4 + 4]
push eax
call near ptr _memmove
mov eax, dword ptr [esi + 058h]
add esp, 0Ch
push ebx
add eax, 4
push eax
lea ecx, [ebp - 020h]
call near ptr ?WriteComment@CCommentBlock@D3DXShader@@QAEJPAKI@Z
mov edi, eax
test edi, edi
jl short loc_77127e
add dword ptr [esi + 05Ch], ebx
mov eax, dword ptr [esi + 05Ch]
add dword ptr [esi + 068h], ebx
mov dword ptr [esi + 064h], eax
xor edi, edi
jmp short loc_77127e
loc_771261:
push offset aFragmentInfoEx
push 07EFh
lea eax, [esi + 010h]
push eax
push dword ptr [esi]
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 010h
mov edi, 080004005h
loc_77127e:
pop ebx
loc_77127f:
push dword ptr [ebp - 010h]
call near ptr _ZdlPv
push dword ptr [ebp - 4]
call near ptr _ZdlPv
pop ecx
pop ecx
lea ecx, [ebp - 020h]
call near ptr ??1CCommentBlock@D3DXShader@@QAE@XZ
mov eax, edi
pop edi
pop esi
leave
ret
.text ends
end
