.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?Add@CCommentBlock@D3DXShader@@QAEJPBXIKPAK@Z:near
extern ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ:near
extern _D3DXGetTargetDescByName@12:near
extern _isdigit:near
extern _tolower:near
extern aB_:byte
extern aC_:byte
extern aConstantVariab:byte
extern aI_:byte
extern atoi:near
extern sub_783c43:near
extern sub_783df1:near
extern sub_79665b:near
extern sub_7af4cf:near
public sub_783eaf
public loc_783f37
public loc_783fa7
public loc_783fbe
public loc_783fc1
public loc_783fcc
public loc_783fcf
public loc_784003
public loc_78401b
public loc_784032
public loc_78404b
public loc_784063
public loc_784093
public loc_784094
public loc_7840e3
public loc_7840ed
public loc_7840fa
public loc_78410d
public loc_784124
public loc_78413c
public loc_784164
public loc_784179
public loc_784189
.text segment byte public use32 'CODE'
sub_783eaf:
push ebp
mov ebp, esp
sub esp, 05Ch
or byte ptr [ebp + 01Bh], 080h
push ebx
push esi
mov eax, offset aC_
mov ax, word ptr [eax]
push edi
mov edi, dword ptr [ebp + 010h]
xor ebx, ebx
cmp ax, word ptr [edi]
mov dword ptr [ebp - 01Ch], ecx
mov dword ptr [ebp - 4], ebx
je short loc_783f37
mov eax, offset aB_
mov ax, word ptr [eax]
cmp ax, word ptr [edi]
je short loc_783f37
mov eax, offset aI_
mov ax, word ptr [eax]
cmp ax, word ptr [edi]
je short loc_783f37
mov esi, dword ptr [ebp + 0Ch]
mov ecx, dword ptr [ebp + 8]
lea eax, [esi + 0Ch]
push eax
push 6
xor edi, edi
inc edi
push 010h
lea eax, [ebp - 03Ch]
push eax
mov word ptr [ebp - 03Ch], di
mov word ptr [ebp - 03Ah], 3
mov word ptr [ebp - 038h], di
mov word ptr [ebp - 036h], 4
mov word ptr [ebp - 034h], di
mov word ptr [ebp - 032h], bx
mov dword ptr [ebp - 030h], ebx
call near ptr ?Add@CCommentBlock@D3DXShader@@QAEJPBXIKPAK@Z
cmp eax, ebx
jl near ptr loc_784189
mov dword ptr [ebp - 0Ch], edi
jmp near ptr loc_78413c
loc_783f37:
push ebx
lea eax, [edi + 2]
mov dword ptr [ebp - 018h], eax
mov dword ptr [ebp - 054h], eax
lea eax, [ebp - 4]
push eax
push 2
push dword ptr [ecx + 4]
mov ecx, dword ptr [ecx]
push ebx
push ebx
lea eax, [ebp - 05Ch]
push eax
push 1
mov dword ptr [ebp - 05Ch], 0Ah
mov dword ptr [ebp - 04Ch], ebx
mov dword ptr [ebp - 048h], ebx
call near ptr sub_79665b
lea eax, [ebp - 020h]
push eax
lea eax, [ebp - 0Ch]
push eax
mov eax, dword ptr [ebp - 4]
push dword ptr [eax + 020h]
call near ptr sub_783c43
cmp eax, ebx
jl near ptr loc_784189
mov eax, dword ptr [ebp - 4]
cmp dword ptr [eax + 030h], ebx
mov esi, dword ptr [ebp + 0Ch]
je near ptr loc_7840ed
mov eax, dword ptr [eax + 030h]
cmp eax, ebx
mov dword ptr [ebp + 0Ch], ebx
mov dword ptr [ebp - 010h], ebx
mov dword ptr [ebp - 014h], ebx
mov dword ptr [ebp - 8], eax
je near ptr loc_78404b
loc_783fa7:
mov eax, dword ptr [ebp - 8]
mov eax, dword ptr [eax + 8]
cmp dword ptr [eax + 4], 010h
jne short loc_784032
mov ecx, dword ptr [eax + 010h]
cmp ecx, ebx
jne short loc_783fbe
xor ecx, ecx
jmp short loc_783fc1
loc_783fbe:
mov ecx, dword ptr [ecx + 018h]
loc_783fc1:
mov eax, dword ptr [eax + 014h]
cmp eax, ebx
jne short loc_783fcc
xor edi, edi
jmp short loc_783fcf
loc_783fcc:
mov edi, dword ptr [eax + 018h]
loc_783fcf:
cmp ecx, ebx
je short loc_78401b
lea eax, [ebp - 02Ch]
push eax
push ebx
push ecx
call near ptr _D3DXGetTargetDescByName@12
test eax, eax
jl short loc_784032
movsx eax, byte ptr [edi]
push eax
call near ptr _tolower
pop ecx
mov ecx, dword ptr [ebp + 010h]
movsx ecx, byte ptr [ecx]
cmp eax, ecx
jne short loc_784032
mov eax, dword ptr [ebp - 028h]
cmp dword ptr [ebp + 018h], eax
jne short loc_784003
mov dword ptr [ebp + 0Ch], edi
jmp short loc_784032
loc_784003:
mov ecx, eax
xor ecx, dword ptr [ebp + 018h]
test ecx, 0FFFF0000h
jne short loc_784032
test ax, 0FFFFh
jne short loc_784032
mov dword ptr [ebp - 010h], edi
jmp short loc_784032
loc_78401b:
movsx eax, byte ptr [edi]
push eax
call near ptr _tolower
pop ecx
mov ecx, dword ptr [ebp + 010h]
movsx ecx, byte ptr [ecx]
cmp eax, ecx
jne short loc_784032
mov dword ptr [ebp - 014h], edi
loc_784032:
mov eax, dword ptr [ebp - 8]
mov eax, dword ptr [eax + 0Ch]
cmp eax, ebx
mov dword ptr [ebp - 8], eax
jne near ptr loc_783fa7
cmp dword ptr [ebp + 0Ch], ebx
mov edi, dword ptr [ebp + 010h]
jne short loc_784063
loc_78404b:
mov eax, dword ptr [ebp - 010h]
cmp eax, ebx
mov dword ptr [ebp + 0Ch], eax
jne short loc_784063
mov eax, dword ptr [ebp - 014h]
cmp eax, ebx
mov dword ptr [ebp + 0Ch], eax
je near ptr loc_7840ed
loc_784063:
mov eax, dword ptr [ebp + 0Ch]
movsx eax, byte ptr [eax]
push eax
call near ptr _tolower
pop ecx
movsx ecx, byte ptr [edi]
cmp ecx, eax
jne short loc_7840ed
mov edi, dword ptr [ebp + 0Ch]
lea eax, [edi + 1]
mov dword ptr [ebp + 018h], eax
movsx eax, byte ptr [eax]
push eax
call near ptr _isdigit
test eax, eax
pop ecx
je short loc_7840ed
add edi, 2
jmp short loc_784094
loc_784093:
inc edi
loc_784094:
movsx eax, byte ptr [edi]
push eax
call near ptr _isdigit
test eax, eax
pop ecx
jne short loc_784093
cmp byte ptr [edi], bl
jne short loc_7840ed
push dword ptr [ebp + 018h]
call near ptr atoi
cmp eax, 01FFFh
pop ecx
jbe short loc_7840e3
push eax
push dword ptr [ebp - 018h]
mov eax, dword ptr [ebp - 01Ch]
mov eax, dword ptr [eax]
mov eax, dword ptr [eax + 4]
push offset aConstantVariab
push 0B56h
add eax, 4
push ebx
push eax
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 018h
mov eax, 080004005h
jmp near ptr loc_784189
loc_7840e3:
shl eax, 2
or eax, 2
or word ptr [esi + 0Ah], ax
loc_7840ed:
mov ecx, dword ptr [ebp - 4]
test byte ptr [ecx + 01Ch], 2
je short loc_7840fa
or byte ptr [esi + 0Ah], 1
loc_7840fa:
mov eax, dword ptr [ecx + 028h]
cmp eax, ebx
jne short loc_78410d
cmp dword ptr [ecx + 024h], ebx
je short loc_784124
cmp eax, ebx
jne short loc_78410d
mov eax, dword ptr [ecx + 024h]
loc_78410d:
lea ecx, [esi + 010h]
push ecx
push eax
push dword ptr [ebp - 020h]
push dword ptr [ebp - 0Ch]
push dword ptr [ebp + 8]
call near ptr sub_783df1
cmp eax, ebx
jl short loc_784189
loc_784124:
lea eax, [esi + 0Ch]
push eax
mov eax, dword ptr [ebp - 4]
push 1
push dword ptr [eax + 020h]
push dword ptr [ebp + 8]
call near ptr sub_7af4cf
cmp eax, ebx
jl short loc_784189
loc_78413c:
mov edi, dword ptr [ebp + 010h]
mov ecx, dword ptr [ebp + 8]
push esi
push 7
push -1
push edi
call near ptr ?Add@CCommentBlock@D3DXShader@@QAEJPBXIKPAK@Z
cmp eax, ebx
jl short loc_784189
mov ecx, offset aB_
mov cx, word ptr [ecx]
cmp cx, word ptr [edi]
jne short loc_784164
mov word ptr [esi + 4], bx
jmp short loc_784179
loc_784164:
mov ecx, offset aI_
mov cx, word ptr [ecx]
xor edx, edx
cmp cx, word ptr [edi]
setne dl
inc edx
mov word ptr [esi + 4], dx
loc_784179:
mov cx, word ptr [ebp + 014h]
mov word ptr [esi + 6], cx
mov cx, word ptr [ebp - 0Ch]
mov word ptr [esi + 8], cx
loc_784189:
pop edi
pop esi
pop ebx
leave
ret 014h
.text ends
end
