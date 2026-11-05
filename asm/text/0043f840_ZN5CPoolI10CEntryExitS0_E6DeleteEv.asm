.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN5CPoolI10CEntryExitS0_E6DeleteEv
public loc_43f874
.text segment byte public use32 'CODE'
_ZN5CPoolI10CEntryExitS0_E6DeleteEv:
mov eax, dword ptr [ecx]
push ebx
push esi
mov esi, dword ptr [esp + 0Ch]
sub esi, eax
mov eax, 088888889h
imul esi
add edx, esi
sar edx, 5
mov eax, edx
shr eax, 01Fh
add edx, eax
mov eax, dword ptr [ecx + 4]
mov bl, byte ptr [eax + edx*1]
add eax, edx
or bl, 080h
mov byte ptr [eax], bl
cmp edx, dword ptr [ecx + 0Ch]
pop esi
pop ebx
jge short loc_43f874
mov dword ptr [ecx + 0Ch], edx
loc_43f874:
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
