.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_969070:byte
extern unk_969074:byte
extern unk_969078:byte
public _ZN8CCarCtrl19FindSequenceElementEi
public loc_42178f
.text segment byte public use32 'CODE'
_ZN8CCarCtrl19FindSequenceElementEi:
mov al, byte ptr ds:[unk_969070]
test al, al
je short loc_42178f
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[unk_969074]
add eax, ecx
cdq
idiv dword ptr ds:[unk_969078]
mov eax, edx
ret
loc_42178f:
mov ecx, dword ptr ds:[unk_969078]
mov edx, dword ptr [esp + 4]
mov eax, ecx
sub eax, edx
add eax, dword ptr ds:[unk_969074]
cdq
idiv ecx
mov eax, edx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
