.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9b8c8:byte
public _HAnimSize
public loc_7c4c08
public loc_7c4c28
public loc_7c4c2a
.text segment byte public use32 'CODE'
_HAnimSize:
mov ecx, dword ptr ds:[unk_c9b8c8]
mov edx, dword ptr [esp + 4]
cmp dword ptr [ecx + edx*1], -1
jne short loc_7c4c08
mov eax, dword ptr [ecx + edx*1 + 4]
test eax, eax
je short loc_7c4c28
loc_7c4c08:
mov ecx, dword ptr [ecx + edx*1 + 4]
mov eax, 0Ch
test ecx, ecx
je short loc_7c4c2a
test byte ptr [ecx], 1
jne short loc_7c4c2a
mov ecx, dword ptr [ecx + 4]
lea eax, [ecx + ecx*2]
lea eax, [eax*4 + 014h]
ret
loc_7c4c28:
xor eax, eax
loc_7c4c2a:
ret
db 090h,090h,090h,090h,090h
.text ends
end
