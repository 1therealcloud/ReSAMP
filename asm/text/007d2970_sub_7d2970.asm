.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d2970
public loc_7d29a1
.text segment byte public use32 'CODE'
sub_7d2970:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_7d29a1
mov ecx, dword ptr [esp + 8]
test ecx, ecx
je short loc_7d29a1
mov eax, dword ptr [esp + 0Ch]
test eax, eax
jl short loc_7d29a1
cmp eax, dword ptr [ecx + 0C0h]
jge short loc_7d29a1
mov ecx, dword ptr [ecx + 0BCh]
mov dl, byte ptr [esp + 010h]
lea eax, [eax + eax*4]
mov byte ptr [ecx + eax*4 + 010h], dl
loc_7d29a1:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
