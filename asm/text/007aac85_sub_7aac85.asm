.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?Add@CCommentBlock@D3DXShader@@QAEJPBXIKPAK@Z:near
extern ?AddElement@CFragmentRegisterAllocator@D3DXShader@@QAEJPBDII@:near
extern ?GetElements@CFragmentRegisterAllocator@D3DXShader@@QAEXPAPAVCRegisterEntryNode@2@@Z:near
extern ?compare@D3DXShader@@YAHPBX0@Z:near
extern _ZdlPv:near
extern _Znwj:near
extern _qsort:near
extern aR_IntD:byte
extern sprintf:near
public sub_7aac85
public loc_7aaca6
public loc_7aacde
public loc_7aacea
public loc_7aad1e
public loc_7aad9c
public loc_7aad9f
public loc_7aae01
public loc_7aae26
public loc_7aae2a
public loc_7aae2b
public loc_7aae37
.text segment byte public use32 'CODE'
sub_7aac85:
push ebp
mov ebp, esp
sub esp, 038h
push esi
push edi
xor edi, edi
mov esi, ecx
cmp dword ptr [esi + 0ECh], edi
mov dword ptr [ebp - 4], edi
mov dword ptr [ebp - 8], edi
jne short loc_7aaca6
xor eax, eax
jmp near ptr loc_7aae37
loc_7aaca6:
mov eax, dword ptr [esi + 0128h]
add eax, dword ptr [esi + 0148h]
add eax, dword ptr [esi + 014Ch]
je near ptr loc_7aae2b
shl eax, 2
push ebx
push eax
call near ptr _Znwj
mov ebx, eax
cmp ebx, edi
pop ecx
mov dword ptr [ebp - 8], ebx
jne short loc_7aacde
mov dword ptr [ebp - 4], 08007000Eh
jmp near ptr loc_7aae2a
loc_7aacde:
cmp dword ptr [esi + 070h], 0
jbe short loc_7aad1e
lea ebx, [esi + 010Ch]
loc_7aacea:
push edi
lea eax, [ebp - 038h]
push offset aR_IntD
push eax
call near ptr sprintf
add esp, 0Ch
push 1
push edi
lea eax, [ebp - 038h]
push eax
mov ecx, ebx
call near ptr ?AddElement@CFragmentRegisterAllocator@D3DXShader@@QAEJPBDII@
test eax, eax
mov dword ptr [ebp - 4], eax
jl near ptr loc_7aae2a
inc edi
cmp edi, dword ptr [esi + 070h]
jb short loc_7aacea
mov ebx, dword ptr [ebp - 8]
loc_7aad1e:
push ebx
lea ecx, [esi + 010Ch]
call near ptr ?GetElements@CFragmentRegisterAllocator@D3DXShader@@QAEXPAPAVCRegisterEntryNode@2@@Z
mov edi, dword ptr [esi + 0128h]
add edi, dword ptr [esi + 014Ch]
lea ecx, [esi + 012Ch]
lea eax, [ebx + edi*4]
push eax
call near ptr ?GetElements@CFragmentRegisterAllocator@D3DXShader@@QAEXPAPAVCRegisterEntryNode@2@@Z
add edi, dword ptr [esi + 0148h]
push offset ?compare@D3DXShader@@YAHPBX0@Z
push 4
push edi
push ebx
call near ptr _qsort
mov eax, dword ptr [ebp + 010h]
mov edx, dword ptr [ebp + 0Ch]
xor ecx, ecx
add esp, 010h
cmp edi, ecx
lea eax, [eax + eax*4]
mov word ptr [ebp - 018h], 1
mov word ptr [ebp - 016h], 3
mov word ptr [ebp - 014h], 1
mov word ptr [ebp - 012h], 4
mov word ptr [ebp - 010h], 1
mov word ptr [ebp - 0Eh], cx
mov dword ptr [ebp - 0Ch], ecx
lea esi, [edx + eax*4]
mov dword ptr [ebp + 010h], ecx
jbe near ptr loc_7aae26
jmp short loc_7aad9f
loc_7aad9c:
mov ebx, dword ptr [ebp - 8]
loc_7aad9f:
mov eax, dword ptr [ebp + 010h]
mov ecx, dword ptr [ebp + 8]
push esi
push 7
lea ebx, [ebx + eax*4]
mov eax, dword ptr [ebx]
push -1
push dword ptr [eax]
call near ptr ?Add@CCommentBlock@D3DXShader@@QAEJPBXIKPAK@Z
test eax, eax
mov dword ptr [ebp - 4], eax
jl short loc_7aae2a
mov ecx, dword ptr [ebp + 8]
lea eax, [esi + 0Ch]
push eax
push 6
push 010h
lea eax, [ebp - 018h]
push eax
call near ptr ?Add@CCommentBlock@D3DXShader@@QAEJPBXIKPAK@Z
test eax, eax
mov dword ptr [ebp - 4], eax
jl short loc_7aae2a
mov eax, dword ptr [ebx]
cmp dword ptr [eax + 0Ch], 0
je short loc_7aae01
or byte ptr [esi + 0Ah], 1
mov ecx, dword ptr [ebp + 8]
lea eax, [esi + 010h]
push eax
mov eax, dword ptr [ebx]
push 7
push 010h
add eax, 010h
push eax
call near ptr ?Add@CCommentBlock@D3DXShader@@QAEJPBXIKPAK@Z
test eax, eax
mov dword ptr [ebp - 4], eax
jl short loc_7aae2a
loc_7aae01:
inc dword ptr [ebp + 010h]
mov word ptr [esi + 4], 2
mov eax, dword ptr [ebx]
mov ax, word ptr [eax + 4]
mov word ptr [esi + 6], ax
mov word ptr [esi + 8], 1
add esi, 014h
cmp dword ptr [ebp + 010h], edi
jb near ptr loc_7aad9c
loc_7aae26:
and dword ptr [ebp - 4], 0
loc_7aae2a:
pop ebx
loc_7aae2b:
push dword ptr [ebp - 8]
call near ptr _ZdlPv
mov eax, dword ptr [ebp - 4]
pop ecx
loc_7aae37:
pop edi
pop esi
leave
ret 0Ch
.text ends
end
