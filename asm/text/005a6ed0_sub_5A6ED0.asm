.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_5A6ED0
public loc_5a6ee2
.text segment byte public use32 'CODE'
_sub_5A6ED0:
mov edx, dword ptr [ecx + 4]
mov eax, dword ptr [esp + 4]
cmp byte ptr [eax + edx*1], 0
jns short loc_5a6ee2
xor eax, eax
ret 4
loc_5a6ee2:
mov ecx, dword ptr [ecx]
lea eax, [eax + eax*4]
lea eax, [ecx + eax*8]
ret 4
db 090h,090h,090h
.text ends
end
