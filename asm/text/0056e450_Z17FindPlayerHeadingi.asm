.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN6CWorld7PlayersE:byte
extern unk_b7ce48:byte
public _Z17FindPlayerHeadingi
public loc_56e478
public loc_56e47c
public loc_56e48d
public loc_56e4bc
public loc_56e4df
public loc_56e4e1
public loc_56e4f5
public loc_56e4fb
public loc_56e515
.text segment byte public use32 'CODE'
_Z17FindPlayerHeadingi:
mov ecx, dword ptr [esp + 4]
mov edx, ecx
imul edx, edx, 0190h
mov eax, dword ptr [edx + unk_b7ce48]
test eax, eax
je short loc_56e47c
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_56e478
fld dword ptr [ecx + 010h]
fchs
fld dword ptr [ecx + 014h]
fpatan
ret
loc_56e478:
fld dword ptr [eax + 010h]
ret
loc_56e47c:
test ecx, ecx
push ebx
mov bl, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
push edi
mov eax, ecx
jge short loc_56e48d
movzx eax, bl
loc_56e48d:
imul eax, eax, 0190h
mov eax, dword ptr [eax + _ZN6CWorld7PlayersE]
test eax, eax
je short loc_56e4fb
test dword ptr [eax + 046Ch], 0100h
je short loc_56e4fb
mov edi, dword ptr [eax + 058Ch]
test edi, edi
je short loc_56e4fb
test ecx, ecx
mov eax, ecx
jge short loc_56e4bc
movzx eax, bl
loc_56e4bc:
imul eax, eax, 0190h
mov eax, dword ptr [eax + _ZN6CWorld7PlayersE]
test eax, eax
je short loc_56e4df
mov ecx, dword ptr [eax + 046Ch]
test ch, 1
je short loc_56e4df
mov eax, dword ptr [eax + 058Ch]
jmp short loc_56e4e1
loc_56e4df:
xor eax, eax
loc_56e4e1:
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_56e4f5
fld dword ptr [ecx + 010h]
pop edi
fchs
pop ebx
fld dword ptr [ecx + 014h]
fpatan
ret
loc_56e4f5:
fld dword ptr [eax + 010h]
pop edi
pop ebx
ret
loc_56e4fb:
mov edx, dword ptr [edx + _ZN6CWorld7PlayersE]
mov eax, dword ptr [edx + 014h]
test eax, eax
je short loc_56e515
fld dword ptr [eax + 010h]
pop edi
fchs
pop ebx
fld dword ptr [eax + 014h]
fpatan
ret
loc_56e515:
fld dword ptr [edx + 010h]
pop edi
pop ebx
ret
db 090h,090h,090h,090h,090h
.text ends
end
