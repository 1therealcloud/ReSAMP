.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ___ascii_stricmp
public chk_null
public done
.text segment byte public use32 'CODE'
___ascii_stricmp:
push ebp
mov ebp, esp
push edi
push esi
push ebx
mov esi, dword ptr [ebp + 0Ch]
mov edi, dword ptr [ebp + 8]
mov al, 0FFh
mov edi, edi
chk_null:
or al, al
je short done
mov al, byte ptr [esi]
add esi, 1
mov ah, byte ptr [edi]
add edi, 1
cmp ah, al
je short chk_null
sub al, 041h
cmp al, 01Ah
sbb cl, cl
and cl, 020h
add al, cl
add al, 041h
db 086h,0E0h ; xchg al, ah
sub al, 041h
cmp al, 01Ah
sbb cl, cl
and cl, 020h
add al, cl
add al, 041h
cmp al, ah
je short chk_null
sbb al, al
sbb al, 0FFh
done:
movsx eax, al
pop ebx
pop esi
pop edi
leave
ret
.text ends
end
