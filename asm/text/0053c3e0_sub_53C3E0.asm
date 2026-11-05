.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_72F500:near
public _sub_53C3E0
public loc_53c402
public loc_53c40e
public loc_53c41a
public loc_53c426
public loc_53c42d
.text segment byte public use32 'CODE'
_sub_53C3E0:
push esi
mov esi, dword ptr [esp + 8]
push esi
call near ptr _sub_72F500
add esp, 4
cmp eax, esi
je short loc_53c42d
mov edx, dword ptr [eax + 02Ch]
mov ecx, eax
sub ecx, esi
test edx, edx
je short loc_53c402
add edx, ecx
mov dword ptr [eax + 02Ch], edx
loc_53c402:
mov edx, dword ptr [eax + 030h]
test edx, edx
je short loc_53c40e
add edx, ecx
mov dword ptr [eax + 030h], edx
loc_53c40e:
mov edx, dword ptr [eax + 034h]
test edx, edx
je short loc_53c41a
add edx, ecx
mov dword ptr [eax + 034h], edx
loc_53c41a:
mov edx, dword ptr [eax + 038h]
test edx, edx
je short loc_53c426
add edx, ecx
mov dword ptr [eax + 038h], edx
loc_53c426:
mov ecx, dword ptr [eax + 05Ch]
mov dword ptr [ecx], eax
pop esi
ret
loc_53c42d:
xor eax, eax
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
