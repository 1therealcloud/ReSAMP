.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_730250
public loc_730269
.text segment byte public use32 'CODE'
_sub_730250:
mov eax, dword ptr [ecx + 010h]
test eax, eax
je short loc_730269
mov edx, dword ptr [ecx + 0Ch]
dec edx
dec eax
mov dword ptr [ecx + 0Ch], edx
mov dword ptr [ecx + 010h], eax
mov ecx, dword ptr [ecx + 014h]
mov eax, dword ptr [ecx + eax*4]
ret
loc_730269:
xor eax, eax
ret
db 090h,090h,090h,090h
.text ends
end
