.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_80c430
public loc_80c440
.text segment byte public use32 'CODE'
sub_80c430:
mov eax, dword ptr [esp + 0Ch]
test eax, eax
jne short loc_80c440
mov eax, dword ptr [esp + 4]
mov al, byte ptr [eax + 018h]
ret
loc_80c440:
dec eax
mov edx, dword ptr [esp + 4]
mov dword ptr [esp + 0Ch], eax
mov eax, dword ptr [esp + 8]
mov ecx, eax
shr ecx, 4
and eax, 0Fh
mov dword ptr [esp + 8], ecx
mov eax, dword ptr [edx + eax*4 + 01Ch]
mov dword ptr [esp + 4], eax
jmp near ptr sub_80c430
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
