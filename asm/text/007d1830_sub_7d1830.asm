.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_7d1830
public loc_7d1864
.text segment byte public use32 'CODE'
sub_7d1830:
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_7d1864
mov eax, dword ptr [esp + 8]
test eax, eax
je short loc_7d1864
mov edx, dword ptr [esp + 0Ch]
push esi
lea ecx, [eax + 05Ah]
mov esi, dword ptr [edx]
mov dword ptr [ecx], esi
mov esi, dword ptr [edx + 4]
mov dword ptr [ecx + 4], esi
pop esi
mov dx, word ptr [edx + 8]
mov word ptr [ecx + 8], dx
mov ecx, dword ptr [eax + 8]
or ecx, 020h
mov dword ptr [eax + 8], ecx
loc_7d1864:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
