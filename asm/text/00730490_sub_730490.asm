.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_730490
public loc_7304a2
.text segment byte public use32 'CODE'
_sub_730490:
mov eax, dword ptr [ecx + 4]
test eax, eax
je short loc_7304a2
dec eax
mov dword ptr [ecx + 4], eax
mov ecx, dword ptr [ecx + 8]
mov eax, dword ptr [ecx + eax*4]
ret
loc_7304a2:
or eax, 0FFFFFFFFh
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
