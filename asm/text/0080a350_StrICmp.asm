.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _StrICmp
public loc_80a361
public loc_80a36f
public loc_80a37c
public loc_80a38a
public loc_80a38e
.text segment byte public use32 'CODE'
_StrICmp:
push esi
mov esi, dword ptr [esp + 8]
test esi, esi
je short loc_80a38a
mov edx, dword ptr [esp + 0Ch]
test edx, edx
je short loc_80a38a
loc_80a361:
mov al, byte ptr [esi]
mov cl, byte ptr [edx]
cmp al, 041h
jl short loc_80a36f
cmp al, 05Ah
jg short loc_80a36f
add al, 020h
loc_80a36f:
cmp cl, 041h
jl short loc_80a37c
cmp cl, 05Ah
jg short loc_80a37c
add cl, 020h
loc_80a37c:
db 03Ah,0C1h ; cmp al, cl
jne short loc_80a38e
inc esi
inc edx
test al, al
je short loc_80a38a
test cl, cl
jne short loc_80a361
loc_80a38a:
xor eax, eax
pop esi
ret
loc_80a38e:
movsx ecx, cl
movsx eax, al
sub eax, ecx
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
