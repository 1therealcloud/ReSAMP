.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CEntryExitManager17mp_poolEntryExitsE:byte
extern strncasecmp:near
public _ZN17CEntryExitManager13LinkEntryExitEP10CEntryExit
public loc_43efe6
public loc_43f030
public loc_43f034
public loc_43f03c
.text segment byte public use32 'CODE'
_ZN17CEntryExitManager13LinkEntryExitEP10CEntryExit:
push ebx
push ebp
push esi
push edi
mov edi, dword ptr ds:[_ZN17CEntryExitManager17mp_poolEntryExitsE]
mov esi, dword ptr [edi + 8]
test esi, esi
je short loc_43f034
mov ebp, esi
imul ebp, ebp, 03Ch
loc_43efe6:
mov eax, dword ptr [edi + 4]
mov cl, byte ptr [esi + eax*1 - 1]
dec esi
sub ebp, 03Ch
test cl, cl
js short loc_43f030
mov eax, dword ptr [edi]
add eax, ebp
je short loc_43f030
movzx cx, byte ptr [esp + 018h]
xor edx, edx
mov dx, word ptr [eax + 030h]
mov ebx, edx
and ebx, ecx
cmp bx, cx
jne short loc_43f030
test byte ptr [esp + 01Ch], dl
jne short loc_43f030
mov ecx, dword ptr [esp + 014h]
push 8
push ecx
push eax
call near ptr strncasecmp
add esp, 0Ch
test eax, eax
je short loc_43f03c
mov edi, dword ptr ds:[_ZN17CEntryExitManager17mp_poolEntryExitsE]
loc_43f030:
test esi, esi
jne short loc_43efe6
loc_43f034:
pop edi
pop esi
pop ebp
or eax, 0FFFFFFFFh
pop ebx
ret
loc_43f03c:
pop edi
mov eax, esi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
