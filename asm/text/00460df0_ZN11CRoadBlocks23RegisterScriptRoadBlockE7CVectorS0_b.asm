.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CRoadBlocks17aScriptRoadBlocksE:byte
extern unk_a43ac4:byte
extern unk_a43ad0:byte
extern unk_a43ad1:byte
extern unk_a43ad2:byte
extern unk_a43aec:byte
extern unk_a43cac:byte
public _ZN11CRoadBlocks23RegisterScriptRoadBlockE7CVectorS0_b
public loc_460df7
public loc_460e47
public loc_460e4a
public loc_460e4f
public loc_460e54
public loc_460e59
public loc_460e5e
public loc_460e63
public loc_460e66
public loc_460ebc
.text segment byte public use32 'CODE'
_ZN11CRoadBlocks23RegisterScriptRoadBlockE7CVectorS0_b:
xor ecx, ecx
mov eax, offset unk_a43aec
loc_460df7:
mov dl, byte ptr [eax - 01Ch]
test dl, dl
je near ptr loc_460e66
cmp byte ptr [eax], 0
je short loc_460e47
mov dl, byte ptr [eax + 01Ch]
test dl, dl
je short loc_460e4a
mov dl, byte ptr [eax + 038h]
test dl, dl
je short loc_460e4f
mov dl, byte ptr [eax + 054h]
test dl, dl
je short loc_460e54
mov dl, byte ptr [eax + 070h]
test dl, dl
je short loc_460e59
mov dl, byte ptr [eax + 08Ch]
test dl, dl
je short loc_460e5e
mov dl, byte ptr [eax + 0A8h]
test dl, dl
je short loc_460e63
add eax, 0E0h
add ecx, 8
cmp eax, offset unk_a43cac
jl short loc_460df7
ret
loc_460e47:
inc ecx
jmp short loc_460e66
loc_460e4a:
add ecx, 2
jmp short loc_460e66
loc_460e4f:
add ecx, 3
jmp short loc_460e66
loc_460e54:
add ecx, 4
jmp short loc_460e66
loc_460e59:
add ecx, 5
jmp short loc_460e66
loc_460e5e:
add ecx, 6
jmp short loc_460e66
loc_460e63:
add ecx, 7
loc_460e66:
cmp ecx, 010h
jge short loc_460ebc
mov edx, dword ptr [esp + 4]
mov eax, ecx
imul eax, eax, 01Ch
mov cl, 1
mov byte ptr [eax + unk_a43ad0], cl
mov byte ptr [eax + unk_a43ad1], cl
lea ecx, [eax + _ZN11CRoadBlocks17aScriptRoadBlocksE]
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 8]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 010h]
lea ecx, [eax + unk_a43ac4]
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 014h]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 018h]
mov dword ptr [ecx + 8], edx
mov cl, byte ptr [esp + 01Ch]
mov byte ptr [eax + unk_a43ad2], cl
loc_460ebc:
ret
db 090h,090h,090h
.text ends
end
