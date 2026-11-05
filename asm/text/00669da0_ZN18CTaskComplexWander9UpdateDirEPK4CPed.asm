.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer14m_FrameCounterE:byte
extern unk_96f854:byte
public _ZN18CTaskComplexWander9UpdateDirEPK4CPed
public loc_669e39
public loc_669e3f
public loc_669e5b
public loc_669e5f
public loc_669e9e
public loc_669ea4
public loc_669ebb
public loc_669ec6
.text segment byte public use32 'CODE'
_ZN18CTaskComplexWander9UpdateDirEPK4CPed:
sub esp, 0Ch
push ebx
push esi
mov esi, ecx
db 066h,081h,07Eh,01Ch,0FFh,0FFh ; cmp word ptr [esi + 0x1c], 0xffff
mov bl, byte ptr [esi + 010h]
push edi
mov edi, dword ptr [esp + 01Ch]
mov byte ptr [esp + 0Ch], bl
je near ptr loc_669e5f
mov eax, dword ptr [esi + 01Ch]
movzx ecx, ax
mov edx, dword ptr [ecx*4 + unk_96f854]
test edx, edx
je near ptr loc_669e5f
movzx edx, ax
mov ecx, dword ptr [edx*4 + unk_96f854]
mov dword ptr [esp + 01Ch], eax
shr eax, 010h
imul eax, eax, 01Ch
add eax, ecx
je short loc_669e5f
mov al, byte ptr [eax + 018h]
and al, 0Fh
cmp al, 3
jb short loc_669e5f
mov eax, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
cmp eax, dword ptr [esi + 020h]
je short loc_669e5f
test byte ptr [esi + 024h], 1
je short loc_669e5f
mov dword ptr [esi + 020h], eax
movzx eax, word ptr [edi + 020h]
mov ecx, dword ptr ds:[_ZN6CTimer14m_FrameCounterE]
lea ecx, [ecx + ecx*2]
add eax, ecx
xor edx, edx
mov ecx, 064h
div ecx
cmp dl, 05Ah
jbe short loc_669e3f
mov dl, bl
add dl, 6
movzx eax, dl
and eax, 080000007h
jns short loc_669e39
dec eax
or eax, 0FFFFFFF8h
inc eax
loc_669e39:
mov byte ptr [esp + 0Ch], al
jmp short loc_669e5f
loc_669e3f:
cmp dl, 050h
jbe short loc_669e5f
mov cl, byte ptr [esp + 0Ch]
add cl, 0Ah
movzx edx, cl
and edx, 080000007h
jns short loc_669e5b
dec edx
or edx, 0FFFFFFF8h
inc edx
loc_669e5b:
mov byte ptr [esp + 0Ch], dl
loc_669e5f:
cmp byte ptr [esp + 0Ch], bl
je short loc_669ec6
mov eax, dword ptr [esi + 018h]
mov ecx, dword ptr [esi + 01Ch]
mov edx, dword ptr [esi]
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 010h], ecx
lea eax, [esp + 01Ch]
push eax
lea ecx, [esp + 014h]
push ecx
mov ecx, dword ptr [esp + 014h]
lea eax, [esp + 01Ch]
push eax
push ecx
push edi
mov ecx, esi
call dword ptr [edx + 038h]
mov dl, byte ptr [esp + 01Ch]
mov al, byte ptr [esi + 010h]
db 03Ah,0D0h ; cmp dl, al
mov cl, dl
ja short loc_669e9e
mov cl, al
loc_669e9e:
db 03Ah,0C8h ; cmp cl, al
jne short loc_669ea4
mov al, dl
loc_669ea4:
movzx edx, al
movzx eax, cl
sub eax, edx
add eax, 8
and eax, 080000007h
jns short loc_669ebb
dec eax
or eax, 0FFFFFFF8h
inc eax
loc_669ebb:
cmp al, 3
ja short loc_669ec6
mov cl, byte ptr [esp + 0Ch]
mov byte ptr [esi + 010h], cl
loc_669ec6:
pop edi
pop esi
pop ebx
add esp, 0Ch
ret 4
db 090h
.text ends
end
