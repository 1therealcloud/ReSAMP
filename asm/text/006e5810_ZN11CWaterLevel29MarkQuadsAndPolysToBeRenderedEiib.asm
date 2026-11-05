.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWaterLevel12m_aTrianglesE:byte
extern _ZN11CWaterLevel8m_aQuadsE:byte
extern unk_858f4c:byte
extern unk_c215f8:byte
extern unk_c21b70:byte
extern unk_c21c98:byte
extern unk_c2285a:byte
extern unk_c22914:byte
public _ZN11CWaterLevel29MarkQuadsAndPolysToBeRenderedEiib
public loc_6e583c
public loc_6e5878
public loc_6e587a
public loc_6e5890
public loc_6e58cc
public loc_6e58ce
public loc_6e58e4
public loc_6e58eb
public loc_6e58ef
public loc_6e5910
public loc_6e595a
public loc_6e595c
public loc_6e596c
public loc_6e59a4
public loc_6e59a6
public loc_6e59b4
public loc_6e59c6
public loc_6e59c8
.text segment byte public use32 'CODE'
_ZN11CWaterLevel29MarkQuadsAndPolysToBeRenderedEiib:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
lea eax, [eax + eax*2]
lea edx, [ecx + eax*4]
movzx eax, word ptr [edx*2 + unk_c21b70]
mov ecx, eax
shr ecx, 0Eh
cmp ecx, 3
push ebx
db 0Fh,087h,0B6h,00h,00h,00h ; ja 0x6e58eb
db 0FFh,024h,08Dh,0C8h,059h,06Eh,00h ; jmp dword ptr [ecx*4 + 0x6e59c8]
loc_6e583c:
and eax, 03FFFh
lea ecx, [eax + eax*4]
shl ecx, 1
mov dx, word ptr [ecx + unk_c21c98]
test dl, 2
jne near ptr loc_6e59c6
movsx eax, word ptr [ecx + _ZN11CWaterLevel8m_aQuadsE]
lea eax, [eax + eax*4]
fld dword ptr [eax*4 + unk_c22914]
fcomp dword ptr ds:[unk_858f4c]
fnstsw ax
test ah, 041h
jne short loc_6e5878
mov al, 1
jmp short loc_6e587a
loc_6e5878:
xor al, al
loc_6e587a:
cmp byte ptr [esp + 010h], al
jne near ptr loc_6e59c6
or edx, 1
mov word ptr [ecx + unk_c21c98], dx
pop ebx
ret
loc_6e5890:
and eax, 03FFFh
shl eax, 3
mov edx, eax
mov cx, word ptr [edx + unk_c2285a]
test cl, 2
jne near ptr loc_6e59c6
movsx eax, word ptr [edx + _ZN11CWaterLevel12m_aTrianglesE]
lea eax, [eax + eax*4]
fld dword ptr [eax*4 + unk_c22914]
fcomp dword ptr ds:[unk_858f4c]
fnstsw ax
test ah, 041h
jne short loc_6e58cc
mov al, 1
jmp short loc_6e58ce
loc_6e58cc:
xor al, al
loc_6e58ce:
cmp byte ptr [esp + 010h], al
jne near ptr loc_6e59c6
or ecx, 1
mov word ptr [edx + unk_c2285a], cx
pop ebx
ret
loc_6e58e4:
and eax, 03FFFh
jmp short loc_6e58ef
loc_6e58eb:
mov eax, dword ptr [esp + 8]
loc_6e58ef:
lea ecx, [eax*2 + unk_c215f8]
mov ax, word ptr [ecx]
test ah, 0C0h
je near ptr loc_6e59c6
mov bl, byte ptr [esp + 010h]
push esi
push edi
mov edi, ecx
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_6e5910:
movzx eax, ax
mov ecx, eax
shr ecx, 0Eh
dec ecx
je short loc_6e596c
dec ecx
jne near ptr loc_6e59b4
and eax, 03FFFh
shl eax, 3
mov esi, eax
mov cx, word ptr [esi + unk_c2285a]
test cl, 2
jne short loc_6e59b4
movsx eax, word ptr [esi + _ZN11CWaterLevel12m_aTrianglesE]
lea edx, [eax + eax*4]
fld dword ptr [edx*4 + unk_c22914]
fcomp dword ptr ds:[unk_858f4c]
fnstsw ax
test ah, 041h
jne short loc_6e595a
mov al, 1
jmp short loc_6e595c
loc_6e595a:
xor al, al
loc_6e595c:
db 03Ah,0D8h ; cmp bl, al
jne short loc_6e59b4
or ecx, 1
mov word ptr [esi + unk_c2285a], cx
jmp short loc_6e59b4
loc_6e596c:
and eax, 03FFFh
lea ecx, [eax + eax*4]
shl ecx, 1
mov dx, word ptr [ecx + unk_c21c98]
test dl, 2
jne short loc_6e59b4
movsx eax, word ptr [ecx + _ZN11CWaterLevel8m_aQuadsE]
lea eax, [eax + eax*4]
fld dword ptr [eax*4 + unk_c22914]
fcomp dword ptr ds:[unk_858f4c]
fnstsw ax
test ah, 041h
jne short loc_6e59a4
mov al, 1
jmp short loc_6e59a6
loc_6e59a4:
xor al, al
loc_6e59a6:
db 03Ah,0D8h ; cmp bl, al
jne short loc_6e59b4
or edx, 1
mov word ptr [ecx + unk_c21c98], dx
loc_6e59b4:
mov ax, word ptr [edi + 2]
add edi, 2
test ah, 0C0h
jne near ptr loc_6e5910
pop edi
pop esi
loc_6e59c6:
pop ebx
ret
loc_6e59c8:
dd offset loc_6e59c6
db 03Ch,058h,06Eh,00h,090h,058h,06Eh,00h,0E4h,058h,06Eh,00h,090h,090h,090h,090h
db 090h,090h,090h,090h
.text ends
end
