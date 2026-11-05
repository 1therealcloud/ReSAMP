.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_660f60
public loc_660f6e
public loc_660f83
.text segment byte public use32 'CODE'
sub_660f60:
mov eax, dword ptr [ecx + 0Ch]
test eax, eax
je short loc_660f6e
and byte ptr [eax + 042Eh], 0FEh
loc_660f6e:
mov ecx, dword ptr [ecx + 8]
test ecx, ecx
je short loc_660f83
mov edx, dword ptr [esp + 4]
mov eax, dword ptr [ecx]
push 0
push 2
push edx
call dword ptr [eax + 018h]
loc_660f83:
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
