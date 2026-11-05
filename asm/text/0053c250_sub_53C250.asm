.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_72F500:near
extern unk_b728e4:byte
public _sub_53C250
public loc_53c27d
.text segment byte public use32 'CODE'
_sub_53C250:
push esi
mov esi, dword ptr [esp + 8]
mov eax, dword ptr [esi]
test eax, eax
je short loc_53c27d
mov edx, dword ptr ds:[unk_b728e4]
inc edx
push eax
mov dword ptr ds:[unk_b728e4], edx
call near ptr _sub_72F500
mov ecx, dword ptr [esi]
add esp, 4
cmp eax, ecx
je short loc_53c27d
mov dword ptr [esi], eax
mov al, 1
pop esi
ret
loc_53c27d:
xor al, al
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
