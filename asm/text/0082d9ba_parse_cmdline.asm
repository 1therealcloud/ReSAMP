.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9c0a1:byte
public _parse_cmdline
public loc_82d9dd
public loc_82d9f0
public loc_82d9fb
public loc_82da15
public loc_82da16
public loc_82da1d
public loc_82da2b
public loc_82da33
public loc_82da37
public loc_82da40
public loc_82da4c
public loc_82da4f
public loc_82da52
public loc_82da6a
public loc_82da6c
public loc_82da73
public loc_82da75
public loc_82da96
public loc_82da98
public loc_82daa3
public loc_82daa5
public loc_82daa9
public loc_82dab1
public loc_82dab6
public loc_82dacc
public loc_82dae6
public loc_82daed
public loc_82dafc
public loc_82dafe
public loc_82db04
public loc_82db0c
public loc_82db16
public loc_82db20
.text segment byte public use32 'CODE'
_parse_cmdline:
push ebp
mov ebp, esp
push ecx
push ebx
mov ebx, dword ptr [ebp + 0Ch]
xor edx, edx
cmp dword ptr [ebp + 8], edx
push edi
mov dword ptr [esi], edx
mov edi, ecx
mov dword ptr [ebx], 1
je short loc_82d9dd
mov ecx, dword ptr [ebp + 8]
add dword ptr [ebp + 8], 4
mov dword ptr [ecx], edi
loc_82d9dd:
cmp byte ptr [eax], 022h
jne short loc_82d9f0
xor ecx, ecx
test edx, edx
sete cl
inc eax
mov edx, ecx
mov cl, 022h
jmp short loc_82da1d
loc_82d9f0:
inc dword ptr [esi]
test edi, edi
je short loc_82d9fb
mov cl, byte ptr [eax]
mov byte ptr [edi], cl
inc edi
loc_82d9fb:
mov cl, byte ptr [eax]
movzx ebx, cl
inc eax
test byte ptr [ebx + unk_c9c0a1], 4
je short loc_82da16
inc dword ptr [esi]
test edi, edi
je short loc_82da15
mov bl, byte ptr [eax]
mov byte ptr [edi], bl
inc edi
loc_82da15:
inc eax
loc_82da16:
test cl, cl
mov ebx, dword ptr [ebp + 0Ch]
je short loc_82da4f
loc_82da1d:
test edx, edx
jne short loc_82d9dd
cmp cl, 020h
je short loc_82da2b
cmp cl, 9
jne short loc_82d9dd
loc_82da2b:
test edi, edi
je short loc_82da33
and byte ptr [edi - 1], 0
loc_82da33:
and dword ptr [ebp - 4], 0
loc_82da37:
cmp byte ptr [eax], 0
je near ptr loc_82db16
loc_82da40:
mov cl, byte ptr [eax]
cmp cl, 020h
je short loc_82da4c
cmp cl, 9
jne short loc_82da52
loc_82da4c:
inc eax
jmp short loc_82da40
loc_82da4f:
dec eax
jmp short loc_82da33
loc_82da52:
cmp byte ptr [eax], 0
je near ptr loc_82db16
cmp dword ptr [ebp + 8], 0
je short loc_82da6a
mov ecx, dword ptr [ebp + 8]
add dword ptr [ebp + 8], 4
mov dword ptr [ecx], edi
loc_82da6a:
inc dword ptr [ebx]
loc_82da6c:
xor ebx, ebx
inc ebx
xor edx, edx
jmp short loc_82da75
loc_82da73:
inc eax
inc edx
loc_82da75:
cmp byte ptr [eax], 05Ch
je short loc_82da73
cmp byte ptr [eax], 022h
jne short loc_82daa5
test dl, 1
jne short loc_82daa3
cmp dword ptr [ebp - 4], 0
je short loc_82da96
lea ecx, [eax + 1]
cmp byte ptr [ecx], 022h
jne short loc_82da96
mov eax, ecx
jmp short loc_82da98
loc_82da96:
xor ebx, ebx
loc_82da98:
xor ecx, ecx
cmp dword ptr [ebp - 4], ecx
sete cl
mov dword ptr [ebp - 4], ecx
loc_82daa3:
shr edx, 1
loc_82daa5:
test edx, edx
je short loc_82dab6
loc_82daa9:
test edi, edi
je short loc_82dab1
mov byte ptr [edi], 05Ch
inc edi
loc_82dab1:
inc dword ptr [esi]
dec edx
jne short loc_82daa9
loc_82dab6:
mov cl, byte ptr [eax]
test cl, cl
je short loc_82db04
cmp dword ptr [ebp - 4], 0
jne short loc_82dacc
cmp cl, 020h
je short loc_82db04
cmp cl, 9
je short loc_82db04
loc_82dacc:
test ebx, ebx
je short loc_82dafe
test edi, edi
je short loc_82daed
movzx edx, cl
test byte ptr [edx + unk_c9c0a1], 4
je short loc_82dae6
mov byte ptr [edi], cl
inc edi
inc eax
inc dword ptr [esi]
loc_82dae6:
mov cl, byte ptr [eax]
mov byte ptr [edi], cl
inc edi
jmp short loc_82dafc
loc_82daed:
movzx ecx, cl
test byte ptr [ecx + unk_c9c0a1], 4
je short loc_82dafc
inc eax
inc dword ptr [esi]
loc_82dafc:
inc dword ptr [esi]
loc_82dafe:
inc eax
jmp near ptr loc_82da6c
loc_82db04:
test edi, edi
je short loc_82db0c
and byte ptr [edi], 0
inc edi
loc_82db0c:
inc dword ptr [esi]
mov ebx, dword ptr [ebp + 0Ch]
jmp near ptr loc_82da37
loc_82db16:
mov eax, dword ptr [ebp + 8]
test eax, eax
je short loc_82db20
and dword ptr [eax], 0
loc_82db20:
inc dword ptr [ebx]
pop edi
pop ebx
leave
ret
.text ends
end
