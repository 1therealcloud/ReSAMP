.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z10RwErrorSetP7RwError:near
extern _Z8_rwerroriz:near
public _BMPImageSetSpan
public loc_7ce657
public loc_7ce67c
public loc_7ce694
public loc_7ce6aa
public loc_7ce6c1
public loc_7ce6d1
public loc_7ce703
public loc_7ce72a
public loc_7ce742
public loc_7ce758
public loc_7ce771
public loc_7ce781
public loc_7ce7a0
public loc_7ce7dc
public loc_7ce816
public loc_7ce824
public loc_7ce842
public loc_7ce858
public loc_7ce892
public loc_7ce8a2
public loc_7ce8cf
public loc_7ce8e5
public loc_7ce90f
public loc_7ce929
public loc_7ce951
public loc_7ce963
public loc_7ce97e
.text segment byte public use32 'CODE'
_BMPImageSetSpan:
mov edx, dword ptr [esp + 4]
sub esp, 8
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [edx + 010h]
mov ebx, dword ptr [esp + 028h]
imul edi, dword ptr [esp + 020h]
mov esi, dword ptr [edx + 018h]
mov ecx, dword ptr [edx + 4]
mov eax, dword ptr [edx + 014h]
mov edx, dword ptr [edx + 0Ch]
shl ebx, 8
or edx, ebx
add edi, eax
cmp edx, 0808h
mov eax, edi
ja near ptr loc_7ce7a0
je near ptr loc_7ce781
cmp edx, 0404h
ja near ptr loc_7ce6d1
je near ptr loc_7ce742
sub edx, 0104h
je short loc_7ce694
sub edx, 4
je short loc_7ce694
sub edx, 018h
jne near ptr loc_7ce8a2
mov edi, dword ptr [esp + 024h]
mov edx, 7
mov bl, byte ptr [edi]
inc edi
test ecx, ecx
mov byte ptr [esp + 024h], bl
je near ptr loc_7ce97e
mov dword ptr [esp + 01Ch], ecx
mov ebx, 0FFh
loc_7ce657:
mov ebp, dword ptr [esp + 024h]
mov cl, dl
and ebp, ebx
add eax, 4
shr ebp, cl
and ebp, 1
dec edx
mov ecx, dword ptr [esi + ebp*4]
mov dword ptr [eax - 4], ecx
jns short loc_7ce67c
mov cl, byte ptr [edi]
mov edx, 7
mov byte ptr [esp + 024h], cl
inc edi
loc_7ce67c:
mov ecx, dword ptr [esp + 01Ch]
dec ecx
mov dword ptr [esp + 01Ch], ecx
jne short loc_7ce657
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
add esp, 8
ret
loc_7ce694:
mov esi, dword ptr [esp + 024h]
mov eax, 7
mov dl, byte ptr [esi]
inc esi
test ecx, ecx
je near ptr loc_7ce97e
mov ebp, ecx
loc_7ce6aa:
mov bl, dl
mov cl, al
shr bl, cl
and bl, 1
mov byte ptr [edi], bl
inc edi
dec eax
jns short loc_7ce6c1
mov dl, byte ptr [esi]
mov eax, 7
inc esi
loc_7ce6c1:
dec ebp
jne short loc_7ce6aa
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
add esp, 8
ret
loc_7ce6d1:
sub edx, 0408h
je short loc_7ce742
sub edx, 018h
jne near ptr loc_7ce8a2
mov edi, dword ptr [esp + 024h]
mov edx, 4
mov bl, byte ptr [edi]
inc edi
test ecx, ecx
mov byte ptr [esp + 024h], bl
je near ptr loc_7ce97e
mov dword ptr [esp + 01Ch], ecx
mov ebx, 0FFh
loc_7ce703:
mov ebp, dword ptr [esp + 024h]
mov cl, dl
and ebp, ebx
add eax, 4
shr ebp, cl
and ebp, 0Fh
sub edx, 4
mov ecx, dword ptr [esi + ebp*4]
mov dword ptr [eax - 4], ecx
jns short loc_7ce72a
mov cl, byte ptr [edi]
mov edx, 4
mov byte ptr [esp + 024h], cl
inc edi
loc_7ce72a:
mov ecx, dword ptr [esp + 01Ch]
dec ecx
mov dword ptr [esp + 01Ch], ecx
jne short loc_7ce703
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
add esp, 8
ret
loc_7ce742:
mov esi, dword ptr [esp + 024h]
mov eax, 4
mov dl, byte ptr [esi]
inc esi
test ecx, ecx
je near ptr loc_7ce97e
mov ebp, ecx
loc_7ce758:
mov bl, dl
mov cl, al
shr bl, cl
and bl, 0Fh
mov byte ptr [edi], bl
inc edi
sub eax, 4
jns short loc_7ce771
mov dl, byte ptr [esi]
mov eax, 4
inc esi
loc_7ce771:
dec ebp
jne short loc_7ce758
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
add esp, 8
ret
loc_7ce781:
mov esi, dword ptr [esp + 024h]
mov edx, ecx
shr ecx, 2
rep movsd
mov ecx, edx
mov eax, 1
and ecx, 3
rep movsb
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7ce7a0:
cmp edx, 01020h
ja near ptr loc_7ce892
je near ptr loc_7ce842
cmp edx, 0820h
je short loc_7ce816
cmp edx, 0F20h
jne near ptr loc_7ce8a2
test ecx, ecx
je near ptr loc_7ce97e
mov esi, dword ptr [esp + 024h]
lea edx, [edi + 2]
mov edi, ecx
mov ebx, 0FFh
loc_7ce7dc:
xor eax, eax
add edx, 4
mov ax, word ptr [esi]
mov byte ptr [edx - 3], bl
mov ecx, eax
add esi, 2
sar ecx, 7
and cl, 0F8h
mov byte ptr [edx - 6], cl
mov ecx, eax
sar ecx, 2
and cl, 0F8h
shl al, 3
mov byte ptr [edx - 5], cl
mov byte ptr [edx - 4], al
dec edi
jne short loc_7ce7dc
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
add esp, 8
ret
loc_7ce816:
test ecx, ecx
je near ptr loc_7ce97e
mov edx, dword ptr [esp + 024h]
mov edi, ecx
loc_7ce824:
xor ecx, ecx
add eax, 4
mov cl, byte ptr [edx]
inc edx
dec edi
mov ecx, dword ptr [esi + ecx*4]
mov dword ptr [eax - 4], ecx
jne short loc_7ce824
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
add esp, 8
ret
loc_7ce842:
test ecx, ecx
je near ptr loc_7ce97e
mov esi, dword ptr [esp + 024h]
lea edx, [edi + 2]
mov edi, ecx
mov ebx, 0FFh
loc_7ce858:
xor eax, eax
add edx, 4
mov ax, word ptr [esi]
mov byte ptr [edx - 3], bl
mov ecx, eax
add esi, 2
sar ecx, 8
and cl, 0F8h
mov byte ptr [edx - 6], cl
mov ecx, eax
sar ecx, 3
and cl, 0FCh
shl al, 3
mov byte ptr [edx - 5], cl
mov byte ptr [edx - 4], al
dec edi
jne short loc_7ce858
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
add esp, 8
ret
loc_7ce892:
cmp edx, 01820h
je short loc_7ce90f
cmp edx, 02020h
je short loc_7ce8cf
loc_7ce8a2:
push 080000008h
mov dword ptr [esp + 014h], 019Dh
call near ptr _Z8_rwerroriz
lea edx, [esp + 014h]
mov dword ptr [esp + 018h], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 8
ret
loc_7ce8cf:
test ecx, ecx
je near ptr loc_7ce97e
mov eax, dword ptr [esp + 024h]
lea edx, [edi + 2]
mov esi, ecx
mov ebx, 0FFh
loc_7ce8e5:
mov cl, byte ptr [eax]
inc eax
mov byte ptr [edx - 2], cl
add edx, 4
mov cl, byte ptr [eax]
inc eax
mov byte ptr [edx - 5], cl
mov cl, byte ptr [eax]
mov byte ptr [edx - 3], bl
mov byte ptr [edx - 4], cl
add eax, 2
dec esi
jne short loc_7ce8e5
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
add esp, 8
ret
loc_7ce90f:
mov eax, dword ptr [esp + 02Ch]
test eax, eax
je short loc_7ce951
test ecx, ecx
je short loc_7ce97e
mov eax, dword ptr [esp + 024h]
lea edx, [edi + 2]
mov esi, ecx
mov ebx, 0FFh
loc_7ce929:
mov cl, byte ptr [eax]
inc eax
mov byte ptr [edx - 2], cl
add edx, 4
mov cl, byte ptr [eax]
inc eax
mov byte ptr [edx - 5], cl
mov cl, byte ptr [eax]
mov byte ptr [edx - 3], bl
mov byte ptr [edx - 4], cl
inc eax
dec esi
jne short loc_7ce929
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
add esp, 8
ret
loc_7ce951:
test ecx, ecx
je short loc_7ce97e
mov eax, dword ptr [esp + 024h]
lea edx, [edi + 1]
mov esi, ecx
mov ebx, 0FFh
loc_7ce963:
mov cl, byte ptr [eax]
inc eax
mov byte ptr [edx + 1], cl
add edx, 4
mov cl, byte ptr [eax]
inc eax
mov byte ptr [edx - 4], cl
mov cl, byte ptr [eax]
mov byte ptr [edx - 2], bl
mov byte ptr [edx - 5], cl
inc eax
dec esi
jne short loc_7ce963
loc_7ce97e:
pop edi
pop esi
pop ebp
mov eax, 1
pop ebx
add esp, 8
ret
db 090h,090h,090h,090h,090h
.text ends
end
