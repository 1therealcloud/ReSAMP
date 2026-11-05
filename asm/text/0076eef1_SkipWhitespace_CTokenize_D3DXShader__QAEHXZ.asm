.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ:near
extern ?SkipToEOL@CTokenize@D3DXShader@@QAEHXZ:near
extern _isspace:near
extern aCommentContinu:byte
public ?SkipWhitespace@CTokenize@D3DXShader@@QAEHXZ
public loc_76ef08
public loc_76ef23
public loc_76ef38
public loc_76ef42
public loc_76ef5f
public loc_76ef8f
public loc_76ef98
public loc_76efa3
public loc_76efc0
public loc_76efd5
public loc_76efdd
public loc_76efe5
public loc_76eff2
public loc_76f00d
public loc_76f00f
public loc_76f01a
public loc_76f01b
.text segment byte public use32 'CODE'
?SkipWhitespace@CTokenize@D3DXShader@@QAEHXZ:
push ebp
mov ebp, esp
push ecx
and dword ptr [ebp - 4], 0
push esi
mov esi, ecx
mov eax, dword ptr [esi]
cmp eax, dword ptr [esi + 4]
jae near ptr loc_76f01b
push edi
loc_76ef08:
mov eax, dword ptr [esi]
mov dl, byte ptr [eax]
cmp dl, 0Ah
jne short loc_76ef23
inc eax
inc dword ptr [esi + 01Ch]
mov dword ptr [esi], eax
mov dword ptr [ebp - 4], 1
jmp near ptr loc_76f00f
loc_76ef23:
cmp dl, 05Ch
jne short loc_76ef5f
lea ecx, [eax + 1]
cmp ecx, dword ptr [esi + 4]
jae short loc_76ef42
cmp byte ptr [ecx], 0Ah
jne short loc_76ef42
add eax, 2
loc_76ef38:
inc dword ptr [esi + 01Ch]
mov dword ptr [esi], eax
jmp near ptr loc_76f00f
loc_76ef42:
cmp dl, 05Ch
jne short loc_76ef5f
lea ecx, [eax + 2]
cmp ecx, dword ptr [esi + 4]
jae short loc_76ef5f
cmp byte ptr [eax + 1], 0Dh
jne short loc_76ef5f
cmp byte ptr [ecx], 0Ah
jne short loc_76ef5f
add eax, 3
jmp short loc_76ef38
loc_76ef5f:
movsx eax, dl
push eax
call near ptr _isspace
test eax, eax
pop ecx
jne near ptr loc_76f00d
mov eax, dword ptr [esi]
mov dl, byte ptr [eax]
cmp dl, 0Dh
je near ptr loc_76f00d
cmp dl, 02Fh
jne short loc_76ef98
lea ecx, [eax + 1]
cmp ecx, dword ptr [esi + 4]
jae short loc_76ef98
cmp byte ptr [ecx], dl
jne short loc_76ef98
loc_76ef8f:
mov ecx, esi
call near ptr ?SkipToEOL@CTokenize@D3DXShader@@QAEHXZ
jmp short loc_76f00f
loc_76ef98:
test byte ptr [esi + 028h], 2
je short loc_76efa3
cmp dl, 03Bh
je short loc_76ef8f
loc_76efa3:
cmp dl, 02Fh
jne short loc_76f01a
mov edi, dword ptr [esi + 4]
lea ecx, [eax + 1]
cmp ecx, edi
jae short loc_76f01a
cmp byte ptr [ecx], 02Ah
jne short loc_76f01a
add eax, 2
cmp eax, edi
mov dword ptr [esi], eax
jae short loc_76efe5
loc_76efc0:
mov eax, dword ptr [esi]
mov dl, byte ptr [eax]
cmp dl, 02Ah
jne short loc_76efd5
lea ecx, [eax + 1]
cmp ecx, edi
jae short loc_76efd5
cmp byte ptr [ecx], 02Fh
je short loc_76efe5
loc_76efd5:
cmp dl, 0Ah
jne short loc_76efdd
inc dword ptr [esi + 01Ch]
loc_76efdd:
inc eax
mov dword ptr [esi], eax
cmp eax, dword ptr [esi + 4]
jb short loc_76efc0
loc_76efe5:
mov eax, dword ptr [esi]
cmp eax, edi
jae short loc_76eff2
add eax, 2
mov dword ptr [esi], eax
jmp short loc_76f00f
loc_76eff2:
push offset aCommentContinu
push 03E9h
lea eax, [esi + 8]
push eax
push dword ptr [esi + 030h]
call near ptr ?Error@CTErrors@D3DXShader@@QAAJPAUD3DXTOKEN@2@IPBDZZ
add esp, 010h
jmp short loc_76f00f
loc_76f00d:
inc dword ptr [esi]
loc_76f00f:
mov eax, dword ptr [esi]
cmp eax, dword ptr [esi + 4]
jb near ptr loc_76ef08
loc_76f01a:
pop edi
loc_76f01b:
mov eax, dword ptr [ebp - 4]
pop esi
leave
ret
.text ends
end
