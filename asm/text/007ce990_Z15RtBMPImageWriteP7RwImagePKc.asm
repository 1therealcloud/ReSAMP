.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _BMPWriteBits?:near
extern _RwEngineInstance:byte
extern _RwStreamWriteInt16:near
extern _RwStreamWriteInt32:near
extern _Z12RwStreamOpen12RwStreamType18RwStreamAccessTypePKv:near
extern _Z13RwStreamCloseP8RwStreamPv:near
extern _Z13RwStreamWriteP8RwStreamPKvj:near
public _Z15RtBMPImageWriteP7RwImagePKc
public loc_7ce9c5
public loc_7ce9ff
public loc_7cea01
public loc_7cea64
public loc_7cea66
public loc_7ceb70
public loc_7ceb74
public loc_7cebad
public loc_7cebd0
public loc_7cebf5
public loc_7cec09
public loc_7cec2f
.text segment byte public use32 'CODE'
_Z15RtBMPImageWriteP7RwImagePKc:
mov eax, dword ptr [esp + 8]
sub esp, 030h
push ebx
push esi
push eax
push 2
push 2
call near ptr _Z12RwStreamOpen12RwStreamType18RwStreamAccessTypePKv
mov esi, eax
xor ebx, ebx
add esp, 0Ch
cmp esi, ebx
je near ptr loc_7cec2f
push ebp
mov ebp, dword ptr [esp + 040h]
push edi
mov edi, 018h
cmp dword ptr [ebp + 018h], ebx
je short loc_7ce9c5
mov edi, dword ptr [ebp + 0Ch]
loc_7ce9c5:
lea ecx, [esp + 048h]
push 1
push ecx
push esi
mov byte ptr [esp + 054h], 042h
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
lea edx, [esp + 050h]
push 1
push edx
push esi
mov byte ptr [esp + 05Ch], 04Dh
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
add esp, 018h
cmp edi, 8
ja short loc_7ce9ff
mov eax, 1
mov ecx, edi
shl eax, cl
shl eax, 2
jmp short loc_7cea01
loc_7ce9ff:
xor eax, eax
loc_7cea01:
mov ecx, dword ptr [ebp + 4]
push 4
imul ecx, edi
add ecx, 01Fh
shr ecx, 3
and ecx, 01FFFFFFCh
imul ecx, dword ptr [ebp + 8]
lea edx, [ecx + eax*1 + 036h]
lea eax, [esp + 014h]
push eax
push esi
mov dword ptr [esp + 01Ch], edx
call near ptr _RwStreamWriteInt32
lea ecx, [esp + 020h]
push 2
push ecx
push esi
mov dword ptr [esp + 02Ch], ebx
call near ptr _RwStreamWriteInt16
lea edx, [esp + 030h]
push 2
push edx
push esi
mov dword ptr [esp + 03Ch], ebx
call near ptr _RwStreamWriteInt16
add esp, 024h
cmp edi, 8
ja short loc_7cea64
mov eax, 1
mov ecx, edi
shl eax, cl
shl eax, 2
jmp short loc_7cea66
loc_7cea64:
xor eax, eax
loc_7cea66:
add eax, 036h
push 4
mov dword ptr [esp + 020h], eax
lea eax, [esp + 020h]
push eax
push esi
call near ptr _RwStreamWriteInt32
lea ecx, [esp + 028h]
push 4
push ecx
push esi
mov dword ptr [esp + 034h], 028h
call near ptr _RwStreamWriteInt32
mov edx, dword ptr [ebp + 4]
lea eax, [esp + 030h]
push 4
push eax
push esi
mov dword ptr [esp + 03Ch], edx
call near ptr _RwStreamWriteInt32
mov ecx, dword ptr [ebp + 8]
lea edx, [esp + 038h]
push 4
push edx
push esi
mov dword ptr [esp + 044h], ecx
call near ptr _RwStreamWriteInt32
lea eax, [esp + 040h]
push 2
push eax
push esi
mov dword ptr [esp + 04Ch], 1
call near ptr _RwStreamWriteInt16
lea ecx, [esp + 05Ch]
push 2
push ecx
push esi
mov dword ptr [esp + 068h], edi
call near ptr _RwStreamWriteInt16
add esp, 048h
lea edx, [esp + 024h]
mov dword ptr [esp + 024h], ebx
push 4
push edx
push esi
call near ptr _RwStreamWriteInt32
lea eax, [esp + 034h]
push 4
push eax
push esi
mov dword ptr [esp + 040h], ebx
call near ptr _RwStreamWriteInt32
lea ecx, [esp + 044h]
push 4
push ecx
push esi
mov dword ptr [esp + 050h], ebx
call near ptr _RwStreamWriteInt32
lea edx, [esp + 054h]
push 4
push edx
push esi
mov dword ptr [esp + 060h], ebx
call near ptr _RwStreamWriteInt32
add esp, 030h
cmp edi, 8
push 4
ja short loc_7cebad
mov eax, dword ptr [ebp + 018h]
mov ebx, 1
mov ecx, edi
mov dword ptr [esp + 048h], eax
shl ebx, cl
lea ecx, [esp + 038h]
push ecx
push esi
mov dword ptr [esp + 040h], ebx
call near ptr _RwStreamWriteInt32
lea edx, [esp + 044h]
push 4
push edx
push esi
mov dword ptr [esp + 050h], ebx
call near ptr _RwStreamWriteInt32
add esp, 018h
test ebx, ebx
jle short loc_7cebd0
mov eax, dword ptr [esp + 044h]
inc eax
mov dword ptr [esp + 044h], eax
jmp short loc_7ceb74
loc_7ceb70:
mov eax, dword ptr [esp + 044h]
loc_7ceb74:
mov cl, byte ptr [eax + 1]
push 4
mov byte ptr [esp + 04Ch], cl
mov dl, byte ptr [eax]
lea ecx, [esp + 04Ch]
mov byte ptr [esp + 04Dh], dl
mov al, byte ptr [eax - 1]
push ecx
push esi
mov byte ptr [esp + 056h], al
mov byte ptr [esp + 057h], 0FFh
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
mov ecx, dword ptr [esp + 050h]
add esp, 0Ch
add ecx, 4
dec ebx
mov dword ptr [esp + 044h], ecx
jne short loc_7ceb70
jmp short loc_7cebd0
loc_7cebad:
lea edx, [esp + 048h]
mov dword ptr [esp + 048h], ebx
push edx
push esi
call near ptr _RwStreamWriteInt32
lea eax, [esp + 048h]
push 4
push eax
push esi
mov dword ptr [esp + 054h], ebx
call near ptr _RwStreamWriteInt32
add esp, 018h
loc_7cebd0:
mov eax, dword ptr [ebp + 4]
mov edx, dword ptr ds:[_RwEngineInstance]
push 010000h
lea ecx, [eax + eax*2]
push ecx
call dword ptr [edx + 0134h]
mov ebx, dword ptr [ebp + 8]
add esp, 8
dec ebx
mov dword ptr [esp + 048h], eax
js short loc_7cec09
loc_7cebf5:
mov eax, dword ptr [esp + 048h]
push eax
push edi
push ebx
push ebp
push esi
call near ptr _BMPWriteBits?
add esp, 014h
dec ebx
jns short loc_7cebf5
loc_7cec09:
mov ecx, dword ptr [esp + 048h]
mov edx, dword ptr ds:[_RwEngineInstance]
push ecx
call dword ptr [edx + 0138h]
push 0
push esi
call near ptr _Z13RwStreamCloseP8RwStreamPv
add esp, 0Ch
mov eax, ebp
pop edi
pop ebp
pop esi
pop ebx
add esp, 030h
ret
loc_7cec2f:
pop esi
xor eax, eax
pop ebx
add esp, 030h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
