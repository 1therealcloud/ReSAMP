.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZNK6CEvent7IsValidEP4CPed
public loc_4ac03a
.text segment byte public use32 'CODE'
_ZNK6CEvent7IsValidEP4CPed:
push esi
mov esi, ecx
mov al, byte ptr [esi + 8]
test al, al
jne short loc_4ac03a
mov eax, dword ptr [esi]
call dword ptr [eax + 0Ch]
cmp dword ptr [esi + 4], eax
jle short loc_4ac03a
xor eax, eax
pop esi
ret 4
loc_4ac03a:
mov eax, 1
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
