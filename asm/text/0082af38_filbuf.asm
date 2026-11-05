.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __getbuf:near
extern __read:near
extern unk_8e3450:byte
extern unk_c9c300:byte
public __filbuf
public loc_82af5f
public loc_82af74
public loc_82af79
public loc_82afbe
public loc_82afc3
public loc_82afd8
public loc_82aff5
public loc_82b003
public loc_82b014
.text segment byte public use32 'CODE'
__filbuf:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi + 0Ch]
test al, 083h
je near ptr loc_82b014
test al, 040h
jne near ptr loc_82b014
test al, 2
je short loc_82af5f
or eax, 020h
mov dword ptr [esi + 0Ch], eax
jmp near ptr loc_82b014
loc_82af5f:
or eax, 1
test ax, 010Ch
mov dword ptr [esi + 0Ch], eax
jne short loc_82af74
push esi
call near ptr __getbuf
pop ecx
jmp short loc_82af79
loc_82af74:
mov eax, dword ptr [esi + 8]
mov dword ptr [esi], eax
loc_82af79:
push dword ptr [esi + 018h]
push dword ptr [esi + 8]
push dword ptr [esi + 010h]
call near ptr __read
add esp, 0Ch
test eax, eax
mov dword ptr [esi + 4], eax
je short loc_82b003
cmp eax, -1
je short loc_82b003
mov edx, dword ptr [esi + 0Ch]
test dl, 082h
jne short loc_82afd8
mov ecx, dword ptr [esi + 010h]
cmp ecx, -1
push edi
je short loc_82afbe
mov edi, ecx
sar edi, 5
mov edi, dword ptr [edi*4 + unk_c9c300]
and ecx, 01Fh
lea ecx, [ecx + ecx*8]
lea edi, [edi + ecx*4]
jmp short loc_82afc3
loc_82afbe:
mov edi, offset unk_8e3450
loc_82afc3:
mov cl, byte ptr [edi + 4]
and cl, 082h
cmp cl, 082h
pop edi
jne short loc_82afd8
or edx, 02000h
mov dword ptr [esi + 0Ch], edx
loc_82afd8:
cmp dword ptr [esi + 018h], 0200h
jne short loc_82aff5
mov ecx, dword ptr [esi + 0Ch]
test cl, 8
je short loc_82aff5
test ch, 4
jne short loc_82aff5
mov dword ptr [esi + 018h], 01000h
loc_82aff5:
mov ecx, dword ptr [esi]
dec eax
mov dword ptr [esi + 4], eax
movzx eax, byte ptr [ecx]
inc ecx
mov dword ptr [esi], ecx
pop esi
ret
loc_82b003:
neg eax
sbb eax, eax
and eax, 010h
add eax, 010h
or dword ptr [esi + 0Ch], eax
and dword ptr [esi + 4], 0
loc_82b014:
or eax, 0FFFFFFFFh
pop esi
ret
.text ends
end
