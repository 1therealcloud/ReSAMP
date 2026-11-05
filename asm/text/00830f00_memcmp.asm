.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _memcmp
public main_loop_3
public done_0
public retnull_0
public dwords_0
public difference_in_tail
public not_equal
public tail_loop_start_0
public tail_done
.text segment byte public use32 'CODE'
_memcmp:
mov eax, dword ptr [esp + 0Ch]
test eax, eax
je short retnull_0
mov edx, dword ptr [esp + 4]
push esi
push edi
mov esi, edx
mov edi, dword ptr [esp + 010h]
or edx, edi
and edx, 3
je short dwords_0
test eax, 1
je short main_loop_3
mov cl, byte ptr [esi]
cmp cl, byte ptr [edi]
jne short not_equal
add esi, 1
add edi, 1
sub eax, 1
je short done_0
main_loop_3:
mov cl, byte ptr [esi]
mov dl, byte ptr [edi]
cmp cl, dl
jne short not_equal
mov cl, byte ptr [esi + 1]
mov dl, byte ptr [edi + 1]
cmp cl, dl
jne short not_equal
add edi, 2
add esi, 2
sub eax, 2
jne short main_loop_3
done_0:
pop edi
pop esi
retnull_0:
ret
dwords_0:
mov ecx, eax
and eax, 3
shr ecx, 2
je short tail_loop_start_0
repe cmpsd
je short tail_loop_start_0
mov ecx, dword ptr [esi - 4]
mov edx, dword ptr [edi - 4]
cmp cl, dl
jne short difference_in_tail
cmp ch, dh
jne short difference_in_tail
shr ecx, 010h
shr edx, 010h
cmp cl, dl
jne short difference_in_tail
cmp ch, dh
difference_in_tail:
mov eax, 0
not_equal:
sbb eax, eax
pop edi
sbb eax, -1
pop esi
ret
tail_loop_start_0:
test eax, eax
je short done_0
mov edx, dword ptr [esi]
mov ecx, dword ptr [edi]
cmp dl, cl
jne short difference_in_tail
sub eax, 1
je short tail_done
cmp dh, ch
jne short difference_in_tail
sub eax, 1
je short tail_done
and ecx, 0FF0000h
and edx, 0FF0000h
cmp edx, ecx
jne short difference_in_tail
sub eax, 1
tail_done:
pop edi
pop esi
ret
.text ends
end
