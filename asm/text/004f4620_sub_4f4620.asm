.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_4f3b30:near
extern sub_4f4320:near
public sub_4f4620
public loc_4f462f
public loc_4f4637
public loc_4f466b
.text segment byte public use32 'CODE'
sub_4f4620:
push esi
mov esi, ecx
mov edx, dword ptr [esi + 4]
test edx, edx
push edi
jne short loc_4f462f
xor ecx, ecx
jmp short loc_4f4637
loc_4f462f:
mov ecx, dword ptr [esi + 8]
sub ecx, edx
sar ecx, 2
loc_4f4637:
test edx, edx
je short loc_4f466b
mov eax, dword ptr [esi + 0Ch]
sub eax, edx
sar eax, 2
cmp ecx, eax
jae short loc_4f466b
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 0Ch]
mov edi, dword ptr [esi + 8]
push eax
push esi
push ecx
push 1
push edi
call near ptr sub_4f3b30
add esp, 014h
add edi, 4
mov dword ptr [esi + 8], edi
pop edi
pop esi
ret 4
loc_4f466b:
mov edx, dword ptr [esp + 0Ch]
mov eax, dword ptr [esi + 8]
push edx
push 1
push ecx
mov ecx, esp
mov dword ptr [ecx], eax
mov ecx, esi
call near ptr sub_4f4320
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
