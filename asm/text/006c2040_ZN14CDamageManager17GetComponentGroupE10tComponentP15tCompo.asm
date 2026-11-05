.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN14CDamageManager17GetComponentGroupE10tComponentP15tComponentGroupPh
public loc_6c206d
public loc_6c2088
public loc_6c20a4
public loc_6c20bd
public loc_6c20d4
.text segment byte public use32 'CODE'
_ZN14CDamageManager17GetComponentGroupE10tComponentP15tComponentGroupPh:
mov eax, dword ptr [esp + 4]
cmp eax, 0Bh
mov ecx, dword ptr [esp + 0Ch]
push esi
mov byte ptr [ecx], 0FEh
jl short loc_6c206d
mov esi, dword ptr [esp + 0Ch]
xor edx, edx
cmp eax, 010h
setge dl
dec edx
and edx, 5
sub al, 0Bh
mov dword ptr [esi], edx
mov byte ptr [ecx], al
mov al, 1
pop esi
ret 0Ch
loc_6c206d:
cmp eax, 5
jl short loc_6c20a4
jne short loc_6c2088
mov edx, dword ptr [esp + 0Ch]
sub al, 5
mov dword ptr [edx], 3
mov byte ptr [ecx], al
mov al, 1
pop esi
ret 0Ch
loc_6c2088:
mov esi, dword ptr [esp + 0Ch]
xor edx, edx
cmp eax, 6
sete dl
sub al, 5
lea edx, [edx + edx*1 + 2]
mov dword ptr [esi], edx
mov byte ptr [ecx], al
mov al, 1
pop esi
ret 0Ch
loc_6c20a4:
cmp eax, 1
jl short loc_6c20bd
mov edx, dword ptr [esp + 0Ch]
dec al
mov dword ptr [edx], 1
mov byte ptr [ecx], al
mov al, 1
pop esi
ret 0Ch
loc_6c20bd:
test eax, eax
jl short loc_6c20d4
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [eax], 6
mov byte ptr [ecx], 0
mov al, 1
pop esi
ret 0Ch
loc_6c20d4:
xor al, al
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h
.text ends
end
