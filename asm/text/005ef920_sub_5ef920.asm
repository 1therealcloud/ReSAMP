.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5eef80:near
public sub_5ef920
public loc_5ef92f
public loc_5ef93e
public loc_5ef946
public loc_5ef950
public loc_5ef965
public loc_5ef969
public loc_5ef970
.text segment byte public use32 'CODE'
sub_5ef920:
push edi
mov edi, dword ptr [esp + 0Ch]
test edi, edi
jne short loc_5ef92f
xor al, al
pop edi
ret 0Ch
loc_5ef92f:
mov eax, dword ptr [esp + 010h]
mov edx, dword ptr [eax + 4]
test edx, edx
jne short loc_5ef93e
xor eax, eax
jmp short loc_5ef946
loc_5ef93e:
mov eax, dword ptr [eax + 8]
sub eax, edx
sar eax, 2
loc_5ef946:
push esi
xor esi, esi
test eax, eax
jle short loc_5ef969
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5ef950:
mov ecx, dword ptr [edx]
cmp ecx, edi
je short loc_5ef965
inc esi
add edx, 4
cmp esi, eax
jl short loc_5ef950
pop esi
xor al, al
pop edi
ret 0Ch
loc_5ef965:
test ecx, ecx
jne short loc_5ef970
loc_5ef969:
pop esi
xor al, al
pop edi
ret 0Ch
loc_5ef970:
mov eax, dword ptr [esp + 0Ch]
push eax
call near ptr sub_5eef80
pop esi
pop edi
ret 0Ch
db 090h
.text ends
end
