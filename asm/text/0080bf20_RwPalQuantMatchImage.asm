.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_80c430:near
extern unk_8e26e0:byte
extern unk_c9a730:byte
public _RwPalQuantMatchImage
public loc_80bf7e
public loc_80bf9d
public loc_80c017
public loc_80c02f
public loc_80c04f
public loc_80c05a
public loc_80c06f
public loc_80c0a2
public loc_80c0b8
public loc_80c0d7
public loc_80c15c
public loc_80c174
public loc_80c194
public loc_80c19f
public loc_80c1b4
public loc_80c1e7
public loc_80c214
public loc_80c22b
public loc_80c2a5
public loc_80c2bd
public loc_80c2db
public loc_80c30e
public loc_80c324
public loc_80c33b
public loc_80c3c0
public loc_80c3d8
public loc_80c3f6
public loc_80c421
.text segment byte public use32 'CODE'
_RwPalQuantMatchImage:
sub esp, 014h
mov eax, dword ptr [esp + 02Ch]
push ebx
push ebp
push esi
mov ecx, dword ptr [eax + 010h]
mov ebp, dword ptr [eax + 014h]
mov dword ptr [esp + 010h], ecx
mov ecx, dword ptr [esp + 02Ch]
cmp ecx, 4
push edi
mov dword ptr [esp + 010h], ebp
jne near ptr loc_80c1e7
cmp dword ptr [esp + 034h], 1
jne near ptr loc_80c1e7
mov ecx, dword ptr [eax + 0Ch]
cmp ecx, 4
je near ptr loc_80c0a2
cmp ecx, 8
je near ptr loc_80c0a2
cmp ecx, 020h
jne near ptr loc_80c421
mov ecx, dword ptr [eax + 8]
test ecx, ecx
je near ptr loc_80c421
mov dword ptr [esp + 01Ch], ecx
loc_80bf7e:
mov ecx, dword ptr [eax + 4]
mov edx, dword ptr [esp + 028h]
test ecx, ecx
mov dword ptr [esp + 030h], edx
mov dword ptr [esp + 018h], ecx
mov dword ptr [esp + 034h], 0
jbe near ptr loc_80c06f
loc_80bf9d:
mov edi, dword ptr ds:[unk_8e26e0]
mov edx, 8
sub edx, edi
mov esi, ebp
and edx, 0FFh
xor eax, eax
mov al, byte ptr [esi]
mov cl, dl
shr eax, cl
xor ecx, ecx
add ebp, 4
mov cl, byte ptr [esi + 1]
mov ebx, ecx
mov cl, dl
shr ebx, cl
mov eax, dword ptr [eax*4 + unk_c9a730]
add eax, eax
mov ecx, dword ptr [ebx*4 + unk_c9a730]
or eax, ecx
xor ecx, ecx
mov cl, byte ptr [esi + 2]
add eax, eax
mov ebx, ecx
mov cl, dl
shr ebx, cl
mov ecx, dword ptr [ebx*4 + unk_c9a730]
or eax, ecx
xor ecx, ecx
mov cl, byte ptr [esi + 3]
add eax, eax
mov esi, ecx
mov cl, dl
mov edx, dword ptr [esp + 038h]
shr esi, cl
mov ecx, dword ptr [edx + 04000h]
or eax, dword ptr [esi*4 + unk_c9a730]
test edi, edi
jne short loc_80c017
mov al, byte ptr [ecx + 018h]
jmp short loc_80c02f
loc_80c017:
mov edx, eax
and eax, 0Fh
dec edi
mov eax, dword ptr [ecx + eax*4 + 01Ch]
push edi
shr edx, 4
push edx
push eax
call near ptr sub_80c430
add esp, 0Ch
loc_80c02f:
mov edx, dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 030h]
test dl, 1
mov bl, byte ptr [ecx]
je short loc_80c04f
and bl, 0Fh
shl al, 4
or bl, al
mov byte ptr [ecx], bl
inc ecx
mov dword ptr [esp + 030h], ecx
jmp short loc_80c05a
loc_80c04f:
xor bl, al
mov al, byte ptr [ecx]
and bl, 0Fh
xor al, bl
mov byte ptr [ecx], al
loc_80c05a:
mov eax, dword ptr [esp + 018h]
inc edx
cmp edx, eax
mov dword ptr [esp + 034h], edx
jb near ptr loc_80bf9d
mov eax, dword ptr [esp + 03Ch]
loc_80c06f:
mov ecx, dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 028h]
mov ebp, dword ptr [esp + 010h]
mov esi, dword ptr [esp + 014h]
add edx, ecx
mov ecx, dword ptr [esp + 01Ch]
add ebp, esi
dec ecx
mov dword ptr [esp + 010h], ebp
mov dword ptr [esp + 028h], edx
mov dword ptr [esp + 01Ch], ecx
jne near ptr loc_80bf7e
pop edi
pop esi
pop ebp
pop ebx
add esp, 014h
ret
loc_80c0a2:
mov ecx, dword ptr [eax + 8]
mov edx, dword ptr [eax + 018h]
test ecx, ecx
mov dword ptr [esp + 020h], edx
je near ptr loc_80c421
mov dword ptr [esp + 01Ch], ecx
loc_80c0b8:
mov ecx, dword ptr [esp + 028h]
mov dword ptr [esp + 034h], 0
mov dword ptr [esp + 030h], ecx
mov ecx, dword ptr [eax + 4]
test ecx, ecx
mov dword ptr [esp + 018h], ecx
jbe near ptr loc_80c1b4
loc_80c0d7:
mov eax, dword ptr [esp + 020h]
mov edi, dword ptr ds:[unk_8e26e0]
xor edx, edx
xor ecx, ecx
mov dl, byte ptr [ebp]
inc ebp
mov cl, byte ptr [eax + edx*4 + 1]
lea esi, [eax + edx*4]
mov edx, 8
mov eax, ecx
sub edx, edi
and edx, 0FFh
mov cl, dl
shr eax, cl
xor ecx, ecx
mov cl, byte ptr [esi]
mov ebx, ecx
mov cl, dl
shr ebx, cl
mov eax, dword ptr [eax*4 + unk_c9a730]
mov ecx, dword ptr [ebx*4 + unk_c9a730]
add ecx, ecx
or eax, ecx
xor ecx, ecx
mov cl, byte ptr [esi + 2]
add eax, eax
mov ebx, ecx
mov cl, dl
shr ebx, cl
mov ecx, dword ptr [ebx*4 + unk_c9a730]
or eax, ecx
xor ecx, ecx
mov cl, byte ptr [esi + 3]
add eax, eax
mov esi, ecx
mov cl, dl
mov edx, dword ptr [esp + 038h]
shr esi, cl
mov ecx, dword ptr [edx + 04000h]
or eax, dword ptr [esi*4 + unk_c9a730]
test edi, edi
jne short loc_80c15c
mov al, byte ptr [ecx + 018h]
jmp short loc_80c174
loc_80c15c:
mov edx, eax
and eax, 0Fh
dec edi
mov eax, dword ptr [ecx + eax*4 + 01Ch]
push edi
shr edx, 4
push edx
push eax
call near ptr sub_80c430
add esp, 0Ch
loc_80c174:
mov edx, dword ptr [esp + 034h]
mov ecx, dword ptr [esp + 030h]
test dl, 1
mov bl, byte ptr [ecx]
je short loc_80c194
and bl, 0Fh
shl al, 4
or bl, al
mov byte ptr [ecx], bl
inc ecx
mov dword ptr [esp + 030h], ecx
jmp short loc_80c19f
loc_80c194:
xor bl, al
mov al, byte ptr [ecx]
and bl, 0Fh
xor al, bl
mov byte ptr [ecx], al
loc_80c19f:
mov eax, dword ptr [esp + 018h]
inc edx
cmp edx, eax
mov dword ptr [esp + 034h], edx
jb near ptr loc_80c0d7
mov eax, dword ptr [esp + 03Ch]
loc_80c1b4:
mov ecx, dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 028h]
mov ebp, dword ptr [esp + 010h]
mov esi, dword ptr [esp + 014h]
add edx, ecx
mov ecx, dword ptr [esp + 01Ch]
add ebp, esi
dec ecx
mov dword ptr [esp + 010h], ebp
mov dword ptr [esp + 028h], edx
mov dword ptr [esp + 01Ch], ecx
jne near ptr loc_80c0b8
pop edi
pop esi
pop ebp
pop ebx
add esp, 014h
ret
loc_80c1e7:
mov ecx, dword ptr [eax + 0Ch]
cmp ecx, 4
je near ptr loc_80c30e
cmp ecx, 8
je near ptr loc_80c30e
cmp ecx, 020h
jne near ptr loc_80c421
mov ecx, dword ptr [eax + 8]
test ecx, ecx
je near ptr loc_80c421
mov dword ptr [esp + 01Ch], ecx
loc_80c214:
mov ecx, dword ptr [eax + 4]
mov edx, dword ptr [esp + 028h]
test ecx, ecx
mov dword ptr [esp + 030h], edx
je near ptr loc_80c2db
mov dword ptr [esp + 034h], ecx
loc_80c22b:
mov edi, dword ptr ds:[unk_8e26e0]
mov edx, 8
sub edx, edi
mov esi, ebp
and edx, 0FFh
xor eax, eax
mov al, byte ptr [esi]
mov cl, dl
shr eax, cl
xor ecx, ecx
add ebp, 4
mov cl, byte ptr [esi + 1]
mov ebx, ecx
mov cl, dl
shr ebx, cl
mov eax, dword ptr [eax*4 + unk_c9a730]
add eax, eax
mov ecx, dword ptr [ebx*4 + unk_c9a730]
or eax, ecx
xor ecx, ecx
mov cl, byte ptr [esi + 2]
add eax, eax
mov ebx, ecx
mov cl, dl
shr ebx, cl
mov ecx, dword ptr [ebx*4 + unk_c9a730]
or eax, ecx
xor ecx, ecx
mov cl, byte ptr [esi + 3]
add eax, eax
mov esi, ecx
mov cl, dl
mov edx, dword ptr [esp + 038h]
shr esi, cl
mov ecx, dword ptr [edx + 04000h]
or eax, dword ptr [esi*4 + unk_c9a730]
test edi, edi
jne short loc_80c2a5
mov al, byte ptr [ecx + 018h]
jmp short loc_80c2bd
loc_80c2a5:
mov edx, eax
and eax, 0Fh
dec edi
mov eax, dword ptr [ecx + eax*4 + 01Ch]
push edi
shr edx, 4
push edx
push eax
call near ptr sub_80c430
add esp, 0Ch
loc_80c2bd:
mov ecx, dword ptr [esp + 030h]
mov byte ptr [ecx], al
mov eax, dword ptr [esp + 034h]
inc ecx
dec eax
mov dword ptr [esp + 030h], ecx
mov dword ptr [esp + 034h], eax
jne near ptr loc_80c22b
mov eax, dword ptr [esp + 03Ch]
loc_80c2db:
mov ecx, dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 028h]
mov ebp, dword ptr [esp + 010h]
mov esi, dword ptr [esp + 014h]
add edx, ecx
mov ecx, dword ptr [esp + 01Ch]
add ebp, esi
dec ecx
mov dword ptr [esp + 010h], ebp
mov dword ptr [esp + 028h], edx
mov dword ptr [esp + 01Ch], ecx
jne near ptr loc_80c214
pop edi
pop esi
pop ebp
pop ebx
add esp, 014h
ret
loc_80c30e:
mov ecx, dword ptr [eax + 8]
mov edx, dword ptr [eax + 018h]
test ecx, ecx
mov dword ptr [esp + 020h], edx
je near ptr loc_80c421
mov dword ptr [esp + 01Ch], ecx
loc_80c324:
mov ecx, dword ptr [esp + 028h]
mov dword ptr [esp + 030h], ecx
mov ecx, dword ptr [eax + 4]
test ecx, ecx
je near ptr loc_80c3f6
mov dword ptr [esp + 034h], ecx
loc_80c33b:
mov eax, dword ptr [esp + 020h]
mov edi, dword ptr ds:[unk_8e26e0]
xor edx, edx
xor ecx, ecx
mov dl, byte ptr [ebp]
inc ebp
mov cl, byte ptr [eax + edx*4 + 1]
lea esi, [eax + edx*4]
mov edx, 8
mov eax, ecx
sub edx, edi
and edx, 0FFh
mov cl, dl
shr eax, cl
xor ecx, ecx
mov cl, byte ptr [esi]
mov ebx, ecx
mov cl, dl
shr ebx, cl
mov eax, dword ptr [eax*4 + unk_c9a730]
mov ecx, dword ptr [ebx*4 + unk_c9a730]
add ecx, ecx
or eax, ecx
xor ecx, ecx
mov cl, byte ptr [esi + 2]
add eax, eax
mov ebx, ecx
mov cl, dl
shr ebx, cl
mov ecx, dword ptr [ebx*4 + unk_c9a730]
or eax, ecx
xor ecx, ecx
mov cl, byte ptr [esi + 3]
add eax, eax
mov esi, ecx
mov cl, dl
mov edx, dword ptr [esp + 038h]
shr esi, cl
mov ecx, dword ptr [edx + 04000h]
or eax, dword ptr [esi*4 + unk_c9a730]
test edi, edi
jne short loc_80c3c0
mov al, byte ptr [ecx + 018h]
jmp short loc_80c3d8
loc_80c3c0:
mov edx, eax
and eax, 0Fh
dec edi
mov eax, dword ptr [ecx + eax*4 + 01Ch]
push edi
shr edx, 4
push edx
push eax
call near ptr sub_80c430
add esp, 0Ch
loc_80c3d8:
mov ecx, dword ptr [esp + 030h]
mov byte ptr [ecx], al
mov eax, dword ptr [esp + 034h]
inc ecx
dec eax
mov dword ptr [esp + 030h], ecx
mov dword ptr [esp + 034h], eax
jne near ptr loc_80c33b
mov eax, dword ptr [esp + 03Ch]
loc_80c3f6:
mov ecx, dword ptr [esp + 02Ch]
mov edx, dword ptr [esp + 028h]
mov ebp, dword ptr [esp + 010h]
mov esi, dword ptr [esp + 014h]
add edx, ecx
mov ecx, dword ptr [esp + 01Ch]
add ebp, esi
dec ecx
mov dword ptr [esp + 010h], ebp
mov dword ptr [esp + 028h], edx
mov dword ptr [esp + 01Ch], ecx
jne near ptr loc_80c324
loc_80c421:
pop edi
pop esi
pop ebp
pop ebx
add esp, 014h
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
