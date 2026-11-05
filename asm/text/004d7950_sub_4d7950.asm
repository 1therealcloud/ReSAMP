.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_4d7950
public loc_4d7977
.text segment byte public use32 'CODE'
sub_4d7950:
mov eax, dword ptr [ecx + 8]
test eax, eax
je short loc_4d7977
mov eax, dword ptr [ecx + 0Ch]
test eax, eax
je short loc_4d7977
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr [eax]
push esi
mov esi, dword ptr [ecx + 8]
push 1
push esi
mov esi, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx]
push esi
push ecx
push eax
call dword ptr [edx + 04Ch]
pop esi
loc_4d7977:
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
