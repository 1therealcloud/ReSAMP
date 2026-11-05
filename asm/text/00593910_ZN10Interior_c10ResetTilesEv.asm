.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN10Interior_c10ResetTilesEv
public loc_593960
public loc_593970
public loc_593975
public loc_5939c0
public loc_5939cf
public loc_5939d4
public loc_593a20
public loc_593a2e
public loc_593a34
public loc_593a70
public loc_593a80
public loc_593a85
public loc_593ad0
public loc_593adf
public loc_593ae4
public loc_593b30
public loc_593b3e
public loc_593b44
public loc_593b4c
public loc_593b50
public loc_593ba3
public loc_593bb0
public loc_593bc0
public loc_593bc5
public loc_593bcb
public loc_593bcf
.text segment byte public use32 'CODE'
_ZN10Interior_c10ResetTilesEv:
sub esp, 8
push ebx
mov ebx, ecx
push ebp
push esi
push edi
xor eax, eax
lea edi, [ebx + 068h]
mov ecx, 0E1h
rep stosd
mov eax, dword ptr [ebx + 014h]
mov cl, byte ptr [eax + 6]
cmp cl, 0FFh
mov dword ptr [esp + 014h], ebx
je short loc_593975
movsx esi, byte ptr [eax + 7]
movsx ecx, cl
sub esi, ecx
test esi, esi
jle short loc_593975
test ecx, ecx
jl short loc_593975
cmp byte ptr [eax + 2], 1
jb short loc_593975
movzx eax, byte ptr [eax + 3]
lea edx, [ecx + esi*1]
cmp edx, eax
jg short loc_593975
xor eax, eax
test esi, esi
jle short loc_593975
lea edx, [ecx + ebx*1 + 068h]
loc_593960:
mov cl, byte ptr [edx + eax*1]
cmp cl, 3
je short loc_593970
test cl, cl
jne short loc_593970
mov byte ptr [edx + eax*1], 8
loc_593970:
inc eax
cmp eax, esi
jl short loc_593960
loc_593975:
mov ecx, dword ptr [ebx + 014h]
mov al, byte ptr [ecx + 8]
cmp al, 0FFh
je short loc_5939d4
movsx esi, byte ptr [ecx + 9]
movsx edx, al
sub esi, edx
test esi, esi
jle short loc_5939d4
movzx edi, byte ptr [ecx + 2]
lea eax, [edi - 1]
test eax, eax
jl short loc_5939d4
test edx, edx
jl short loc_5939d4
lea ebp, [eax + 1]
cmp ebp, edi
jg short loc_5939d4
movzx ecx, byte ptr [ecx + 3]
lea edi, [edx + esi*1]
cmp edi, ecx
jg short loc_5939d4
xor ecx, ecx
test esi, esi
jle short loc_5939d4
imul eax, eax, 01Eh
add eax, edx
lea edx, [eax + ebx*1 + 068h]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5939c0:
mov al, byte ptr [edx + ecx*1]
cmp al, 3
je short loc_5939cf
test al, al
jne short loc_5939cf
mov byte ptr [edx + ecx*1], 8
loc_5939cf:
inc ecx
cmp ecx, esi
jl short loc_5939c0
loc_5939d4:
mov ecx, dword ptr [ebx + 014h]
mov al, byte ptr [ecx + 0Ah]
cmp al, 0FFh
je short loc_593a34
movsx edx, byte ptr [ecx + 0Bh]
movsx eax, al
sub edx, eax
test edx, edx
jle short loc_593a34
test eax, eax
movzx edi, byte ptr [ecx + 3]
lea esi, [edi - 1]
jl short loc_593a34
test esi, esi
jl short loc_593a34
movzx ecx, byte ptr [ecx + 2]
lea ebp, [eax + edx*1]
cmp ebp, ecx
jg short loc_593a34
lea ecx, [esi + 1]
cmp ecx, edi
jg short loc_593a34
test edx, edx
jle short loc_593a34
imul eax, eax, 01Eh
add eax, esi
lea eax, [eax + ebx*1 + 068h]
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_593a20:
mov cl, byte ptr [eax]
cmp cl, 3
je short loc_593a2e
test cl, cl
jne short loc_593a2e
mov byte ptr [eax], 8
loc_593a2e:
add eax, 01Eh
dec edx
jne short loc_593a20
loc_593a34:
mov eax, dword ptr [ebx + 014h]
mov cl, byte ptr [eax + 0Ch]
cmp cl, 0FFh
je short loc_593a85
movsx esi, byte ptr [eax + 0Dh]
movsx ecx, cl
sub esi, ecx
test esi, esi
jle short loc_593a85
test ecx, ecx
jl short loc_593a85
cmp byte ptr [eax + 2], 1
jb short loc_593a85
movzx edx, byte ptr [eax + 3]
lea eax, [ecx + esi*1]
cmp eax, edx
jg short loc_593a85
xor eax, eax
test esi, esi
jle short loc_593a85
lea edx, [ecx + ebx*1 + 068h]
jmp short loc_593a70
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_593a70:
mov cl, byte ptr [edx + eax*1]
cmp cl, 3
je short loc_593a80
test cl, cl
jne short loc_593a80
mov byte ptr [edx + eax*1], 9
loc_593a80:
inc eax
cmp eax, esi
jl short loc_593a70
loc_593a85:
mov ecx, dword ptr [ebx + 014h]
mov al, byte ptr [ecx + 0Eh]
cmp al, 0FFh
je short loc_593ae4
movsx esi, byte ptr [ecx + 0Fh]
movsx edx, al
sub esi, edx
test esi, esi
jle short loc_593ae4
movzx edi, byte ptr [ecx + 2]
lea eax, [edi - 1]
test eax, eax
jl short loc_593ae4
test edx, edx
jl short loc_593ae4
lea ebp, [eax + 1]
cmp ebp, edi
jg short loc_593ae4
movzx ecx, byte ptr [ecx + 3]
lea edi, [edx + esi*1]
cmp edi, ecx
jg short loc_593ae4
xor ecx, ecx
test esi, esi
jle short loc_593ae4
imul eax, eax, 01Eh
add eax, edx
lea edx, [eax + ebx*1 + 068h]
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_593ad0:
mov al, byte ptr [edx + ecx*1]
cmp al, 3
je short loc_593adf
test al, al
jne short loc_593adf
mov byte ptr [edx + ecx*1], 9
loc_593adf:
inc ecx
cmp ecx, esi
jl short loc_593ad0
loc_593ae4:
mov edx, dword ptr [ebx + 014h]
mov al, byte ptr [edx + 010h]
cmp al, 0FFh
je short loc_593b44
movsx ecx, byte ptr [edx + 011h]
movsx eax, al
sub ecx, eax
test ecx, ecx
jle short loc_593b44
test eax, eax
movzx edi, byte ptr [edx + 3]
lea esi, [edi - 1]
jl short loc_593b44
test esi, esi
jl short loc_593b44
movzx edx, byte ptr [edx + 2]
lea ebp, [eax + ecx*1]
cmp ebp, edx
jg short loc_593b44
lea edx, [esi + 1]
cmp edx, edi
jg short loc_593b44
test ecx, ecx
jle short loc_593b44
imul eax, eax, 01Eh
add eax, esi
lea eax, [eax + ebx*1 + 068h]
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_593b30:
mov dl, byte ptr [eax]
cmp dl, 3
je short loc_593b3e
test dl, dl
jne short loc_593b3e
mov byte ptr [eax], 9
loc_593b3e:
add eax, 01Eh
dec ecx
jne short loc_593b30
loc_593b44:
xor ebp, ebp
mov dword ptr [esp + 010h], ebp
jmp short loc_593b50
loc_593b4c:
mov ebx, dword ptr [esp + 014h]
loc_593b50:
mov ecx, dword ptr [ebx + 014h]
mov bl, byte ptr [ecx + ebp*1 + 012h]
cmp bl, 0FFh
je short loc_593bcf
mov al, byte ptr [ecx + ebp*1 + 015h]
cmp al, 0FFh
je short loc_593bcf
movsx edi, byte ptr [ecx + ebp*1 + 01Bh]
movsx esi, byte ptr [ecx + ebp*1 + 018h]
movsx edx, al
movsx eax, bl
test eax, eax
jl short loc_593bcf
test edx, edx
jl short loc_593bcf
movzx ebp, byte ptr [ecx + 2]
lea ebx, [eax + esi*1]
cmp ebx, ebp
jg short loc_593bcb
movzx ecx, byte ptr [ecx + 3]
lea ebx, [edx + edi*1]
cmp ebx, ecx
jg short loc_593bcb
test esi, esi
jle short loc_593bcb
imul eax, eax, 01Eh
add eax, edx
mov edx, dword ptr [esp + 014h]
lea edx, [eax + edx*1 + 068h]
loc_593ba3:
xor eax, eax
test edi, edi
jle short loc_593bc5
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_593bb0:
mov cl, byte ptr [eax + edx*1]
cmp cl, 3
je short loc_593bc0
test cl, cl
jne short loc_593bc0
mov byte ptr [eax + edx*1], 0Bh
loc_593bc0:
inc eax
cmp eax, edi
jl short loc_593bb0
loc_593bc5:
add edx, 01Eh
dec esi
jne short loc_593ba3
loc_593bcb:
mov ebp, dword ptr [esp + 010h]
loc_593bcf:
inc ebp
cmp ebp, 3
mov dword ptr [esp + 010h], ebp
jl near ptr loc_593b4c
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
