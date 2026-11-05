.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_591680
public loc_5916c8
public loc_5916d0
public loc_5916df
public loc_5916e4
public loc_5916ec
public loc_5916f5
.text segment byte public use32 'CODE'
sub_591680:
mov eax, dword ptr [esp + 4]
test eax, eax
push ebx
push ebp
push esi
push edi
jl short loc_5916f5
mov esi, dword ptr [esp + 018h]
test esi, esi
jl short loc_5916f5
mov edx, dword ptr [ecx + 014h]
movzx edi, byte ptr [edx + 2]
mov ebx, dword ptr [esp + 01Ch]
lea ebp, [eax + ebx*1]
cmp ebp, edi
jg short loc_5916f5
movzx edx, byte ptr [edx + 3]
mov ebp, dword ptr [esp + 020h]
lea edi, [esi + ebp*1]
cmp edi, edx
jg short loc_5916f5
xor edi, edi
test ebx, ebx
jle short loc_5916ec
mov dl, byte ptr [esp + 024h]
imul eax, eax, 01Eh
add eax, esi
lea esi, [eax + ecx*1 + 068h]
loc_5916c8:
xor ecx, ecx
test ebp, ebp
jle short loc_5916e4
mov edi, edi
loc_5916d0:
mov al, byte ptr [esi + ecx*1]
test al, al
je short loc_5916df
test dl, dl
je short loc_5916f5
cmp al, 9
jne short loc_5916f5
loc_5916df:
inc ecx
cmp ecx, ebp
jl short loc_5916d0
loc_5916e4:
inc edi
add esi, 01Eh
cmp edi, ebx
jl short loc_5916c8
loc_5916ec:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
ret 014h
loc_5916f5:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
ret 014h
db 090h,090h
.text ends
end
