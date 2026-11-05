.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5D43A0
.text segment byte public use32 'CODE'
_sub_5D43A0:
mov eax, dword ptr [ecx]
push esi
mov esi, dword ptr [esp + 8]
sub esi, eax
mov eax, 092492493h
imul esi
mov eax, edx
add eax, esi
sar eax, 5
mov ecx, eax
shr ecx, 01Fh
add eax, ecx
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
